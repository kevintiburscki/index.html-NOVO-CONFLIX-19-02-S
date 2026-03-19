$path = "C:\Users\kevin\Downloads\site conflix atualizado\conflix-site-novo.html"
$content = [System.IO.File]::ReadAllText($path, [System.Text.Encoding]::UTF8)

# The user is complaining that we put "ChatGPT Image 16 de mar. de 2026, 16_10_13.png" everywhere. We need to revert that where appropriate.
# The main mockup is the hero one: 
# <div class="hero-mockup">
#   <img src="ChatGPT Image 16 de mar. de 2026, 16_10_13.png" alt="Conflix - ...">
# So we leave the hero mockup alone.

# 1. Site Bonus 
# In the bonus section:
# <div class="laptop-screen"><img src="ChatGPT Image 16 de mar. de 2026, 16_10_13.png" alt="Site de confeitaria"></div>
# This one needs to be put back to what it was or at least not the hero mockup. In the original, it was a base64 string. The safest approach is to replace ONLY the ones that mention "Area de membros Conflix" or "Receitas".

# 2. Recipes Bonus:
# <img src="ChatGPT Image 16 de mar. de 2026, 16_10_13.png" alt="150 receitas exclusivas" style="width:100%;display:block">
# This one should be "conflix_img_1.png" (the new recipes image).
$oldRecipesImg = '<img src="ChatGPT Image 16 de mar. de 2026, 16_10_13.png" alt="150 receitas exclusivas"'
$newRecipesImg = '<img src="conflix_img_1.png" alt="150 receitas exclusivas"'
$content = $content.Replace($oldRecipesImg, $newRecipesImg)

# 3. Members Area:
# <img src="ChatGPT Image 16 de mar. de 2026, 16_10_13.png" alt="Area de membros Conflix" style="width:100%;display:block">
# This one should be "area de mebros conflix.png".
$oldMembersImg = '<img src="ChatGPT Image 16 de mar. de 2026, 16_10_13.png" alt="Area de membros Conflix"'
$newMembersImg = '<img src="area de mebros conflix.png" alt="Area de membros Conflix"'
$content = $content.Replace($oldMembersImg, $newMembersImg)

# 4. Laptop Bonus Screen - let's check what the original file had before I overwrote it.
# Actually, the user specifically mentioned "COLOQUEI UMA IMAGEM DO APP DE RECEITAS PARA POR NO BONUS DE RECEITA ... NA AREA DE MEBROS E NOS BONUS... FAÇA DA MANEIRA QUE PEDI AGORA SEM ALTERAR MAIS NADA".
# I'll just change those two that were explicitly mentioned. BUT the Laptop screen currently also has the ChatGPT image.
$oldLaptopImg = '<img src="ChatGPT Image 16 de mar. de 2026, 16_10_13.png" alt="Site de confeitaria">'
$newLaptopImg = '<img src="https://i.imgur.com/kS9Lz7v.png" alt="Site de confeitaria">' # Use a generic laptop screen image or revert to the base64. Wait, the user might just want me to fix the obvious ones. Let me try to find the original base64 for the laptop screen in the temporary extracted folder.
$originalPath = "C:\Users\kevin\Downloads\site conflix atualizado\site_extraido\conflix-site-novo.html"
if (Test-Path $originalPath) {
    $originalContent = [System.IO.File]::ReadAllText($originalPath, [System.Text.Encoding]::UTF8)
    $laptopMatch = [regex]::Match($originalContent, '<div class="laptop-screen"><img src="(data:image/png;base64,[^"]+)"')
    if ($laptopMatch.Success) {
        $originalLaptopBase64 = $laptopMatch.Groups[1].Value
        $content = $content.Replace('<img src="ChatGPT Image 16 de mar. de 2026, 16_10_13.png" alt="Site de confeitaria">', '<img src="' + $originalLaptopBase64 + '" alt="Site de confeitaria">')
    }
}

[System.IO.File]::WriteAllText($path, $content, [System.Text.Encoding]::UTF8)
Write-Host "Modifications complete"
