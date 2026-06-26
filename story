<!DOCTYPE html>
<html lang="pt-BR">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Estarei na Feira — Story (Editável)</title>
<link href="https://fonts.googleapis.com/css2?family=Playfair+Display:ital,wght@0,700;0,900;1,700;1,900&family=Inter:wght@400;600;700;800&display=swap" rel="stylesheet">
<style>
  * { box-sizing: border-box; margin: 0; padding: 0; }
  body {
    background: #f0f0f0;
    display: flex;
    flex-direction: column;
    align-items: center;
    min-height: 100vh;
    font-family: 'Inter', sans-serif;
    gap: 1rem;
    padding: 2rem;
    justify-content: center;
  }
  .hint { font-size: 13px; color: #888; text-align: center; max-width: 500px; line-height: 1.6; }
  .editor-bar {
    display: flex; gap: 1rem; align-items: center;
    background: #fff; padding: 0.75rem 1.5rem; border-radius: 12px;
    box-shadow: 0 2px 8px rgba(0,0,0,0.08); flex-wrap: wrap; justify-content: center;
  }
  .editor-bar label { font-size: 13px; font-weight: 600; color: #444; }
  .editor-bar input[type="text"] {
    border: 1.5px solid #ddd; border-radius: 8px;
    padding: 0.5rem 0.75rem; font-size: 14px; width: 240px;
  }
  .editor-bar input:focus { outline: none; border-color: #1A7491; }
  .update-btn {
    background: #E8654A; color: #fff; border: none;
    padding: 0.5rem 1.25rem; border-radius: 8px;
    font-size: 13px; font-weight: 700; cursor: pointer;
  }
  .art {
    width: 608px;
    height: 1080px;
    position: relative;
    background: #D4A853;
    overflow: hidden;
    display: flex;
    align-items: center;
    justify-content: center;
  }
  .top-blob {
    position: absolute;
    top: 0; left: 0; right: 0;
    height: 52%;
    background: #0A3D4E;
    clip-path: ellipse(120% 70% at 50% 0%);
  }
  .sun {
    position: absolute;
    top: 60px; right: 60px;
    width: 110px; height: 110px;
    border-radius: 50%;
    background: #F5C842;
  }
  .sun-ring {
    position: absolute;
    top: 40px; right: 40px;
    width: 150px; height: 150px;
    border-radius: 50%;
    border: 4px dashed #F5C842;
    opacity: 0.3;
  }
  .content {
    position: relative; z-index: 2;
    text-align: center;
    display: flex; flex-direction: column;
    align-items: center; gap: 28px;
    width: 100%;
    padding: 0 50px;
    margin-top: 40px;
  }
  .big-text {
    font-family: 'Playfair Display', serif;
    font-size: 100px; font-weight: 900;
    color: #fff; line-height: 1.0;
  }
  .big-text em { font-style: italic; color: #F5C842; }
  .card {
    background: #ffffff;
    border-radius: 24px;
    padding: 36px 44px;
    width: 100%;
    display: flex; flex-direction: column;
    align-items: center; gap: 14px;
    box-shadow: 0 8px 40px rgba(10,61,78,0.25);
  }
  .card-name {
    font-size: 40px; font-weight: 800;
    color: #0A3D4E;
    letter-spacing: 0.04em;
    text-transform: uppercase;
    text-align: center;
    line-height: 1.2;
  }
  .card-sub { font-size: 18px; font-weight: 600; color: #1A7491; letter-spacing: 0.1em; text-transform: uppercase; }
  .pill {
    background: #E8654A; color: #fff;
    font-size: 20px; font-weight: 800;
    padding: 12px 40px; border-radius: 100px;
    letter-spacing: 0.1em; text-transform: uppercase;
    margin-top: 4px;
  }
  .bottom-loc {
    position: absolute;
    bottom: 44px;
    font-size: 18px; font-weight: 700;
    color: #0A3D4E; letter-spacing: 0.08em; text-transform: uppercase;
  }
  .print-btn {
    background: #0A3D4E; color: #fff; border: none;
    padding: 0.75rem 2rem; border-radius: 8px;
    font-size: 14px; font-weight: 700; cursor: pointer;
  }
  @media print {
    body { background: white; padding: 0; }
    .hint, .editor-bar, .print-btn { display: none; }
  }
</style>
</head>
<body>
<p class="hint">✏️ <strong>Arte personalizável!</strong> Digite o nome do seu negócio e clique em "Aplicar".</p>
<div class="editor-bar">
  <label>Nome / Marca:</label>
  <input type="text" id="nome-input" placeholder="Ex: Doces da Ana" maxlength="30">
  <button class="update-btn" onclick="aplicarNome()">✓ Aplicar</button>
</div>
<div class="art">
  <div class="top-blob"></div>
  <div class="sun"></div>
  <div class="sun-ring"></div>
  <div class="content">
    <h1 class="big-text"><em>Estarei</em><br>na Feira!</h1>
    <div class="card">
      <p class="card-name" id="nome-display">SEU NOME / MARCA</p>
      <p class="card-sub">Feira Linear dos Ingleses</p>
      <span class="pill">Todo sábado</span>
    </div>
  </div>
  <p class="bottom-loc">Praia dos Ingleses · Florianópolis</p>
</div>
<button class="print-btn" onclick="window.print()">🖨️ Imprimir / Salvar como PDF</button>
<script>
function aplicarNome() {
  var val = document.getElementById('nome-input').value.trim();
  if (val) document.getElementById('nome-display').textContent = val.toUpperCase();
}
document.getElementById('nome-input').addEventListener('keydown', function(e) {
  if (e.key === 'Enter') aplicarNome();
});
</script>
</body>
</html>
