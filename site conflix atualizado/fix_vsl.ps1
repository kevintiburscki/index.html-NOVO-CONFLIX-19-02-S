$file = 'c:\Users\kevin\Downloads\site conflix atualizado\conflix-site-novo.html'
$content = [System.IO.File]::ReadAllText($file, [System.Text.Encoding]::UTF8)

$startTag = '<div style="text-align:center; padding: 32px 16px 0; max-width: 900px; margin: 0 auto;">'
$startIdx = $content.IndexOf($startTag)

# Find the closing </div> of this block (after the pink <p> tag)
$pinkPEnd = $content.IndexOf('</p>', $startIdx)
$closingDiv = $content.IndexOf('</div>', $pinkPEnd)
$endIdx = $closingDiv + 6

Write-Host "Replacing from $startIdx to $endIdx"

$newVsl = @'
<div style="text-align:center; padding: 32px 16px 0; max-width: 900px; margin: 0 auto;">
  <style>
    #vsl-wrapper {
      position: relative;
      width: 100%;
      border-radius: 16px;
      overflow: hidden;
      box-shadow: 0 24px 48px rgba(0,0,0,0.4);
      background: #000;
      cursor: pointer;
    }
    #vsl-video {
      width: 100%;
      display: block;
      border-radius: 16px;
    }
    #vsl-overlay {
      position: absolute;
      top: 0; left: 0;
      width: 100%; height: 100%;
      background: rgba(0,0,0,0.30);
      display: flex;
      flex-direction: column;
      align-items: center;
      justify-content: center;
      border-radius: 16px;
    }
    #vsl-overlay-label-top {
      color: #fff;
      font-size: 1.05rem;
      font-weight: 700;
      letter-spacing: 0.04em;
      margin-bottom: 18px;
      text-shadow: 0 2px 8px rgba(0,0,0,0.6);
    }
    #vsl-play-btn {
      width: 90px;
      height: 90px;
      border-radius: 50%;
      background: rgba(232,62,140,0.5);
      display: flex;
      align-items: center;
      justify-content: center;
      animation: vsl-pulse 2s ease-in-out infinite;
      cursor: pointer;
      border: none;
      outline: none;
    }
    @keyframes vsl-pulse {
      0%   { transform: scale(1);    box-shadow: 0 0 0 0 rgba(232,62,140,0.55); }
      50%  { transform: scale(1.06); box-shadow: 0 0 0 22px rgba(232,62,140,0); }
      100% { transform: scale(1);    box-shadow: 0 0 0 0 rgba(232,62,140,0); }
    }
    #vsl-overlay-label-bottom {
      color: #fff;
      font-size: 0.9rem;
      font-weight: 600;
      letter-spacing: 0.04em;
      margin-top: 14px;
      text-shadow: 0 2px 8px rgba(0,0,0,0.6);
    }
  </style>

  <div id="vsl-wrapper" onclick="vslPlay()">
    <video id="vsl-video" muted playsinline preload="auto" loop>
      <source src="vsl.mp4" type="video/mp4">
    </video>
    <div id="vsl-overlay">
      <div id="vsl-overlay-label-top">Seu v&#237;deo j&#225; come&#231;ou</div>
      <button id="vsl-play-btn">
        <svg width="34" height="34" viewBox="0 0 24 24" fill="none" stroke="#fff" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round">
          <polygon points="11 5 6 9 2 9 2 15 6 15 11 19 11 5" fill="#fff" stroke="none"/>
          <line x1="23" y1="9" x2="17" y2="15"/>
          <line x1="17" y1="9" x2="23" y2="15"/>
        </svg>
      </button>
      <div id="vsl-overlay-label-bottom">Clique para ouvir</div>
    </div>
  </div>

  <script>
    (function() {
      var video = document.getElementById('vsl-video');
      if (video) { video.play().catch(function(){}); }
    })();

    function vslPlay() {
      var video = document.getElementById('vsl-video');
      var overlay = document.getElementById('vsl-overlay');
      overlay.style.display = 'none';
      video.muted = false;
      video.loop = false;
      video.currentTime = 0;
      video.play();
    }
  </script>

  <p style="margin-top: 22px; font-size: 1.8rem; color: var(--primary); font-weight: 800; letter-spacing: 0.01em; text-transform: uppercase;">Conflix com novas fun&#231;&#245;es e agora um novo visual</p>
</div>
'@

$newContent = $content.Substring(0, $startIdx) + $newVsl + $content.Substring($endIdx)
[System.IO.File]::WriteAllText($file, $newContent, [System.Text.Encoding]::UTF8)
Write-Host "VSL corrigida e salva!"
