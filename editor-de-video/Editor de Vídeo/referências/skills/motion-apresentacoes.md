---
name: "motion-apresentacoes"
description: "Use ao criar motion graphics (vinheta de abertura, intro animada, vídeo curto ou institucional) para apresentações do Vitor, da HIGRA ou da faculdade, em HTML animado e MP4."
---

# Motion graphics para apresentações

Referência visual aprovada: «Kit de Motion · HIGRA Mining» (https://claude.ai/artifact/7GYGmUJxMPt53Li2SFJE4Y). Antes de criar um motion novo, leia o artifact com read_artifact e reaproveite a estrutura, os helpers e o estilo dele.

## Entregas (sempre as duas)
1. **Página HTML animada** publicada como artifact: um player com o stage 1920×1080 escalado, play/pausa, recomeçar, barra de progresso, tela cheia e teclas ← → espaço R.
2. **MP4 1080p 30 fps** de cada motion, enviados com SendUserFile para ir ao 1º slide (ou divisor) no Canva.

## Escolha do estilo pelo contexto da apresentação
O conteúdo (frases, números, rótulos) vem sempre da apresentação em questão. Não invente dados técnicos: use os números que o Vitor deu ou rótulos sem valor.

| Estilo | Quando usar | Recursos |
|---|---|---|
| 1 · Abertura de sistema | portal, painel, indicadores, sistema | fundo escuro; linhas viram ponto e logotipo com rastro (echo); frases curtas palavra a palavra; painel com KPIs contando; cards em leque; órbita de ícones; fecha no logotipo + sublinhado |
| 2 · Tipografia cinética | palestra, treinamento, TCC, metodologia em etapas | fundo alternando azul-claro #EEF3F9 e azul-marinho #0B2A4D; Barlow Condensed 800; notas à mão em Caveat; gota cai na água (ondas e ripples) e a gotinha que salta vira o ponto final; 4 palavras de etapa (digitada, blueprint, letras quicando, carimbo + elipse à mão); gráfico linear × suave; follow-through; mostrador 0–100 % com antecipação |
| 3 · Lançamento de app | app, formulário digital, checklist, sistema mobile | celular em 3D flutuando; brilho colorido ao fundo que muda de cor com a palavra-chave; telas deslizam; cards saltam da tela; leque de 4 telas; ícone + nome no fim |
| 4 · Produto em destaque | equipamento, serviço, proposta comercial | duas cores (amarelo #F8AC2E e azul-marinho #0B2A4D, nunca preto); Poppins 900 caixa-alta; ponto que explode e vira fundo; produto atravessando a tela; selos em pílula; número com contagem; trajeto pontilhado com o produto andando; wipe amarelo para o logotipo |
| 5 · Apresentação pessoal | banca, entrevista, reunião, palestra | linha vira o ponto do nome; foto em círculo com texto girando; tela dividida; grade de pontos piscando; números com contagem e barras; chamada final com cursor clicando |

| 6 · Vídeo institucional (~1 min) | apresentar um sistema/projeto inteiro e seus ganhos | abertura com gota → logotipo; visão geral (ex.: grade de módulos); um capítulo por área de ganho (pílula + título + 3 tópicos à esquerda, tela ilustrativa animada à direita); tubo de progresso no rodapé que enche a cada capítulo; encerramento com a água amarela subindo |

Se o pedido não deixar claro, faça o estilo que melhor encaixa e ofereça outro em uma linha. Vídeos mais longos (1–3 min) são possíveis: mesma técnica, uma timeline mais longa.

Quando o tema é um sistema do Vitor (ex.: Portal Corporativo, https://ponto.higraminingtech.com/hub), abra no Chrome dele para mapear módulos e telas, mas não leve números reais (faturamento, REQs, nomes de clientes) para o vídeo: telas ilustrativas, só estrutura.

## Padrão visual
- HIGRA: só as cores da marca — azul #134883 e amarelo #F8AC2E — e tons/degradês delas (azuis #6FA3E6, #2B6CB8, #0B2A4D, #071C35; amarelo claro #FFC766; fundo claro #EEF3F9). Nada de preto, cinza neutro, verde, roxo ou vermelho. Kit B «Órbita» usa Poppins, Kit C «Contorno» usa Barlow Condensed + Barlow. Siga o kit da apresentação.
- Linguagem de água (bombeamento), minimalista e moderna: linhas de fluxo laminar correndo ao fundo (traços tracejados em movimento), gota que cai e gera ripples, superfície com ondas, tanque enchendo com nível ondulado, partículas fluindo dentro de tubo, transição de água subindo (liquid wipe). Helpers: `flow()`, `runFlow()`, `waveD()`, `liquid()`, `liquidRise()`, `DROP()`.
- Faculdade/pessoal: mesma lógica, com as cores da apresentação.
- Quinas arredondadas em cards, telas e tabelas; sombra suave no lugar de borda de alto contraste.
- Logotipo: wordmark tipográfico até o Vitor mandar o arquivo; foto: círculo com iniciais até ele mandar a foto. Avise que pode trocar.

## Glossário de motion (referência «13 termos de motion») — como aplicar
Use estes recursos de propósito e cite-os ao descrever o vídeo:
1. **Ease in-out** — todo movimento acelera e freia (power3/power4.inOut); nada linear, exceto fluxo contínuo de água.
2. **Motion blur** — em objetos rápidos (bomba atravessando a tela, cards voando): cópias com opacidade decrescente atrás (echo) ou `filter: blur()` só no eixo do movimento via SVG feGaussianBlur stdDeviation="x 0".
3. **Pullback** — começa fechado num detalhe (rotor, selo, impelidor do render em corte) e a câmera recua até mostrar a bomba inteira e depois a instalação na mina (scale do grupo 4→1).
4. **Parallax** — camadas em velocidades diferentes: foto da mina ao fundo devagar, bomba e textos na frente mais rápidos, linhas de fluxo no meio.
5. **Match cut** — liga cenas por forma igual: gota → ponto do logo, ripple → anéis do tanque, círculo do impelidor → círculo da foto pessoal.
6. **Track matte** — título gigante funcionando como janela para foto/vídeo de bomba em operação (`background-clip:text` ou SVG mask com o texto).
7. **Wipe** — transição de cor varrendo a tela; na HIGRA, de preferência o wipe de água (`liquidRise`) ou faixa azul/amarela.
8. **Glitch** — só em cortes rápidos e com moderação (fatias horizontais deslocadas, separação azul/amarelo); evitar em peças institucionais sóbrias.
9. **Mask reveal** — linha desenha e o texto sobe de trás dela (helper `H()` + `.m` já fazem isso).
10. **Split text** — palavra por palavra no ritmo; se houver trilha, sincronizar com as batidas.
11. **Grain** — ruído fino por cima (camada PNG de ruído com opacidade 4–8 %, gerada uma vez e deslocada a cada quadro) para tirar o aspecto «digital demais».
12. **Glow** — brilho suave em elementos amarelos-chave (gota, ponto, palavra destaque): `filter: drop-shadow(0 0 24px rgba(248,172,46,.55))`.
13. **Som** — os MP4 saem sem áudio; quando o Vitor quiser, acrescentar trilha/efeitos (água, whoosh) com ffmpeg e sincronizar cortes e split text com a forma de onda.

## Bomba em 3D (preferir ao render estático)
Para funcionamento, corte, fluxo de água ou vista explodida, NÃO usar a imagem em perspectiva do site: usar o visualizador 3D do Vitor «HIGRA R2-360 3D» (artifact https://claude.ai/artifact/F7GTvJcsPVhar7NsRvZjHH; pacote completo também em Downloads\HIGRA R2-360 3D.zip no PC dele — o modelo modelo.dat.wasm tem 6,7 MB e não sai pelo read_file).
- Servir a pasta por `python3 -m http.server`, apontar three.js r147 para node_modules e abrir no Chrome headless com SwiftShader (`--use-angle=swiftshader --enable-unsafe-swiftshader`).
- Relógio virtual: substituir performance.now e requestAnimationFrame por um passo manual (`__step(33.33)`), para quadros determinísticos.
- API `window.HVX`: `setScene(false)` (sem oficina), `renderer.setClearColor(0,0)` (fundo transparente), `#tRun` click = funcionamento/fluxo, `setFview('bomba'|'xray'|'motor')`, slider `#ex` 0–100 + evento input = vista explodida. Câmera: posicionar `camera.position`/`controls.target` a partir da caixa dos `comps` visíveis (fov 35°, distância ≈ 2,3×raio para a bomba inteira; eixo da bomba em X, sucção do lado +X).
- Captura rápida: `shadowMap.enabled=false`, `setPixelRatio(.8)`, e `renderer.domElement.toDataURL('image/webp')` logo após o passo (mantém alfa); as legendas HTML do visualizador são lidas por quadro (texto, posição, cor) e redesenhadas no vídeo como pílulas.
- No vídeo: sequência .webp com alfa por quadro no render do MP4; WebM VP9 com alfa (`-pix_fmt yuva420p`) na página do player. Leva ~1–6 s por quadro: renderizar em segundo plano.

## Técnica (HTML/GSAP)
- GSAP 3 do cdnjs; fontes do @fontsource no jsDelivr carregadas com FontFace e `document.fonts.ready` antes de montar as timelines.
- Cada motion = uma `gsap.timeline({paused:true})` determinística: nada de CSS animation, Date ou Math.random sem semente. Física (bola, trajetos) num proxy `{t}` com `onUpdate`.
- Helpers: `H('linha|*destaque*|_itálico_')` para palavras com máscara; `letters()`; `draw()` com stroke-dasharray; `count()` para contagem; `rel()` para medir posições ANTES de aplicar transforms iniciais.
- Elementos que só entram mais tarde: `gsap.set(autoAlpha:0)` + `tl.set(autoAlpha:1, t)`, para não vazarem nos primeiros quadros.
- Em `fromTo` com escala em elementos SVG, coloque `transformOrigin` também no objeto inicial. Quando duas tweens mexem no mesmo proxy (nível e fase da onda), dê `onUpdate` às duas.
- Exponha `window.__seek(i,t)`, `window.__dur(i)` e `window.__ready` com `?render=1&scene=n` (sem UI, stage sem escala).

## Render do MP4
- Cópia local do HTML com o GSAP de `node_modules` (npm i gsap @fontsource/poppins @fontsource/barlow-condensed @fontsource/caveat).
- Playwright + Chrome, viewport 1920×1080: para cada quadro `__seek(i, k/30)` → screenshot JPEG q92 → pipe para `ffmpeg -f image2pipe -c:v mjpeg -i - -c:v libx264 -preset veryfast -crf 18 -pix_fmt yuv420p -movflags +faststart`.
- Antes de renderizar, tire 6–10 quadros-chave de cada motion, monte um mosaico e confira sobreposições, textos cortados e elementos vazando. Depois confira 1–2 quadros do MP4 final.
- Nome dos arquivos: `HIGRA_Motion_NN_Nome.mp4` (sem acentos nem símbolos).

## Canva
O MP4 entra no primeiro slide (ou no divisor de seção) e pode tocar automaticamente. Se o Canva estiver conectado e o Vitor pedir, use import-claude-motion-from-url com o link do artifact.