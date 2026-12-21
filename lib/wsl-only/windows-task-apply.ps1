#!/usr/bin/env pwsh
# windows-task-apply.ps1 FILE... -- register each Task Scheduler XML file as
# the task \intent.d\<name of the directory holding it>, replacing any task
# of that name.
#
# Unelevated, so the tasks belong to the desktop user and no UAC prompt
# appears. A leg names no user, so that it fits any machine: the principal
# is whoever registers it, and a <LogonTrigger> with no <UserId> gets the
# registering user's (an unelevated user may trigger only on their own
# logon). A leg asking for the highest run level fails at registration with
# access denied, naming the file; no later file is applied.
$ErrorActionPreference = 'Stop'

if ($args.Count -eq 0) {
  [Console]::Error.WriteLine('usage: windows-task-apply.ps1 FILE...')
  exit 1
}

$ns = 'http://schemas.microsoft.com/windows/2004/02/mit/task'
foreach ($file in $args) {
  $name = Split-Path -Leaf (Split-Path -Parent $file)
  $xml = [xml](Get-Content -Raw $file)
  foreach ($trigger in $xml.GetElementsByTagName('LogonTrigger', $ns)) {
    if (-not $trigger['UserId']) {
      $user = $trigger.AppendChild($xml.CreateElement('UserId', $ns))
      $user.InnerText = "$env:USERDOMAIN\$env:USERNAME"
    }
  }
  try {
    Register-ScheduledTask -TaskPath '\intent.d\' -TaskName $name -Xml $xml.OuterXml -Force | Out-Null
  } catch {
    [Console]::Error.WriteLine("windows-task-apply: ${file}: $_")
    exit 1
  }
  "registered \intent.d\$name"
}
