# Faísca

Faísca é um site instalável de microaprendizagem. Depois do login com Google, a pessoa pode responder a um questionário de personalidade e escolher os temas que deseja acompanhar. O modo sem conta também permite testar o fluxo e guarda os dados neste aparelho.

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

## Conta Google e banco

Configure `VITE_SUPABASE_URL` e `VITE_SUPABASE_PUBLISHABLE_KEY` conforme [.env.example](.env.example). Aplique as migrações de [supabase/migrations](supabase/migrations) e o catálogo em [supabase/seed.sql](supabase/seed.sql) ao preparar o projeto. Habilite o provedor Google no Supabase Auth e autorize o retorno `/entrar` para cada origem usada pelo site, incluindo `http://localhost:5173/entrar` para desenvolvimento. [Configuração do Google no Supabase](https://supabase.com/docs/guides/auth/social-sign-in/auth-google).

Temas, preferências, resultados do questionário e IDs dos cards vistos são sincronizados com a conta. O feed usa esses IDs para mostrar ideias inéditas e oferece uma revisão quando o catálogo se esgota. O dispositivo guarda curtidas, ideias salvas, tempo de leitura e alterações aguardando sincronização. Os dados de leitura da prévia anterior continuam acessíveis pelo modo sem conta. O Perfil permite refazer ou apagar o resultado.

## Instalar no iPhone

1. Abra o [Faísca](https://faisca-mvp.pages.dev/) no Safari.
2. Toque em **Compartilhar** e em **Adicionar à Tela de Início**. Se aparecer a opção **Abrir como App da Web**, mantenha-a ativada.
3. Abra o ícone do Faísca na Tela de Início e confira se o app ocupa a tela sem a barra do Safari.

## Conferir a prévia

- Entre com Google ou escolha **Experimentar sem conta**. Responda às 20 afirmações ou pule essa etapa. Identidade de gênero e sexo registrado ao nascer são campos opcionais do perfil.
- Passe pelos 18 temas usando arraste horizontal ou os botões. Confira o resumo de interesses e abra o feed.
- Confira as ideias marcadas como **Descoberta**. Por padrão, o feed reserva uma a cada quatro posições para explorar temas que a pessoa ainda não escolheu, conforme a disponibilidade do catálogo.
- Role para avançar uma ideia por vez. Use **Acender** ou **Guardar** no card, ou acione essas opções com dois toques ou um toque longo. Abra **Mais** para compartilhar ou abrir uma sequência de ideias.
- Abra a Biblioteca para ver e filtrar as ideias guardadas. Em Perfil, experimente alternar entre Carvão e Papel.
- Abra algumas ideias pela primeira vez com conexão, feche a prévia e reabra sem internet. O feed offline usa até 30 ideias recentes, guardadas neste navegador.
- Ative **Ajustes → Acessibilidade → Movimento → Reduzir Movimento** e reabra o app para conferir a abertura sem animação.

O catálogo local tem 354 ideias em português com referências para revisão editorial. No último card, abra **Mais** e escolha **Voltar ao início** para percorrê-las novamente.

## Compartilhar uma ideia

Cada card do catálogo tem um identificador fixo. **Mais → Compartilhar ideia** envia o link público do card. A pessoa pode abrir a leitura no site antes de entrar na conta. No navegador sem compartilhamento nativo, use **Abrir no WhatsApp** ou **Copiar link**.

O build gera um JPEG e uma página com metadados Open Graph para cada card de [ideas.seed.json](supabase/seed/ideas.seed.json). Publique a pasta `dist` completa para disponibilizar as páginas e as imagens. Em outro domínio de produção, defina `VITE_PUBLIC_SITE_URL` antes do build. Ideias adicionadas diretamente ao Supabase abrem pelo link quando estão no catálogo público e recebem a prévia individual após serem incluídas no catálogo versionado e publicadas. [Prévia de links no WhatsApp](https://developers.facebook.com/documentation/business-messaging/whatsapp/link-previews/).

## Como o feed aprende

As afirmações usam uma adaptação editorial em português do Mini-IPIP. A pontuação inverte os itens conforme a chave e resume as respostas em cinco dimensões, cada uma de 0 a 16. O app guarda as pontuações agregadas. Imaginação e organização servem como sinais leves para preferir formatos reflexivos ou práticos. [Estudo do Mini-IPIP](https://pubmed.ncbi.nlm.nih.gov/16768595/) · [Chave de pontuação do IPIP](https://www.ipip.ori.org/MiniIPIPKey.htm).

O ranqueador estima afinidade por tema com uma distribuição Beta, atualizada por tempo de leitura, curtidas, ideias guardadas, compartilhamentos e aprofundamentos. As descobertas recebem um bônus proporcional à incerteza da estimativa e à proximidade com temas conhecidos, calculada pelas etiquetas que aparecem juntas no catálogo. A ordem reduz a repetição de fontes, de temas e de ideias recentes. Sexo e gênero ficam fora do cálculo.

## Estrutura

| Caminho | Conteúdo |
| --- | --- |
| `src/app/` | Rotas, navegação e aviso de atualização |
| `src/features/` | Entrada, questionário, interesses, feed, biblioteca, ofensiva e perfil |
| `src/components/` e `src/styles/` | Componentes, ícones e tokens do Design System |
| `src/lib/` | Catálogo, pontuação, recomendações e sincronização |
| `supabase/seed/ideas.seed.json` | Ideias e referências para revisão editorial |
| `public/` e `vite.config.ts` | Ícones, fontes, manifesto, service worker e configuração do Pages |

Para o Cloudflare Pages, o comando de build é `npm run build` e a saída é `dist`. Disponibilize o site em HTTPS e inclua a origem na lista de retorno do Supabase para habilitar o login.
