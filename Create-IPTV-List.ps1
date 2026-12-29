$raw = (Invoke-WebRequest -Uri "https://iptv-org.github.io/iptv/categories/animation.m3u" -UseBasicParsing).Content
[System.IO.File]::WriteAllText("iptv-cleaned.m3u", $raw, [System.Text.UTF8Encoding]::new($false))
