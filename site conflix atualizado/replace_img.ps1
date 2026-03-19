$path = "C:\Users\kevin\Downloads\site conflix atualizado\conflix-site-novo.html"
$content = [System.IO.File]::ReadAllText($path, [System.Text.Encoding]::UTF8)

$content = [regex]::Replace($content, '<img src="data:image/png;base64,[^"]+"', '<img src="ChatGPT Image 16 de mar. de 2026, 16_10_13.png"')
$content = $content.Replace('.hero-mockup img{width:100%;max-width:780px;', '.hero-mockup img{width:100%;max-width:1000px;')

[System.IO.File]::WriteAllText($path, $content, [System.Text.Encoding]::UTF8)
Write-Host "Done"
