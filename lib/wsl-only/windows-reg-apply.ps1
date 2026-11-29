#!/usr/bin/env powershell
#Requires -RunAsAdministrator
# windows-reg-apply.ps1 FILE... -- import .reg files into the Windows
# registry, then tell Explorer that file associations may have changed.
#
# Always elevated (the #Requires line makes ~/bin/wsl-only/powershell run
# it under sudo.exe), so any hive imports. An elevated HKCU write lands in
# the elevated account's hive, so first check that it is the account that
# owns the desktop; otherwise stop before importing anything.
$ErrorActionPreference = 'Stop'

function Fail([string]$Message) {
  [Console]::Error.WriteLine("windows-reg-apply: $Message")
  exit 1
}

if ($args.Count -eq 0) { Fail 'usage: windows-reg-apply.ps1 FILE...' }

$me = [Security.Principal.WindowsIdentity]::GetCurrent().User.Value
$explorer = Get-CimInstance Win32_Process -Filter "Name='explorer.exe'" | Select-Object -First 1
if (-not $explorer) { Fail 'no explorer.exe, so no desktop owner to check against; nothing imported' }
$owner = (Invoke-CimMethod -InputObject $explorer -MethodName GetOwnerSid).Sid
if ($me -ne $owner) {
  Fail "elevated as $me, but the desktop belongs to $owner; HKCU writes would land in the wrong user's hive. Nothing imported."
}

foreach ($file in $args) {
  reg.exe import $file
  if ($LASTEXITCODE -ne 0) { Fail "reg import failed (exit $LASTEXITCODE): $file" }
}

# SHCNE_ASSOCCHANGED: without it, Explorer keeps serving cached associations
Add-Type -Namespace Win32 -Name Shell -MemberDefinition '[DllImport("shell32.dll")] public static extern void SHChangeNotify(int e, int f, IntPtr a, IntPtr b);'
[Win32.Shell]::SHChangeNotify(0x08000000, 0, [IntPtr]::Zero, [IntPtr]::Zero)
