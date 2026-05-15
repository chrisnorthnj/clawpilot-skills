# Inbox Triage — Outlook category applier
#
# This script is meant to be EDITED BY THE INBOX TRIAGE AUTOMATION on each run.
# The AI updates the $rules and $leaveAlone arrays based on the user's tuning rules
# and recently received emails, then runs this script to apply categories via Outlook COM.
#
# The two categories below ("ATTENTION", "Potential Noise") must already exist in the
# user's Outlook master category list. See setup.md.

$log = "$PSScriptRoot\apply-cats.log"
"START $(Get-Date -Format o)" | Set-Content $log

# Subject substring → category. Matching is case-insensitive (lowered before .Contains).
# The automation appends/prunes entries here on each run.
$rules = @(
  # @{ Match = 'example subject substring'; Cat = 'ATTENTION' },
  # @{ Match = 'another example';            Cat = 'Potential Noise' }
)

# Subjects whose substrings appear in here are LEFT UNCATEGORIZED — used for substantive
# customer/partner threads where the user wants to scan the full thread without color noise.
$leaveAlone = @(
  # 'Example active customer engagement'
)

try {
  $ol = New-Object -ComObject Outlook.Application
  $ns = $ol.GetNamespace("MAPI")
  $inbox = $ns.GetDefaultFolder(6)
  $items = $inbox.Items.Restrict("[ReceivedTime] >= '$((Get-Date).AddHours(-30).ToString('g'))'")
  $cnt = $items.Count
  "got $cnt items" | Add-Content $log

  $ok=0; $skip=0; $fail=0
  for ($i = 1; $i -le $cnt; $i++) {
    try {
      $item = $items.Item($i)
      $subj = $item.Subject
      if (-not $subj) { $subj = '' }
      $subjLow = $subj.ToLowerInvariant()
      $cat = $null

      $skipThis = $false
      foreach ($la in $leaveAlone) {
        if ($subjLow.Contains($la.ToLowerInvariant())) {
          "[$i] LEAVE: $subj" | Add-Content $log
          $skip++; $skipThis = $true; break
        }
      }
      if ($skipThis) { continue }

      foreach ($r in $rules) {
        if ($subjLow.Contains($r.Match.ToLowerInvariant())) { $cat = $r.Cat; break }
      }

      if (-not $cat) { "[$i] SKIP: $subj" | Add-Content $log; $skip++; continue }

      $cur = $item.Categories
      $existing = @()
      if ($cur) {
        $existing = $cur.Split(',') | ForEach-Object { $_.Trim() } |
                    Where-Object { $_ -and $_ -ne 'ATTENTION' -and $_ -ne 'Potential Noise' }
      }
      $newCats = (@($existing) + $cat | Select-Object -Unique) -join ', '
      if ($newCats -ne $cur) {
        $item.Categories = $newCats
        $item.Save()
        "[$i] OK [$cat] $subj" | Add-Content $log
        $ok++
      } else {
        "[$i] SAME [$cat] $subj" | Add-Content $log
      }
    } catch {
      "[$i] FAIL: $($_.Exception.Message)" | Add-Content $log
      $fail++
    }
  }
  "DONE Tagged:$ok Skipped:$skip Failed:$fail" | Add-Content $log
} catch {
  "FATAL: $($_.Exception.Message)" | Add-Content $log
}
