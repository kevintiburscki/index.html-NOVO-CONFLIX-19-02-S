$file = 'c:\Users\kevin\Downloads\site conflix atualizado\conflix-site-novo.html'
$content = [System.IO.File]::ReadAllText($file, [System.Text.Encoding]::UTF8)

$vslStart = '<div style="text-align:center; padding: 32px 16px 0; max-width: 900px; margin: 0 auto;">'
$idx = $content.IndexOf($vslStart)
Write-Host "VSL found at: $idx"

$mockupBlock = '<div style="text-align:center; padding: 32px 16px 0; max-width: 900px; margin: 0 auto;">
  <img src="ChatGPT Image 16 de mar. de 2026, 16_10_13.png" alt="Mockup Conflix" style="width:100%; max-width:900px; border-radius:16px; display:block; margin:0 auto;">
</div>
'

$newContent = $content.Substring(0, $idx) + $mockupBlock + $content.Substring($idx)
[System.IO.File]::WriteAllText($file, $newContent, [System.Text.Encoding]::UTF8)
Write-Host "Mockup adicionado acima da VSL!"
