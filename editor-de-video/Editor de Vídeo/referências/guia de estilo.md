# Guia de estilo — vídeos curtos HIGRA Mining

Base: série «Shots HIGRA Mining · série 15», «Kit de Motion · HIGRA Mining» e a skill motion-apresentacoes.
Ajuste este arquivo sempre que o Vitor aprovar algo novo (é o "bom gosto" do tutorial: quanto mais
referência boa aqui, melhor o Claude edita).

## Formato
- Vertical 9:16, **1080×1920, 30 fps**, H.264, MP4 (Reels, Shorts, TikTok, LinkedIn).
- Horizontal 16:9 1920×1080 só para apresentação/institucional.
- Duração: shots de 15–40 s; institucional ~60 s.

## Paleta (somente a marca)
| Uso | Cor |
|---|---|
| Fundo principal | radial #134883 → #0B2A4D → #071C35 |
| Destaque / palavra-chave / legenda | amarelo #F8AC2E (claro #FFC766) |
| Apoio | azuis #2B6CB8, #6FA3E6 · fundo claro #EEF3F9 |
| Proibido | preto puro, cinza neutro, verde, roxo, vermelho |

## Tipografia
- **Poppins**: 800 em títulos, 300 itálico para palavra de respiro ("_que_"), 600 em rótulos.
- Barlow Condensed 800 caixa-alta para números grandes; Caveat só para nota à mão.

## Legendas
- **1 palavra por vez** (máx. 2 se forem curtas), centralizada, pílula amarela #F8AC2E com texto #0B2A4D, Poppins 800 ~76 px.
- Entrada com pop (scale 0.86 → 1, back.out); cada palavra fica no mínimo 0,4 s.
- Tempos vêm do Whisper (`--word_timestamps True`). Corrigir termos técnicos: HIGRA, anfíbia, recalque, sucção, rotor, selo mecânico.
- Área segura: nada abaixo de y=1600 nem a menos de 120 px das laterais.

## Ritmo de cortes
- Um corte ou mudança visual **a cada ~2 s**; gancho até 2 s.
- Cortar silêncios > 0,35 s e respirações; manter J-cut/L-cut quando a fala atravessa o corte.
- Zoom punch-in de 110–115 % em frases de ênfase (alternar enquadramento entre cortes da mesma câmera).

## Motion (HyperFrames + GSAP)
- Linguagem de água: linhas de fluxo laminar ao fundo, gota que cai e gera ripples, nível de tanque subindo, wipe de água.
- Texto entra palavra por palavra com máscara (mask reveal + split text); ease power3/power4, nada linear exceto o fluxo.
- Glow suave no amarelo; grain 4–8 %; motion blur só em objetos rápidos.
- Abertura: gota → logotipo «HIGRA MINING» + sublinhado amarelo (modelo em `motion/modelo-vinheta-shots/`).
- Encerramento: logotipo + chamada (site/contato) com wipe de água amarela.

## Som
- Trilha discreta (−20 dB sob a voz), whoosh nos cortes de motion, som de água na gota.
- Voz normalizada a −14 LUFS.

## Referências aprovadas
Ver `links.md`. Vídeos de outras marcas vão para `baixadas/` só para estudo de ritmo.
