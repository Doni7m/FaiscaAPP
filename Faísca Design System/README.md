# Faísca — design system

Faísca é um app de microaprendizagem: ideias de livros, pensadores e curiosidades do dia a dia, uma por tela, num feed vertical. O objetivo é trocar o scroll que esvazia pelo scroll que dá repertório. É feito de gente para gente, sem anúncios e sem vender dados. "Faísca" é o nome de trabalho.

## Voz

- Português do Brasil, tratando por **você**. Frases curtas, diretas, sem exclamação.
- Honestidade antes de engajamento: dizer quanto tempo a pessoa passou no app, nunca esconder.
- **Toda ideia tem fonte.** Autor e obra (ou "Curiosidade · Mecânica") no topo do card, em mono maiúsculo. Sem fonte, a ideia não entra.
- Sem clickbait, sem "você não vai acreditar", sem emoji na interface.
- Faça: "Role o feed. Saia com repertório." · "Hoje: 42 ideias, 14 min."
- Não faça: "🔥 Incrível!!" · "Só mais uma…" · "Não perca!"

## Fundamentos visuais

- **Tema Carvão é o padrão** (escuro, quente, não preto puro). O tema Papel é a alternativa clara. A primeira cor de cada token é a do Carvão.
- **Uma brasa por tela.** `brasa` é para o que importa: a ação principal, o logo, a ofensiva. Texto em laranja usa `brasa-text`; texto sobre fundo brasa usa `on-brasa` (carvão), nunca branco.
- **O card papel é o herói do feed.** A ideia em destaque aparece em `papel` com `on-papel`; cards secundários usam `surface-raised` com borda `line`.
- **Bordas, não sombras.** A única sombra é `shadow-card`, no card papel e em cards empilhados.
- **Textura:** um pontilhado sutil (classe `.fa-grain`) sobre `bg`, para a interface parecer feita à mão e não gerada por máquina.
- **Tipografia é o design.** Instrument Serif para ideias e citações; Geist para interface; Geist Mono para metadados. As três vêm do Google Fonts (sem arquivos de fonte).
- **Raios:** botões e campos `radius-md`, cards `radius-lg`, chips `radius-pill`.
- **Toque:** todo alvo tem pelo menos 44px. Margem lateral no celular: `space-5`.
- **Movimento:** com propósito e curto (o logo pulsa na abertura; botões encolhem 3% ao toque). Tudo para com "Reduzir movimento" ligado.

## Logo

A marca é uma brasa (círculo) com seis raios irregulares, desenhada à mão de propósito. Não usar a estrela de quatro pontas típica de apps de IA.

- Versões: brasa sobre carvão (padrão), carvão sobre brasa, papel sobre qualquer fundo escuro. Arquivos em **Logos**.
- Wordmark: "faísca" em Instrument Serif itálico, minúsculo, com o **í** em brasa. Não há arquivo do wordmark: escreva-o em texto com a fonte.
- Área de respiro: metade da largura do símbolo em volta. Tamanho mínimo: 20px.
- Não girar, não aplicar gradiente, não trocar a cor da brasa por outra.

## Ícones

Ícones próprios: traço de 1.8px, cantos e pontas arredondados, grade de 24px, sem preenchimento, e um acento em brasa (o ponto do logo) em cada um. Curtir é **acender** (um fósforo), compartilhar é **passar a faísca**. No app, o traço usa `currentColor` e o acento a classe `ac`. Arquivos e regras em **Icons**.

## Componentes

Button · IdeaCard · OnboardingCard · Chip · TextField · Streak · TabBar · SessionSummary · Loader · EmailSignature. Não há bundle de React: cada componente é HTML + as classes `fa-*` de `components/bundle.css`, que funcionam em React, Flutter Web ou HTML puro.

## Usando este sistema

1. Carregue `tokens.css` (gerado a partir de `tokens.json`) e depois `components/bundle.css`.
2. Coloque `data-theme="dark"` (padrão) ou `data-theme="light"` no `<html>`.
3. Monte as telas com as classes `fa-*` e leia o README de cada componente antes de usar.
