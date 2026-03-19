import re

file_path = r'C:\Users\kevin\Downloads\site conflix atualizado\conflix-site-novo.html'

with open(file_path, 'r', encoding='utf-8') as f:
    content = f.read()

# 1. Replace the image src
content = re.sub(
    r'<img src="data:image/png;base64,[^"]+"', 
    r'<img src="ChatGPT Image 16 de mar. de 2026, 16_10_13.png"', 
    content
)

# 2. Make it larger (e.g. max-width 780px -> 900px)
content = content.replace(
    '.hero-mockup img{width:100%;max-width:780px;',
    '.hero-mockup img{width:100%;max-width:960px;'
)

with open(file_path, 'w', encoding='utf-8') as f:
    f.write(content)

print("Replacement successful.")
