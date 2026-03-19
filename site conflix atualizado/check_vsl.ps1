$file = 'c:\Users\kevin\Downloads\site conflix atualizado\conflix-site-novo.html'
$content = [System.IO.File]::ReadAllText($file, [System.Text.Encoding]::UTF8)

$idx = $content.IndexOf('vsl-wrapper')
Write-Host "vsl-wrapper found at: $idx"

$idx2 = $content.IndexOf('vsl.mp4')
Write-Host "vsl.mp4 found at: $idx2"

if ($idx2 -ge 0) {
  Write-Host "Context around vsl.mp4:"
  Write-Host $content.Substring([Math]::Max(0, $idx2 - 200), 600)
}
