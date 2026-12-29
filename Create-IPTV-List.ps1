# Ref: https://github.com/iptv-org/iptv
# Source: https://github.com/iptv-org/iptv/blob/master/docs/en/playlists.md
# ENGLISH ONLY CATEGORY
$uri = "https://iptv-org.github.io/iptv/languages/eng.m3u"

# Requests the URI and gets the content
$resp = Invoke-WebRequest -Uri $uri -UseBasicParsing
$raw = [System.Text.Encoding]::UTF8.GetString($resp.Content)
$lines = ($raw -split "`n") | Where-Object { $_.Trim() -ne "" }

# Exclusions to use as filters
$exclude = @(
"Religious",
";Kids",
"(720p)",
"(576p)",
"(406p)",
"(360p)",
"(240p)",
" NO",
" DK",
"Africa",
"Afro",
"Al ",
"Alb ",
" Romania",
"Belarus",
"Bloomberg",
" Radio",
"(Uganda)",
"CAN TV",
"CBS ",
"CCTV-",
"(Singapore)",
"CNN",
"(Cameroon)",
"Cypress ",
"Dating Naked ",
"Legislative",
"Dijlah ",
"(Bulgaria)",
"group-title=\`"Kids`"",
"Yahoo! ",
"Poland ",
"Vietnam ",
"(Ukraine)",
"(Nigeria)",
"(Malta)",
"Maldives",
"(Ghana)",
"(Algeria)",
"(Rwanda)",
"(Malaysia)",
"TMZ",
"(Hungary)",
"(India)",
"Tempe ",
"Temecula ",
"Caribbean ",
"Telesur ",
"Telemundo ",
"Telearuba",
"Haiti ",
"Teen Mom",
"TED ",
"Tanzania ",
"Swamiji ",
"Svenska ",
"Stryk ",
"(Kyrgyzstan)",
"Skjonnhetsfellen ",
"Skonhetsfallan ",
" Danmark",
"Divertissement",
"Rwanda "
)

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

# Saves the M3U file
[System.IO.File]::WriteAllLines("iptv-cleaned.m3u", $filtered, [System.Text.UTF8Encoding]::new($false))   
