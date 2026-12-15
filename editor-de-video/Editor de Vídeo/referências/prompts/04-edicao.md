# 04 · Edição

Objetivo do vídeo: [ex.: shot de 30 s mostrando a bomba anfíbia M1-305 trabalhando na cava].
Público: [cliente mineração / LinkedIn / interno]. Formato: 9:16, 1080×1920, 30 fps.

1. Monte primeiro um STORYBOARD em tabela: nº · tempo · imagem (trecho do bruto ou motion) ·
   texto na tela · legenda · motion · som. Gancho em até 2 s, um corte a cada ~2 s. Espere meu ok.
2. Aprovado: corte com FFmpeg, crie os motions no HyperFrames a partir de
   motion/modelo-vinheta-shots, legenda 1 palavra por vez com os tempos do Whisper,
   áudio a −14 LUFS.
3. Rode `npx hyperframes check`, tire 6 quadros do MP4 final e confira área segura.
4. Exporte em exportação/HIGRA_Shot_NN_Tema.mp4 e me diga duração e o que mudou.

Ajustes rápidos que posso pedir depois: "deixa o gancho mais rápido", "corta os silêncios",
"legenda maior", "troca a trilha", "versão 16:9".
