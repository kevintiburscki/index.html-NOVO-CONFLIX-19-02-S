$path = "C:\Users\kevin\Downloads\site conflix atualizado\conflix-site-novo.html"
$content = [System.IO.File]::ReadAllText($path, [System.Text.Encoding]::UTF8)

$newPricingSectionHTML = @"
<section id="precos" class="new-pricing-section" style="padding: 60px 16px; background-color:#111;">
  <div class="new-pricing-glow"></div>
  
  <div style="position:relative; z-index:50; max-width: 800px; margin: 0 auto; text-align:center;">
    <h2 class="new-pricing-title">Tudo isso por menos do que <span class="hl" style="color:var(--primary);">um bolo de festa</span></h2>
    <p class="new-pricing-subtitle" style="font-size: 1.1rem; margin-bottom: 40px;">Acesso vitalício. Uma vez. Para sempre. Sem mensalidade.</p>
  </div>

  <div class="new-pricing-card" style="border-radius: 20px; border: 1px solid rgba(225, 29, 116, 0.2); background: linear-gradient(145deg, #1f1f1f, #141414); max-width: 480px;">
    
    <div style="padding: 32px 32px 16px 32px; text-align: center;">
      <span style="display:inline-block;background:rgba(225,29,116,0.15);color:var(--primary);padding:8px 16px;border-radius:999px;font-size:0.85rem;font-weight:700;text-transform:uppercase;border:1px solid rgba(225,29,116,0.3); margin-bottom: 24px;">
        Vagas abertas — acesse hoje
      </span>

      <h3 style="font-size: 1.4rem; font-weight: 700; line-height: 1.3; margin-bottom: 24px; color:#fff;">
        +12.000 confeiteiras já usam — o que você leva hoje:
      </h3>

      <div style="margin-bottom: 24px; text-align:left;">
        <span style="display:block; color:#9ca3af; font-size: 0.9rem; margin-bottom: 12px; font-weight: 600; text-transform: uppercase;">Resumo do que você recebe</span>
        <div style="display:flex; justify-content:space-between; margin-bottom:8px; border-bottom: 1px solid #333; padding-bottom:4px;"><span style="color:#d1d5db;font-size:0.9rem;">Conflix App (acesso vitalício)</span><span style="color:#9ca3af; text-decoration:line-through;font-size:0.9rem;">R$ 97,00</span></div>
        <div style="display:flex; justify-content:space-between; margin-bottom:8px; border-bottom: 1px solid #333; padding-bottom:4px;"><span style="color:#d1d5db;font-size:0.9rem;">Mini Curso de Site Profissional</span><span style="color:#9ca3af; text-decoration:line-through;font-size:0.9rem;">R$ 97,00</span></div>
        <div style="display:flex; justify-content:space-between; margin-bottom:8px; border-bottom: 1px solid #333; padding-bottom:4px;"><span style="color:#d1d5db;font-size:0.9rem;">150 Receitas com Custo Calculado</span><span style="color:#9ca3af; text-decoration:line-through;font-size:0.9rem;">R$ 47,00</span></div>
        <div style="display:flex; justify-content:space-between; margin-bottom:8px; border-bottom: 1px solid #333; padding-bottom:4px;"><span style="color:#d1d5db;font-size:0.9rem;">Manual da Confeiteira</span><span style="color:#9ca3af; text-decoration:line-through;font-size:0.9rem;">R$ 28,00</span></div>
        <div style="display:flex; justify-content:space-between; margin-bottom:12px; border-bottom: 1px solid #333; padding-bottom:4px;"><span style="color:#d1d5db;font-size:0.9rem;">Guia de Vendas e Persuasão</span><span style="color:#9ca3af; text-decoration:line-through;font-size:0.9rem;">R$ 28,00</span></div>
        <div style="display:flex; justify-content:space-between; font-weight:bold;"><span style="color:#fff;">Valor Total</span><span style="color:#ef4444;text-decoration:line-through;">R$ 297,00</span></div>
      </div>

      <div style="margin-bottom: 24px;">
        <div style="color: #ef4444; font-weight: 700; font-size: 1.1rem; text-decoration: line-through; margin-bottom:4px;">De R$ 297,00</div>
        <div style="display:flex; justify-content:center; align-items:flex-end; gap:4px; line-height: 1;">
          <span style="font-size: 1.8rem; font-weight: 700; color: #22c55e;">R$</span>
          <span style="font-size: 4.5rem; font-weight: 800; color: #22c55e;">37</span>
          <span style="font-size: 1.8rem; font-weight: 700; color: #22c55e;">,00</span>
        </div>
        <div style="margin-top: 12px; display:inline-flex; align-items:center; gap:6px; background:rgba(34,197,94,0.1); color:#22c55e; padding:6px 16px; border-radius:999px; font-weight:600; font-size: 0.9rem;">
          <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="3" stroke-linecap="round" stroke-linejoin="round"><polyline points="20 6 9 17 4 12"/></svg>
          Acesso Vitalício Garantido
        </div>
      </div>

      <ul style="list-style: none; padding: 0; margin: 0 0 32px 0; display: flex; flex-direction: column; gap: 14px; text-align: left;">
        <li style="display:flex; align-items:flex-start; gap:12px; color:#d1d5db; font-size: 0.95rem; line-height:1.4;"><span style="color:#22c55e;font-size:1.1rem;line-height:1;">✅</span> Acesso vitalício ao Conflix — paga uma vez, usa para sempre</li>
        <li style="display:flex; align-items:flex-start; gap:12px; color:#d1d5db; font-size: 0.95rem; line-height:1.4;"><span style="color:#22c55e;font-size:1.1rem;line-height:1;">✅</span> Mini Curso: Como Criar Seu Site Profissional</li>
        <li style="display:flex; align-items:flex-start; gap:12px; color:#d1d5db; font-size: 0.95rem; line-height:1.4;"><span style="color:#22c55e;font-size:1.1rem;line-height:1;">✅</span> 150 Receitas com Custo e Lucro Calculados</li>
        <li style="display:flex; align-items:flex-start; gap:12px; color:#d1d5db; font-size: 0.95rem; line-height:1.4;"><span style="color:#22c55e;font-size:1.1rem;line-height:1;">✅</span> Manual da Confeiteira que Cobra o que Merece (Ebook)</li>
        <li style="display:flex; align-items:flex-start; gap:12px; color:#d1d5db; font-size: 0.95rem; line-height:1.4;"><span style="color:#22c55e;font-size:1.1rem;line-height:1;">✅</span> Guia de Vendas: Lotar Agenda Sem Mendigar Cliente</li>
        <li style="display:flex; align-items:flex-start; gap:12px; color:#d1d5db; font-size: 0.95rem; line-height:1.4;"><span style="color:#22c55e;font-size:1.1rem;line-height:1;">✅</span> Suporte VIP por e-mail e comunidade exclusiva</li>
      </ul>

      <a href="https://pay.cakto.com.br/vctie9m_777504" target="_blank" rel="noopener noreferrer" class="new-pricing-btn" style="box-shadow: 0 12px 20px -5px rgba(225,29,116,0.4); text-transform:uppercase; font-size: 1.1rem;">
        Quero Acesso ao Conflix Agora
      </a>

      <div style="margin-top: 16px; font-size: 0.85rem; color: #9ca3af; text-align: center;">
        <span>Pix ou Cartão</span>
        <span style="margin: 0 4px;">•</span>
        <span>Compra 100% Segura</span>
      </div>
      <div style="display: flex; justify-content: center; gap: 8px; margin-top: 8px; font-weight: bold; font-size: 0.9rem; color:#d1d5db;">
        <span style="color:#eb001b">●<span style="color:#f79e1b">●</span></span>
        <span style="color:#1565c0;font-style:italic">VISA</span>
        <span>ELO</span>
        <span style="color:#22c55e">PIX</span>
      </div>

      <div style="margin-top:24px; display:flex; gap:12px; align-items:center; background: rgba(255,255,255,0.05); padding:16px; border-radius:12px; border:1px solid rgba(255,255,255,0.1); font-size:0.85rem; color:#d1d5db; text-align:left;">
        <img src="data:image/webp;base64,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" alt="Garantia de 21 dias" style="width: 48px; border-radius: 5px; flex-shrink: 0;">
        <div style="text-align:left;">
          <strong style="display:block; color:#fff; font-size:1rem; margin-bottom:2px;">Garantia de 21 dias</strong>
          <span style="font-size:0.85rem; color:#9ca3af;">Se não ficar satisfeito devolvemos 100%.</span>
        </div>
      </div>
    </div>
  </div>
</section>
"@

$content = [regex]::Replace($content, '(?s)<section id="precos" class="new-pricing-section">.*?</section>', $newPricingSectionHTML)

[System.IO.File]::WriteAllText($path, $content, [System.Text.Encoding]::UTF8)

Write-Host "Modifications complete"
