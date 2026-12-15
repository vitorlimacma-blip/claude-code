---
name: "apresentacoes-tecnicas"
description: "Use ao criar ou revisar qualquer apresentação, deck ou slides do Vitor (trabalho na HIGRA ou faculdade): roteiro antes, títulos-afirmação, visual técnico e revisão final."
---

# Apresentações técnicas — padrão do Vitor

## 1. Antes de montar: briefing
Confira se o pedido traz os 9 itens. Pergunte só o que faltar e mudar o resultado (no máximo 3 perguntas):
1. Tema
2. Objetivo (o que o público deve entender, decidir ou aprovar)
3. Público e duração (diretoria, banca, montadores, cliente; minutos; nº de slides)
4. Estrutura (lista de seções, se o usuário já tiver)
5. Material (anexos, planilhas, fotos, prints de CAD)
6. Visual (template ou design system, cores, estilo)
7. Texto (densidade)
8. Movimento (animações e transições)
9. Formato (Slides do Claude por padrão; .pptx só se pedido)

Padrões quando o usuário não disser:
- Público técnico-industrial, 16:9, cerca de 1 slide por minuto.
- Trabalho na HIGRA (desde dez/2026): timbrado novo, Proposta B «Órbita» (ou C «Contorno», se pedida).
  - Fonte e cores: Poppins, azul-marinho #0D2340, amarelo #F8AC2E e azul #134883.
  - Capa azul-marinho: foto dentro de um círculo, arco amarelo de 3/4 e ponto da órbita.
  - Divisores amarelos: arco azul-marinho, número grande da seção e pontos de progresso.
  - Slides de conteúdo brancos: logo no canto superior direito, sobretítulo com anel amarelo e número da página dentro de um círculo amarelo no canto inferior direito.
  - Encerramento azul-marinho: logo dentro do círculo com o arco.
  - Referência pronta: deck "Selo Mecânico R2-360 — Treinamento técnico (v5 Órbita)" no Canva.
- Pode inovar dentro do timbrado, sem fugir dele.
- Se houver design system da HIGRA na conta, use-o sempre.

## 1b. Estrutura por etapas (referência: apresentação do TCC Volvo FMX v13)
- Organize o deck em 4 a 6 etapas numeradas (01, 02...) que sigam a lógica contexto → objetivo/pergunta → método/funcionamento → resultados/análise → conclusão, mas com nomes próprios do tema, nunca o padrão de faculdade ("Introdução, Objetivo, Metodologia"). Ex. no Selo: Funcionamento · Montagem · Falhas · Efeitos · Prevenção.
- Abertura com o problema e uma pergunta-guia; o último slide de conteúdo responde a ela.
- Rodapé com navegador de etapas (todas as etapas listadas, a atual destacada em pílula azul-marinho) e sobretítulo com o número da etapa ("03 · MODO DE FALHA 1").
- Divisores numerados entre etapas quando o deck for longo; slides de reserva em apêndice no fim.

## 2. Roteiro primeiro
Sempre entregue primeiro um roteiro em tabela (nº, título-afirmação, conteúdo, layout sugerido) e espere aprovação. Pule esta etapa só se o usuário disser "pode montar direto" ou estiver ausente.

## 3. Regras de conteúdo
- Títulos-afirmação: o título diz a conclusão ("Rolamentos concentram 48% das falhas"), não o assunto ("Resultados").
- Uma ideia por slide; no máximo 3 tópicos curtos; o restante vai nas notas do apresentador.
- Para diretoria: resumo executivo no slide 2.
- Para banca acadêmica: problema → objetivo → metodologia → resultados → conclusão → referências.
- Para treinamento operacional: passo a passo numerado, muita imagem, pouco texto, alertas de segurança destacados.
- Nunca invente números, normas ou citações. Use espaços reservados como [R$ __] e liste-os na resposta.
- Dados de planilha viram gráfico; a maior barra ou o dado-chave fica em destaque e o título traz a conclusão.
- A cor nunca é o único sinal: o texto também diz ("Classe A · crítico").

## 3b. Acabamento visual (preferências do Vitor)
- Nada de quinas a 90°: cartões, painéis, imagens e tabelas sempre arredondados. Tabelas viram linhas em cartões arredondados com cabeçalho em pílula.
- Cartões com sombra suave atrás em vez de borda; se usar borda, de baixo contraste. Borda cinza forte em todo cartão parece "feito por IA".
- Ícones de traço fino e conjunto único (ex.: Lucide), nas cores da marca, nos cartões e rótulos.
- Imagens reais (CAD, manual, fotos) primeiro; imagens da web ou do banco do Canva Pro onde agregarem.
- No Canva, títulos em Montserrat bold (o Canva não reconhece "Montserrat ExtraBold").

## 4. Vocabulário de layouts
Escolha entre: capa, agenda em cartões, slide divisor, duas colunas (texto + imagem), número em destaque (KPI), gráfico com título-afirmação, comparativo antes × depois, tabela ou matriz de criticidade, fluxograma, linha do tempo, citação e encerramento com próximos passos.

## 5. Movimento
A assinatura visual é a transição Match & Move (Canva "Combinar", PowerPoint "Transformar/Morph"), aplicada a todas as páginas com 1–1,2 s.

Regra de ouro: **duplique a página e mude só o que se move.**
- O Combinar só anima elementos idênticos (mesma forma, imagem ou texto). Um elemento sem par no slide seguinte apenas esmaece.
- Por isso, os elementos-chave precisam existir nos dois slides: logo, círculo amarelo, arco, bloco azul-marinho e painel de imagem. Eles mudam de posição, escala ou cor de um slide para o outro.
- Um círculo que cresce até cobrir o slide vira fundo de divisor.
- No Canva: importar o .pptx, aplicar "Combinar" a todas as páginas e não usar "Animação Mágica", que substitui as transições.

Biblioteca de técnicas (vídeos de referência que o Vitor enviou):

1. **Colagem circular com máscara de 3/4**
   - Grade 2×2 de imagens num círculo, coberta por uma máscara de 3/4 que gira 90° por página para revelar uma imagem de cada vez.
   - O círculo pode ficar meio fora do slide, e a cor de fundo pode mudar a cada página.
   - Uso: modos de falha, 4 componentes, 4 bombas.
2. **Forma-guia gigante**
   - Um quadrado de canto bem arredondado (ou o arco da Órbita), girado e meio fora do slide, que muda de posição, escala e rotação a cada slide e no encerramento vira círculo.
   - O objeto recortado (PNG sem fundo) fica na frente da forma, e o título enorme fica atrás do objeto, criando profundidade.
3. **Anéis de progresso**
   - Anéis cinza com linha em gradiente e um arco amarelo que anda até a etapa atual.
   - Na etapa ativa, o número vira ícone + legenda.
   - Uso: próximos passos, cronograma, etapas de IT e peritagem.
4. **Sanfona de faixas**
   - 3–4 faixas verticais lado a lado, uma por item, com foto ou produto e número grande translúcido.
   - Na página do item, a faixa dele se expande para ocupar a tela, as outras viram tiras na borda e o produto cresce e gira levemente.
   - Uso: comparar bombas, alternativas, versões.
5. **Menu lateral + painel**
   - Caixas arredondadas com as etapas numa coluna e um painel branco grande ao lado.
   - A etapa ativa ganha destaque e o painel troca de conteúdo e imagem.
   - Uso: processos, procedimentos, roteiro do treinamento.
6. **Editorial em 2 cores**
   - Tipografia gigante.
   - Divisor com "wipe": um bloco de cor cresce até cobrir o slide.
   - Imagem recortada que atravessa vários slides.
   - Lista com foco por opacidade: o item ativo forte e os outros a ~25%.
   - Linha do tempo com marcos.
   - Citação ou KPI com aspas ou número gigantes.
7. **Mesmo layout, nova cor**
   - A cor de fundo muda, o título gigante fica cortado na borda e o objeto entra pela lateral.
   - Uso: uma página por equipamento ou cliente.

Também valem, com moderação:
- contador no KPI principal;
- revelação por clique em listas de ações.

Avise que, no PDF exportado, as animações ficam estáticas.

## 6. Revisão antes de entregar
- [ ] Lendo só os títulos, a história faz sentido?
- [ ] Algum slide com mais de 3 tópicos ou texto abaixo de 24px?
- [ ] Números conferidos contra a fonte e espaços reservados listados?
- [ ] Contraste legível e nada vazando do slide?
- [ ] Notas do apresentador em todos os slides de conteúdo?
Na resposta final: uma linha sobre o que foi feito, os espaços reservados pendentes e uma sugestão de próximo passo.