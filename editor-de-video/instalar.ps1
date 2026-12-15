# Cria a pasta «Editor de Vídeo» na Área de Trabalho e instala as ferramentas do tutorial.
# Uso: clique duas vezes em CRIAR-PASTAS.bat  (ou: powershell -ExecutionPolicy Bypass -File instalar.ps1 [-SemFerramentas])
param([switch]$SemFerramentas)
$ErrorActionPreference = 'Continue'
$origem  = Join-Path $PSScriptRoot 'Editor de Vídeo'
$desktop = [Environment]::GetFolderPath('Desktop')   # funciona também com Desktop no OneDrive
$destino = Join-Path $desktop 'Editor de Vídeo'

Write-Host "`n== 01 · Configuração: criando pastas em $destino ==" -ForegroundColor Yellow
if (-not (Test-Path $origem)) { Write-Host "Não achei a pasta '$origem'. Deixe este script ao lado dela." -ForegroundColor Red; exit 1 }
# copia sem sobrescrever nada que já exista no destino
robocopy $origem $destino /E /XC /XN /XO /NFL /NDL /NJH /NJS | Out-Null
foreach ($p in 'vídeos brutos','referências','exportação') {
  if (Test-Path (Join-Path $destino $p)) { Write-Host "  ok  $p" -ForegroundColor Green } else { Write-Host "  falhou  $p" -ForegroundColor Red }
}
if ($SemFerramentas) { Write-Host "`nPastas prontas (ferramentas não instaladas)."; exit 0 }

Write-Host "`n== 02 · Ferramentas (todas gratuitas) ==" -ForegroundColor Yellow
if (-not (Get-Command winget -ErrorAction SilentlyContinue)) {
  Write-Host "winget não encontrado. Instale o 'App Installer' pela Microsoft Store e rode de novo." -ForegroundColor Red; exit 1
}
$pacotes = @(
  @{id='Gyan.FFmpeg';        nome='FFmpeg (cortes)'},
  @{id='yt-dlp.yt-dlp';      nome='yt-dlp (baixar e estudar)'},
  @{id='OpenJS.NodeJS.LTS';  nome='Node.js (para o HyperFrames)'},
  @{id='Python.Python.3.12'; nome='Python (para o Whisper)'}
)
foreach ($p in $pacotes) {
  Write-Host "  instalando $($p.nome)..."
  winget install --id $p.id -e --accept-source-agreements --accept-package-agreements --silent | Out-Null
}
# recarrega o PATH desta janela
$env:Path = [Environment]::GetEnvironmentVariable('Path','Machine') + ';' + [Environment]::GetEnvironmentVariable('Path','User')

Write-Host "  instalando Whisper (legendas)..."
py -3.12 -m pip install --upgrade pip openai-whisper 2>$null
if ($LASTEXITCODE -ne 0) { python -m pip install --upgrade openai-whisper }

Write-Host "  instalando HyperFrames (motion) e as skills dele para o Claude..."
npm install -g hyperframes
npx --yes hyperframes skills update

Write-Host "`n== Verificação ==" -ForegroundColor Yellow
foreach ($c in 'ffmpeg -version','yt-dlp --version','node -v','whisper --help','hyperframes --version') {
  $exe = $c.Split(' ')[0]
  if (Get-Command $exe -ErrorAction SilentlyContinue) { Write-Host "  ok  $exe" -ForegroundColor Green } else { Write-Host "  faltando  $exe (feche e abra o terminal e rode de novo)" -ForegroundColor Red }
}
Write-Host "`nPronto. Abra o Claude Desktop, escolha a pasta '$destino' e cole o prompt de referências\prompts\01-configuracao.md" -ForegroundColor Cyan
explorer.exe $destino
