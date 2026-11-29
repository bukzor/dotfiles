#!/usr/bin/env powershell
# key-events.ps1 [SECONDS] -- log every key event Windows delivers, as seen by
# a low-level keyboard hook. That is after the driver applies the
# `Scancode Map` registry value and before any app (or other hook) acts.
param([int]$Seconds = 15)

Add-Type -TypeDefinition @'
using System;
using System.Runtime.InteropServices;
using System.Threading;
public static class KeyEvents {
  delegate IntPtr Proc(int n, IntPtr w, IntPtr l);
  [StructLayout(LayoutKind.Sequential)] struct KBD { public uint vk, scan, flags, time; public IntPtr extra; }
  [StructLayout(LayoutKind.Sequential)] struct MSG { public IntPtr h; public uint msg; public IntPtr w, l; public uint t; public int x, y; }
  [DllImport("user32.dll")] static extern IntPtr SetWindowsHookEx(int id, Proc fn, IntPtr mod, uint tid);
  [DllImport("user32.dll")] static extern bool UnhookWindowsHookEx(IntPtr h);
  [DllImport("user32.dll")] static extern IntPtr CallNextHookEx(IntPtr h, int n, IntPtr w, IntPtr l);
  [DllImport("user32.dll")] static extern int GetMessage(out MSG m, IntPtr h, uint a, uint b);
  [DllImport("user32.dll")] static extern bool PostThreadMessage(uint tid, uint msg, IntPtr w, IntPtr l);
  [DllImport("kernel32.dll")] static extern uint GetCurrentThreadId();
  [DllImport("kernel32.dll")] static extern IntPtr GetModuleHandle(string n);
  static IntPtr hook; static Proc keep; static Timer timer;
  static IntPtr Callback(int n, IntPtr w, IntPtr l) {
    if (n >= 0) {
      var k = (KBD)Marshal.PtrToStructure(l, typeof(KBD));
      int m = (int)w;
      Console.WriteLine("{0,-4} vk=0x{1:X2} scan={2}{3:X2}{4}",
        (m == 0x100 || m == 0x104) ? "down" : "up",
        k.vk, (k.flags & 1) != 0 ? "e0" : "", k.scan,
        (k.flags & 0x10) != 0 ? " INJECTED" : "");
    }
    return CallNextHookEx(hook, n, w, l);
  }
  public static void Run(int seconds) {
    keep = Callback;
    hook = SetWindowsHookEx(13 /* WH_KEYBOARD_LL */, keep, GetModuleHandle(null), 0);
    uint tid = GetCurrentThreadId();
    timer = new Timer(_ => PostThreadMessage(tid, 0x12 /* WM_QUIT */, IntPtr.Zero, IntPtr.Zero), null, seconds * 1000, -1);
    MSG msg;
    while (GetMessage(out msg, IntPtr.Zero, 0, 0) > 0) {}
    UnhookWindowsHookEx(hook);
  }
}
'@

Write-Host "Logging key events for $Seconds seconds..."
[KeyEvents]::Run($Seconds)
