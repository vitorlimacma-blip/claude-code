# Comandos prontos (PowerShell, a partir da pasta «Editor de Vídeo»)

## Inspecionar
```powershell
ffprobe -v error -show_entries format=duration:stream=width,height,r_frame_rate -of compact "vídeos brutos\bruto.mp4"
```

## FFmpeg — cortes
```powershell
# trecho de 00:12.5 a 00:19.0 (reencoda, corte exato)
ffmpeg -ss 12.5 -to 19 -i "vídeos brutos\bruto.mp4" -c:v libx264 -crf 18 -preset veryfast -c:a aac -b:a 192k _trabalho\c01.mp4

# reenquadrar horizontal → vertical 1080x1920 (corte central)
ffmpeg -i entrada.mp4 -vf "crop=ih*9/16:ih,scale=1080:1920,fps=30" -c:a copy saida_9x16.mp4

# juntar cortes (lista.txt com linhas: file 'c01.mp4')
ffmpeg -f concat -safe 0 -i _trabalho\lista.txt -c copy _trabalho\montagem.mp4

# detectar silêncios (para cortar)
ffmpeg -i bruto.mp4 -af silencedetect=noise=-35dB:d=0.35 -f null - 2>&1 | Select-String silence_

# normalizar voz a -14 LUFS
ffmpeg -i montagem.mp4 -af loudnorm=I=-14:TP=-1.5:LRA=11 -c:v copy final_audio.mp4

# sobrepor motion com alfa (WebM VP9) sobre o vídeo
ffmpeg -i montagem.mp4 -i motion.webm -filter_complex "[0][1]overlay=0:0" -c:a copy com_motion.mp4

# queimar legenda .ass/.srt
ffmpeg -i montagem.mp4 -vf "subtitles=_trabalho/legenda.ass" -c:a copy exportação\HIGRA_Shot_01_Tema.mp4

# quadro para conferir
ffmpeg -ss 3 -i exportação\HIGRA_Shot_01_Tema.mp4 -frames:v 1 _trabalho\check_3s.png
```

## Whisper — legendas
```powershell
whisper "vídeos brutos\bruto.mp4" --language pt --model small --word_timestamps True --output_format json --output_dir _trabalho
whisper "vídeos brutos\bruto.mp4" --language pt --model small --output_format srt --output_dir _trabalho
```
Modelos: `small` (rápido), `medium` (melhor em termos técnicos). O 1º uso baixa o modelo.

## yt-dlp — baixar e estudar referências
```powershell
yt-dlp -f "bv*[height<=1920]+ba/b" -o "referências\baixadas\%(uploader)s - %(title)s.%(ext)s" URL
# quadros a cada 1 s para estudar ritmo e legendas
ffmpeg -i "referências\baixadas\video.mp4" -vf "fps=1,scale=270:-1,tile=6x5" "referências\baixadas\mosaico_%02d.png"
```

## HyperFrames — motion
```powershell
cd motion
npx hyperframes init 02-tema --example blank --resolution portrait
cd 02-tema
npx hyperframes preview          # abre o estúdio no navegador
npx hyperframes check            # lint + layout + contraste + área segura
npx hyperframes snapshot --at 1,3,5
npx hyperframes render -o ..\..\exportação\HIGRA_Motion_02_Tema.mp4
```
Modelo pronto: `motion\modelo-vinheta-shots` (copie a pasta e edite o `index.html`).
