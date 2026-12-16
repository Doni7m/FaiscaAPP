# Faísca

Prévia da Fase 1 do app de microaprendizagem. O feed, os interesses, as ideias guardadas e as preferências funcionam com dados locais. Os botões de acesso simulam a entrada e abrem o onboarding de 18 temas.

## Rodar no computador

Use Node.js 22 ou superior.

```sh
npm ci
npm run dev
```

O Vite mostra a URL local no terminal. Para testar o service worker no computador, gere e abra a versão de produção.

```sh
npm run build
npm run preview
```

## Instalar no iPhone

1. Abra o [Faísca](https://faisca-mvp.pages.dev/) no Safari.
2. Toque em **Compartilhar** e em **Adicionar à Tela de Início**. Se aparecer a opção **Abrir como App da Web**, mantenha-a ativada.
3. Abra o ícone do Faísca na Tela de Início e confira se o app ocupa a tela sem a barra do Safari.

## Conferir a prévia

- Passe pelos 18 temas usando arraste horizontal ou os botões. Confira o resumo de interesses e abra o feed.
- Role para avançar uma ideia por vez. Toque duas vezes no card para acender, segure por meio segundo para guardar e arraste à esquerda em uma ideia com fio para abrir a sequência. Os botões laterais também executam essas ações.
- Abra a Biblioteca para ver e filtrar as ideias guardadas. Em Perfil, experimente alternar entre Carvão e Papel.
- Abra algumas ideias pela primeira vez com conexão, feche a prévia e reabra sem internet. O feed offline usa até 30 ideias recentes, guardadas neste navegador.
- Ative **Ajustes → Acessibilidade → Movimento → Reduzir Movimento** e reabra o app para conferir a abertura sem animação.

O conjunto de revisão tem 30 ideias em português, todas com fonte e status `rascunho`. Ao chegar ao fim, use **Voltar ao início** para percorrê-las novamente. O login real e a sincronização entre dispositivos pertencem à Fase 2.

## Estrutura

| Caminho | Conteúdo |
| --- | --- |
| `src/app/` | Rotas, navegação e aviso de atualização |
| `src/features/` | Entrada, interesses, feed, biblioteca, ofensiva e perfil |
| `src/components/` e `src/styles/` | Componentes, ícones e tokens do Design System |
| `src/lib/` | Catálogo e persistência local |
| `supabase/seed/ideas.seed.json` | Ideias e referências para revisão editorial |
| `public/` e `vite.config.ts` | Ícones, fontes, manifesto, service worker e configuração do Pages |

Para o Cloudflare Pages, o comando de build é `npm run build` e a saída é `dist`. Nenhuma variável de ambiente é necessária para esta fase.
