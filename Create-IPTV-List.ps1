$uri = "https://iptv-org.github.io/iptv/languages/eng.m3u"

$resp = Invoke-WebRequest -Uri $uri -UseBasicParsing
$raw = [System.Text.Encoding]::UTF8.GetString($resp.Content)
$lines = ($raw -split "`n") | Where-Object { $_.Trim() -ne "" }

$exclude = @("fart")

$filtered = @()
for ($i = 0; $i -lt $lines.Count; $i++) {
    if ($lines[$i] -like "#EXTINF*" -and -not ($exclude | Where-Object { $lines[$i] -like "*$_*" })) {
        $filtered += $lines[$i]
        if ($i + 1 -lt $lines.Count -and $lines[$i+1] -notlike "#*") {
            $filtered += $lines[$i+1]
            $i++
        }
    }
}
$filtered = @("#EXTM3U") + $filtered

[System.IO.File]::WriteAllLines("iptv-cleaned.m3u", $filtered, [System.Text.UTF8Encoding]::new($false))   
