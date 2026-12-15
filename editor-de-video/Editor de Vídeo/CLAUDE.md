# Editor de Vídeo — instruções para o Claude

Esta pasta é o estúdio de edição de vídeo do Vitor (HIGRA Mining e faculdade).
O Claude trabalha aqui como editor: corta, legenda, anima e exporta. Leia este arquivo
inteiro antes de mexer em qualquer vídeo.

## Pastas
| Pasta | Para quê | Regra |
|---|---|---|
| `vídeos brutos/` | gravações originais (celular, câmera, telas) | **nunca alterar nem apagar**; só ler |
| `referências/` | guia de estilo, skills, prompts, vídeos baixados para estudo, quadros do tutorial | ler antes de editar |
| `referências/baixadas/` | vídeos de referência baixados com yt-dlp | só para estudo; não reutilizar trechos de terceiros no vídeo final |
| `motion/` | projetos HyperFrames (vinhetas, títulos, legendas animadas) | um subprojeto por vídeo |
| `exportação/` | MP4 finais | nome `HIGRA_Shot_NN_Tema.mp4` (sem acentos) |
| `_trabalho/` | arquivos intermediários (cortes, .srt, .json do Whisper) | pode apagar quando o vídeo for aprovado |

## Ferramentas (todas gratuitas)
| Ferramenta | Uso | Comando-base |
|---|---|---|
| **HyperFrames** (HeyGen, open source) | motion: vinhetas, títulos, legendas animadas, overlays — HTML + GSAP → MP4 | `npx hyperframes init`, `check`, `snapshot`, `render` |
| **FFmpeg** | cortes, junções, reenquadrar 9:16, áudio, queimar legendas | ver `referências/comandos.md` |
| **Whisper** | transcrição e legendas com tempo por palavra | `whisper arquivo.mp4 --language pt --word_timestamps True --output_format json` |
| **yt-dlp** | baixar vídeos de referência para estudar ritmo, cortes e legendas | `yt-dlp -o "referências/baixadas/%(title)s.%(ext)s" URL` |

Comandos prontos: `referências/comandos.md`.

## Fluxo de trabalho (4 etapas do tutorial)
1. **Configuração** — conferir que os brutos estão em `vídeos brutos/` e criar `_trabalho/NN_tema/`.
2. **Ferramentas** — `ffprobe` em cada bruto (duração, resolução, fps); transcrever com Whisper.
3. **Estilo** — seguir `referências/guia de estilo.md` (paleta HIGRA, legenda 1 palavra por vez, ritmo de cortes).
   Se o Vitor mandar um vídeo de referência novo, baixar com yt-dlp, extrair quadros e anotar no guia o que mudou.
4. **Edição** — **primeiro um storyboard** (tabela: nº, tempo, imagem, texto na tela, legenda, motion, som) e esperar
   aprovação. Depois cortar, montar, legendar, animar, exportar. Pedidos de ajuste típicos: "deixa o gancho mais rápido",
   "corta os silêncios", "legenda maior".

## Regras de conteúdo
- Gancho nos 2 primeiros segundos: a frase mais forte ou a imagem mais impactante primeiro.
- Nunca inventar dados técnicos (vazão, altura, potência, clientes). Usar o que o Vitor deu ou deixar `[__]` e avisar.
- Não mostrar números reais internos (faturamento, REQs, nomes de clientes) sem o Vitor autorizar.
- Logotipo: wordmark tipográfico «HIGRA MINING» até o Vitor colocar o arquivo em `referências/marca/`.

## Revisão antes de entregar
- `npx hyperframes check` sem erros; `snapshot` em 5–8 tempos e conferir o mosaico.
- Extrair 4 quadros do MP4 final (`ffmpeg -ss T -frames:v 1`) e conferir legenda, cortes e textos dentro da área segura
  (sem texto nos 250 px de baixo e nos 120 px laterais em 1080×1920).
- Áudio a −14 LUFS (`loudnorm`), sem estouro.
- Na resposta: o que foi feito, duração final, onde está o arquivo e uma sugestão de próximo passo.

## Skills e referências já criadas
- `referências/skills/motion-apresentacoes.md` — padrão de motion HIGRA (6 estilos, glossário dos 13 termos, bomba 3D, render).
- `referências/skills/apresentacoes-tecnicas.md` — padrão de apresentações (timbrado Órbita/Contorno, Match & Move).
- `referências/links.md` — artifacts prontos (Shots série 15, Kit de Motion, R2-360 3D...).
