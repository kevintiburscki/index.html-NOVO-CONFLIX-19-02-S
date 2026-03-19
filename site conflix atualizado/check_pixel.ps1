$file = 'c:\Users\kevin\Downloads\site conflix atualizado\conflix-site-novo.html'
$content = [System.IO.File]::ReadAllText($file, [System.Text.Encoding]::UTF8)

$idx = $content.IndexOf('fbq(')
if ($idx -ge 0) {
  Write-Host "Pixel encontrado! Contexto:"
  Write-Host $content.Substring([Math]::Max(0,$idx-200), 600)
} else {
  Write-Host "Nenhum Pixel da Meta encontrado."
}
