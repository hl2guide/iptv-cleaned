$resp = Invoke-WebRequest -Uri "https://iptv-org.github.io/iptv/categories/animation.m3u" -UseBasicParsing
$raw = [System.Text.Encoding]::UTF8.GetString($resp.Content)
$lines = ($raw -split "`n") | Where-Object { $_.Trim() -ne "" }

$filtered = @()
for ($i = 0; $i -lt $lines.Count; $i++) {
    if ($lines[$i] -like "#EXTINF*" -and $lines[$i] -notlike "*720p*") {
        $filtered += $lines[$i]
        if ($i + 1 -lt $lines.Count -and $lines[$i+1] -notlike "#*") {
            $filtered += $lines[$i+1]
            $i++
        }
    }
}
$filtered = @("#EXTM3U") + $filtered

[System.IO.File]::WriteAllLines("iptv-cleaned.m3u", $filtered, [System.Text.UTF8Encoding]::new($false))   
