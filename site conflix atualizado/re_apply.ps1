$path = "C:\Users\kevin\Downloads\site conflix atualizado\conflix-site-novo.html"
$content = [System.IO.File]::ReadAllText($path, [System.Text.Encoding]::UTF8)

# 1. Replace the base64 image and size
$content = [regex]::Replace($content, '<img src="data:image/png;base64,[^"]+"', '<img src="ChatGPT Image 16 de mar. de 2026, 16_10_13.png"')
$content = $content.Replace('.hero-mockup img{width:100%;max-width:780px;', '.hero-mockup img{width:100%;max-width:900px;')

# 2. Add Headline below VSL
$oldVsl = @"
      <div class='vsl-btn' id='vsl-btn'>
        <span class='vsl-btn-top'>Seu video ja comecou</span>
        <svg class='vsl-btn-icon' viewBox='0 0 24 24'><polygon points='11 5 6 9 2 9 2 15 6 15 11 19 11 5'/><line x1='23' y1='9' x2='17' y2='15'/><line x1='17' y1='9' x2='23' y2='15'/></svg>
        <span class='vsl-btn-bottom'>Clique para ouvir</span>
      </div>
    </div>
  </div>
</div>
"@
$newHeadline = @"
      <div class='vsl-btn' id='vsl-btn'>
        <span class='vsl-btn-top'>Seu video ja comecou</span>
        <svg class='vsl-btn-icon' viewBox='0 0 24 24'><polygon points='11 5 6 9 2 9 2 15 6 15 11 19 11 5'/><line x1='23' y1='9' x2='17' y2='15'/><line x1='17' y1='9' x2='23' y2='15'/></svg>
        <span class='vsl-btn-bottom'>Clique para ouvir</span>
      </div>
    </div>
  </div>
</div>

<div style="text-align:center; padding: 48px 16px 0;">
  <h2 style="font-family:'Inter',sans-serif;font-size:clamp(1.4rem,4vw,2.4rem);font-weight:900;letter-spacing:-.02em;color:var(--fg);max-width:760px;margin:0 auto;">
    Conflix agora com <span class="hl">novas funções</span> e <span class="hl">visual novo</span>
  </h2>
</div>
"@
$content = $content.Replace($oldVsl, $newHeadline)


# 3. Apply CSS for React Component
$newCss = @"
/* ─── NEW REACT-STYLE PRICING COMPONENT ─── */
.new-pricing-section {
  background-color: #000000;
  padding: 80px 16px;
  position: relative;
  overflow: hidden;
  color: white;
  text-align: center;
}
.new-pricing-title {
  font-family: 'Inter', sans-serif;
  font-size: clamp(2rem, 5vw, 2.5rem);
  font-weight: 500;
  color: white;
  margin: 0 auto 8px;
  position: relative;
  z-index: 10;
  max-width: 600px;
}
.new-pricing-subtitle {
  color: #d1d5db;
  margin: 0 auto 48px;
  position: relative;
  z-index: 10;
}
.new-pricing-glow {
  position: absolute;
  top: 0; left: 10%; right: 10%;
  width: 80%; height: 100%;
  background-image: radial-gradient(circle at center, var(--primary) 0%, transparent 70%);
  opacity: 0.6;
  mix-blend-mode: multiply;
  z-index: 0;
}
.new-pricing-card {
  position: relative;
  max-width: 450px;
  margin: 0 auto;
  border-radius: 12px;
  border: 1px solid #262626;
  background: linear-gradient(to right, #171717, #262626, #171717);
  box-shadow: 0px -13px 300px 0px var(--primary);
  z-index: 20;
  text-align: left;
}
.new-pricing-card-header {
  padding: 24px;
}
.new-pricing-plan-name {
  font-size: 1.875rem;
  margin-bottom: 8px;
}
.new-pricing-price {
  font-size: 2.25rem;
  font-weight: 600;
  display: flex;
  align-items: baseline;
}
.new-pricing-period {
  font-size: 1rem;
  color: #d1d5db;
  margin-left: 4px;
  font-weight: normal;
}
.new-pricing-desc {
  font-size: 0.875rem;
  color: #d1d5db;
  margin-top: 8px;
}
.new-pricing-content {
  padding: 0 24px 24px 24px;
}
.new-pricing-btn {
  display: block;
  width: 100%;
  padding: 16px;
  margin-bottom: 24px;
  font-size: 1.25rem;
  border-radius: 12px;
  text-align: center;
  background: linear-gradient(to top, var(--primary), hsl(340,68%,65%));
  box-shadow: 0 10px 15px -3px rgba(225,29,116,0.3);
  border: 1px solid var(--primary);
  color: white;
  text-decoration: none;
  font-weight: 500;
  transition: all 0.2s ease;
}
.new-pricing-btn:hover {
  transform: translateY(-2px);
  filter: brightness(1.1);
}
.new-pricing-features-wrap {
  padding-top: 16px;
  border-top: 1px solid #404040;
}
.new-pricing-features-title {
  font-weight: 500;
  font-size: 1rem;
  margin-bottom: 12px;
}
.new-pricing-features-list {
  list-style: none;
  margin: 0; padding: 0;
  display: flex;
  flex-direction: column;
  gap: 8px;
}
.new-pricing-features-list li {
  display: flex;
  align-items: flex-start;
  gap: 8px;
}
.new-pricing-features-list li::before {
  content: '';
  display: block;
  width: 10px; height: 10px;
  background-color: #737373;
  border-radius: 50%;
  margin-top: 6px;
}
.new-pricing-features-list span {
  font-size: 0.875rem;
  color: #d1d5db;
  line-height:1.4;
}
</style>
"@
$content = $content.Replace('</style>', $newCss)


# 4. Replace the Pricing Section with new React Style
$oldPricingStart = '<section id="precos" class="pricing">'
$oldPricingEnd = '</section>'

# This regex replaces the entire <section id="precos" class="pricing">...</section> chunk
$newPricingHTML = @"
<section id="precos" class="new-pricing-section">
  <div class="new-pricing-glow"></div>
  
  <div style="position:relative; z-index:50;">
    <h2 class="new-pricing-title">Planos que funcionam melhor para você</h2>
    <p class="new-pricing-subtitle">Acesso vitalício. Uma vez. Para sempre. Sem mensalidade.</p>
  </div>

  <div class="new-pricing-card">
    <div class="new-pricing-card-header">
      <h3 class="new-pricing-plan-name">Acesso Vitalício Garantido</h3>
      <div class="new-pricing-price">
        R$ 37<span class="new-pricing-period">,00 / único</span>
      </div>
      <p class="new-pricing-desc">De R$ 297,00</p>
    </div>
    <div class="new-pricing-content">
      <a href="https://pay.cakto.com.br/vctie9m_777504" target="_blank" rel="noopener noreferrer" class="new-pricing-btn">Quero Acesso ao Conflix Agora</a>
      <div class="new-pricing-features-wrap">
        <h4 class="new-pricing-features-title">Tudo que você recebe hoje:</h4>
        <ul class="new-pricing-features-list">
          <li><span>Acesso vitalício ao Conflix App</span></li>
          <li><span>Mini Curso: Site Profissional Próprio</span></li>
          <li><span>150 Receitas com Custo Calculado</span></li>
          <li><span>Manual da Confeiteira que Cobra o que Merece</span></li>
          <li><span>Guia de Vendas e Persuasão</span></li>
        </ul>
      </div>
    </div>
  </div>
</section>
"@

$content = [regex]::Replace($content, '(?s)<section id="precos" class="pricing">.*?</section>', $newPricingHTML)

# 5. Adjust the 297 anchoring bonuses
$content = $content.Replace('<span class="old-price">R$ 197,00</span>', '<span class="old-price">R$ 97,00</span>')
$content = $content.Replace('<span class="old-price">R$ 67,00</span>', '<span class="old-price">R$ 47,00</span>')
$content = $content.Replace('<span class="book-old-price">R$ 29,90</span>', '<span class="book-old-price">R$ 28,00</span>')


[System.IO.File]::WriteAllText($path, $content, [System.Text.Encoding]::UTF8)

Write-Host "Modifications complete"
