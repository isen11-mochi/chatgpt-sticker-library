$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$target = Join-Path $root "stickers"
New-Item -ItemType Directory -Force -Path $target | Out-Null
Add-Type -AssemblyName System.Windows.Forms
$dialog = New-Object System.Windows.Forms.OpenFileDialog
$dialog.Title = "Select sticker images (multiple selection supported)"
$dialog.Filter = "Image files|*.png;*.jpg;*.jpeg;*.webp;*.gif|All files|*.*"
$dialog.Multiselect = $true
if ($dialog.ShowDialog() -ne [System.Windows.Forms.DialogResult]::OK) { Write-Host "Cancelled"; Read-Host "Press Enter to exit"; exit }
$items = @()
$indexPath = Join-Path $root "stickers.json"
if (Test-Path $indexPath) {
  $old = Get-Content $indexPath -Raw -Encoding UTF8 | ConvertFrom-Json
  if ($old.stickers) { $items = @($old.stickers) }
}
foreach ($file in $dialog.FileNames) {
  $ext = [IO.Path]::GetExtension($file).ToLowerInvariant()
  $base = [IO.Path]::GetFileNameWithoutExtension($file)
  $safe = ($base -replace '[^\p{L}\p{N}_-]+','-').Trim('-')
  if ([string]::IsNullOrWhiteSpace($safe)) { $safe = "sticker" }
  $name = $safe + $ext
  $dest = Join-Path $target $name
  $n = 2
  while (Test-Path $dest) { $name = "$safe-$n$ext"; $dest = Join-Path $target $name; $n++ }
  Copy-Item -LiteralPath $file -Destination $dest
  $id = [IO.Path]::GetFileNameWithoutExtension($name)
  $entry = [pscustomobject]@{ id=$id; file=("stickers/" + $name); name=$base; meaning="Add meaning"; tags=@(); use_when=@() }
  $items += $entry
  Write-Host ("Imported: " + $name)
}
$data = [ordered]@{ version=1; repository="isen11-mochi/chatgpt-sticker-library"; cdnBase="https://cdn.jsdelivr.net/gh/isen11-mochi/chatgpt-sticker-library@main/"; stickers=$items }
$json = $data | ConvertTo-Json -Depth 8
$utf8 = New-Object System.Text.UTF8Encoding($false)
[IO.File]::WriteAllText($indexPath,$json,$utf8)
Write-Host ""
Write-Host ("Done. Imported " + $dialog.FileNames.Count + " image(s). Total: " + $items.Count)
Write-Host "Open GitHub Desktop, commit, then click Push origin."
Read-Host "Press Enter to exit"