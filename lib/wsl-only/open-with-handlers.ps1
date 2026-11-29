# open-with-handlers.ps1 - list the handlers Explorer offers under "Open with"
# for each extension given; "rec" marks the ones the Windows 11 "Open with"
# submenu shows (the rest appear only under "Choose another app"). Same API
# as the menu (SHAssocEnumHandlers), so a registry change can be checked
# without clicking. From WSL:
#
#   powershell.exe -NoProfile -ExecutionPolicy Bypass \
#     -File "$(wslpath -w ~/lib/wsl-only/open-with-handlers.ps1)" .xml .gitconfig
param([Parameter(ValueFromRemainingArguments)][string[]]$Extensions)

Add-Type @"
using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
[ComImport, InterfaceType(ComInterfaceType.InterfaceIsIUnknown), Guid("F04061AC-1659-4a3f-A954-775AA57FC083")]
public interface IAssocHandler {
  [PreserveSig] int GetName([MarshalAs(UnmanagedType.LPWStr)] out string ppsz);
  [PreserveSig] int GetUIName([MarshalAs(UnmanagedType.LPWStr)] out string ppsz);
  [PreserveSig] int GetIconLocation([MarshalAs(UnmanagedType.LPWStr)] out string ppszPath, out int pIndex);
  [PreserveSig] int IsRecommended();
}
[ComImport, InterfaceType(ComInterfaceType.InterfaceIsIUnknown), Guid("973810ae-9599-4b88-9e4d-6ee98c9552da")]
public interface IEnumAssocHandlers {
  [PreserveSig] int Next(uint celt, out IAssocHandler rgelt, out uint pceltFetched);
}
public static class Assoc {
  [DllImport("shell32.dll", CharSet = CharSet.Unicode, PreserveSig = false)]
  static extern IEnumAssocHandlers SHAssocEnumHandlers(string pszExtra, int afFilter);
  // PowerShell can't call IEnumAssocHandlers.Next on the COM object, so the
  // whole walk happens here.
  public static List<string> List(string ext) {
    var result = new List<string>();
    var e = SHAssocEnumHandlers(ext, 0);
    IAssocHandler h; uint n;
    while (e.Next(1, out h, out n) == 0 && n == 1) {
      string name, ui;
      h.GetName(out name); h.GetUIName(out ui);
      result.Add(String.Format("{0,-11} {1} {2} ({3})", ext, h.IsRecommended() == 0 ? "rec" : "   ", ui, name));
    }
    return result;
  }
}
"@

foreach ($ext in $Extensions) { [Assoc]::List($ext) }
