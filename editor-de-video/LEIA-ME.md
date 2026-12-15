# Kit «Editor de Vídeo» — Claude + HyperFrames + FFmpeg + Whisper + yt-dlp

Montado a partir do tutorial (4 etapas: configuração → ferramentas → estilo → edição), já com
o estilo HIGRA, as skills de motion e apresentações e os links do que criamos.

## Como instalar no PC (Windows)
1. Baixe `Editor-de-Video-kit.zip` e extraia em qualquer lugar (ex.: Downloads).
2. Clique duas vezes em **CRIAR-PASTAS.bat**.
   - Cria `Área de Trabalho\Editor de Vídeo` com `vídeos brutos`, `referências`, `exportação` (+ `motion`, `_trabalho`).
   - Instala FFmpeg, yt-dlp, Node.js, Python, Whisper e HyperFrames (via winget/pip/npm).
   - Nada que já exista no Desktop é sobrescrito.
   - Só as pastas, sem instalar nada: `CRIAR-PASTAS.bat -SemFerramentas`.
3. Abra o Claude Desktop (Cowork ou Claude Code), selecione a pasta `Editor de Vídeo`
   e cole `referências\prompts\01-configuracao.md`.

## O que tem dentro
```
Editor de Vídeo/
├─ CLAUDE.md                  instruções que o Claude lê sozinho ao abrir a pasta
├─ vídeos brutos/             suas gravações (o Claude não altera)
├─ referências/
│  ├─ guia de estilo.md       paleta, fonte, legenda 1 palavra por vez, cortes a cada ~2 s
│  ├─ comandos.md             FFmpeg, Whisper, yt-dlp e HyperFrames prontos
│  ├─ links.md                Shots série 15, Kit de Motion, R2-360 3D...
│  ├─ prompts/                01-configuração · 02-ferramentas · 03-estilo · 04-edição
│  ├─ skills/                 motion-apresentacoes · apresentacoes-tecnicas
│  ├─ tutorial/               vídeo do tutorial e quadros
│  ├─ marca/                  ponha aqui o logo e fotos
│  └─ baixadas/               referências baixadas com yt-dlp
├─ motion/modelo-vinheta-shots   projeto HyperFrames 9:16 (gota → logo → frase → legenda)
├─ exportação/                HIGRA_Motion_01_Vinheta_Shots.mp4 (exemplo renderizado)
└─ _trabalho/                 intermediários
```
