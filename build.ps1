# Makes a PRIVATE copy of the app with your results inside: izanami2-log.local.html
# index.html (the public one on GitHub) stays empty. The .local.html file is gitignored, never pushed.
# Run again whenever you update the CSV:   .\build.ps1
param([string]$Csv = $(
  $c = "$env:USERPROFILE\Desktop\master_results+json.csv"
  if (Test-Path $c) { $c } else { "$env:USERPROFILE\Desktop\master_results.csv" }
))

$src  = Join-Path $PSScriptRoot "index.html"
$out  = Join-Path $PSScriptRoot "izanami2-log.local.html"
$text = [IO.File]::ReadAllText($src)
$data = [IO.File]::ReadAllText($Csv).Replace("</", "<\/")
$stamp = (Get-Item $Csv).LastWriteTime.ToString("yyyy-MM-dd HH:mm")

$text = [regex]::Replace($text, '(?s)(<script type="text/plain" id="snapshot">).*?(</script>)', { param($m) $m.Groups[1].Value + "`n" + $data + "`n" + $m.Groups[2].Value })
$text = [regex]::Replace($text, '(?s)(<script type="text/plain" id="snapshotMeta">).*?(</script>)', { param($m) $m.Groups[1].Value + $stamp + $m.Groups[2].Value })

[IO.File]::WriteAllText($out, $text, (New-Object Text.UTF8Encoding $false))
Write-Host "Private copy written: $out (data from $Csv, $stamp)"
