# Vloží (nebo aktualizuje) sekci "Obchodní podmínky" z obchodni-podminky.md do zadaných HTML stránek.
# Použití: .\vlozit-podminky.ps1 index.html clprg1\index.html
param([Parameter(Mandatory=$true, ValueFromRemainingArguments=$true)][string[]]$Soubory)

$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$u = New-Object Text.UTF8Encoding($false)
$md = [IO.File]::ReadAllLines((Join-Path $root 'obchodni-podminky.md'), $u)

function Esc([string]$s) {
  $s = $s.Replace('&','&amp;').Replace('<','&lt;').Replace('>','&gt;')
  $s = [regex]::Replace($s, '\[([^\]]+)\]\((https?://[^)\s]+)\)', '<a href="$2" target="_blank" rel="noopener">$1</a>')
  return $s
}

$toc = New-Object Collections.Generic.List[string]
$body = New-Object Text.StringBuilder
$open = $false; $inUl = $false
foreach ($l in $md) {
  if ($l -match '^# ') { continue }
  if ($l -match '^\d+\. \[') { $toc.Add('<li>' + (Esc ($l -replace '^\d+\.\s+','')) + '</li>'); continue }
  if ($l -match '^\* ') {
    if (-not $inUl) { [void]$body.Append('<ul>'); $inUl = $true }
    [void]$body.Append('<li>' + (Esc $l.Substring(2)) + '</li>'); continue
  }
  if ($inUl) { [void]$body.Append('</ul>'); $inUl = $false }
  if ($l.Trim() -eq '') { continue }
  if ($l -match '^## (.+)') {
    if ($open) { [void]$body.Append("</div></details>`n") }
    [void]$body.Append('<details><summary>' + (Esc $Matches[1]) + '</summary><div class="pbody">'); $open = $true; continue
  }
  if ($l -match '^### (.+)') { [void]$body.Append('<h4>' + (Esc $Matches[1]) + '</h4>'); continue }
  [void]$body.Append('<p>' + (Esc $l) + '</p>')
}
if ($inUl) { [void]$body.Append('</ul>') }
if ($open) { [void]$body.Append('</div></details>') }

$html = "<!--PODMINKY-->`n<section class=`"alt`" id=`"podminky`">`n  <div class=`"wrap`">`n    <span class=`"eyebrow`">Obchodní podmínky</span>`n    <h2>Obchodní podmínky</h2>`n    <ol class=`"ptoc`">" + ($toc -join '') + "</ol>`n    <div class=`"pod`">`n" + $body.ToString() + "`n    </div>`n  </div>`n</section>`n<!--/PODMINKY-->"

$css = "/*PODMINKY-CSS*/`n.ptoc{margin:22px 0 0 22px;columns:2;column-gap:40px;font-size:15px}`n.ptoc a{color:var(--brown2);font-weight:700}`n.pod{max-width:860px;margin-top:30px}`n.pod .pbody{padding:0 22px 20px;color:var(--muted);font-size:15.5px}`n.pod .pbody p{margin-bottom:10px}`n.pod .pbody h4{font-family:var(--bold);font-weight:400;font-size:16px;color:var(--brown);margin:16px 0 6px}`n.pod .pbody ul{display:block;padding:0 0 0 22px;margin:0 0 10px}`n.pod .pbody a{color:var(--brown2);font-weight:700;overflow-wrap:anywhere}`n@media(max-width:900px){.ptoc{columns:1}}`n/*/PODMINKY-CSS*/`n"

foreach ($f in $Soubory) {
  $p = if ([IO.Path]::IsPathRooted($f)) { $f } else { Join-Path (Get-Location) $f }
  $t = [IO.File]::ReadAllText($p, $u)
  $t = [regex]::Replace($t, '(?s)<!--PODMINKY-->.*?<!--/PODMINKY-->\r?\n?', '')
  $t = [regex]::Replace($t, '(?s)/\*PODMINKY-CSS\*/.*?/\*/PODMINKY-CSS\*/\r?\n?', '')
  $t = $t.Replace('</style>', $css + '</style>')
  $t = $t.Replace('<footer>', $html + "`n`n<footer>")
  [IO.File]::WriteAllText($p, $t, $u)
  "Aktualizováno: $p"
}
