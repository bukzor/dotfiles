# Prints "<dwm age, minutes> <dwm VRAM, MB> <everyone else's VRAM, MB>".
# Readable non-elevated: Get-Process hides dwm's StartTime, CIM doesn't.
# VRAM is per-process dedicated usage; the adapter-level counter disagrees
# with it (~/claude/pc-forensics/papercuts.kb/vram-counters-disagree.md).
# Get-GpuProcessMemory is from pc-forensics' PcForensics module; ./run
# imports it ahead of this script.
$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'  # else CLIXML progress spam on stderr
$dwm = Get-CimInstance Win32_Process -Filter "Name='dwm.exe'" |
  Sort-Object CreationDate | Select-Object -First 1
$dwmPids = (Get-CimInstance Win32_Process -Filter "Name='dwm.exe'").ProcessId

$dwmBytes = 0; $otherBytes = 0
foreach ($u in Get-GpuProcessMemory) {
  if ($u.Id -in $dwmPids) { $dwmBytes += $u.DedicatedBytes }
  else { $otherBytes += $u.DedicatedBytes }
}
'{0:F0} {1:F0} {2:F0}' -f ((Get-Date) - $dwm.CreationDate).TotalMinutes,
  ($dwmBytes / 1MB), ($otherBytes / 1MB)
