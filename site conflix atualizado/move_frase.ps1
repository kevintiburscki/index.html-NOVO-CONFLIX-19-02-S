$file = 'c:\Users\kevin\Downloads\site conflix atualizado\conflix-site-novo.html'
$content = [System.IO.File]::ReadAllText($file, [System.Text.Encoding]::UTF8)

$oldBlock = '<div id="vsl-wrapper" onclick="vslPlay()">'
$vslIdx = $content.IndexOf($oldBlock)

$pinkP = '<p style="margin-top: 22px; font-size: 1.8rem; color: var(--primary); font-weight: 800; letter-spacing: 0.01em; text-transform: uppercase;">Conflix com novas fun&#231;&#245;es e agora um novo visual</p>'

# Remove pink p from bottom
$content = $content.Replace($pinkP, '')

# Insert it above the vsl-wrapper (index may have shifted slightly, recalculate)
$vslIdx = $content.IndexOf($oldBlock)
$insert = '<p style="margin-bottom: 22px; font-size: 1.8rem; color: var(--primary); font-weight: 800; letter-spacing: 0.01em; text-transform: uppercase;">Conflix com novas fun&#231;&#245;es e agora um novo visual</p>
  '

$content = $content.Substring(0, $vslIdx) + $insert + $content.Substring($vslIdx)
[System.IO.File]::WriteAllText($file, $content, [System.Text.Encoding]::UTF8)
Write-Host "Frase movida para cima da VSL!"
