$resp = Invoke-WebRequest -Uri "https://iptv-org.github.io/iptv/categories/animation.m3u" -UseBasicParsing
$raw = [System.Text.Encoding]::UTF8.GetString($resp.Content)
$lines = ($raw -split "`n") | Where-Object { $_.Trim() -ne "" -and $_.Trim() -notlike "#*" }
[System.IO.File]::WriteAllLines("iptv-cleaned.m3u", $lines, [System.Text.UTF8Encoding]::new($false))   
