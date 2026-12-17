# Faísca: passagem de trabalho para o Codex

Este arquivo resume o que já foi feito no Faísca e como continuar sem quebrar nada. Leia inteiro antes de mexer no código ou nos cards.

## O que é o projeto

O Faísca é um PWA de microaprendizagem em português do Brasil. O usuário escolhe temas e recebe um feed de cards curtos: ideias, curiosidades e perguntas. Cada card pode ser aberto numa leitura completa, com prática, exemplo e fonte.

- **Stack:** Vite 6, React 18, TypeScript, react-router-dom 7, vite-plugin-pwa (Workbox) e Supabase (Postgres 17, Auth com Google por PKCE).
- **Repositório:** `github.com/Doni7m/FaiscaAPP`, branch `main`.
- **Produção:** https://faisca-mvp.pages.dev, no Cloudflare Pages.
- **Deploy:** automático a cada `git push` na `main`, porque o Cloudflare está ligado ao GitHub. Não há wrangler no projeto. O build leva menos de um minuto.

## Rodar e validar

```sh
npm ci
npm run dev        # porta 5173 com strictPort
npm run build      # tsc --noEmit + vite build; rode antes de cada push
```

A porta 5174 costuma estar ocupada por outro Vite do dono do projeto. Não pare processos que você não iniciou, e não use `--host`.

## Segredos e regras de segurança

- O `.env` está no `.gitignore` e nunca deve ir para o Git. Nunca imprima nos logs os valores dele (senha do banco, `sb_secret`, chave publicável).
- O `.env.example` mostra as variáveis:
  - `VITE_SUPABASE_URL` e `VITE_SUPABASE_PUBLISHABLE_KEY`: usadas pelo app.
  - `SUPABASE_SECRET_KEY`: só para scripts.
  - `SUPABASE_DB_URL`: conexão Postgres pelo session pooler, em `aws-0-eu-central-1.pooler.supabase.com:5432`. O projeto fica na região eu-central-1.
- No Cloudflare Pages, as variáveis `VITE_SUPABASE_*` precisam estar configuradas no painel para o build de produção.
- Só faça commit, push ou deploy quando o dono do projeto pedir. O push publica o site.

## O que foi feito

### App

- **Login com Google** (`src/lib/supabase.ts` e `src/lib/account.ts`):
  - Depois do OAuth, a sessão é detectada e o app redireciona para dentro, em vez de voltar para a tela inicial.
  - No login, `onSignedIn` chama a RPC `register_visit`, que grava `last_seen_at` e `sign_in_count` no perfil.
  - As preferências e os temas vão para as tabelas `profiles` e `user_topic_weights`.
- **Botão de instalar:**
  - `src/lib/install.ts` e `src/components/InstallButton.tsx` usam o evento `beforeinstallprompt` no Android e no desktop.
  - No iOS Safari, mostram as instruções de "Adicionar à Tela de Início".
  - O botão substituiu o antigo "Prévia local" em `src/features/auth/Entry.tsx`.
- **Cards profundos:** em `src/components/IdeaCard.tsx`, o feed mostra o resumo. `IdeaDetail` e `IdeaReading` abrem prática, leitura completa em parágrafos, exemplo, pergunta, trecho original (quando a fonte é de domínio público) e fonte com link.
- **Catálogo** (`src/lib/data.ts`): `loadIdeas()` lê a view `ideas_feed` do Supabase. Se falhar, usa a última cópia em cache. Se não houver cache, usa o seed embutido no bundle (`supabase/seed/ideas.seed.json`).
- **Rotas** (`src/app/App.tsx`): `/entrar`, `/interesses`, `/pronto`, `/feed`, `/biblioteca`, `/ofensiva`, `/perfil`, `/privacidade` e `/termos`.
- **Outros arquivos alterados:** `Feed.tsx`, `Library.tsx`, `Profile.tsx`, `app.css`, `feed.css`, `main.tsx` e `vite.config.ts`.

### Banco (Supabase)

- `supabase/migrations/20261216000000_init.sql` cria:
  - as tabelas `topics`, `sources`, `ideas`, `idea_topics`, `profiles`, `user_topic_weights`, `saved_ideas`, `liked_ideas` e `idea_views`;
  - a view `ideas_feed`;
  - o RLS;
  - o trigger `handle_new_user`.
- `supabase/migrations/20261216010000_profile_sync.sql` adiciona ao perfil `last_seen_at`, `sign_in_count`, `avatar_url` e `updated_at`, mais um backfill e a RPC `register_visit`.
- As duas migrações já foram aplicadas no projeto de produção.

### Conteúdo

- São **372 cards em 124 fios**, com 3 cards por fio, 18 temas e 343 fontes.
- **191 cards têm imagem.** As imagens são arquivos livres do Wikimedia Commons (domínio público ou CC), reduzidos para no máximo 800 px em WebP e servidos pelo próprio app em `public/cards/<id>.webp`. O Wikimedia limita o uso direto dos arquivos por outros sites (erro 429), por isso as imagens ficam no Faísca.
  - O campo opcional `image` do card fica entre `source` e `status`: `{url, alt, credit, license, page, width, height}`. O `alt` também é a legenda; `page` aponta para o arquivo no Commons.
  - Migração `20261217190000_idea_images.sql`: coluna `ideas.image` (jsonb) e `ideas_feed` com `image` no fim. Já aplicada em produção.
  - No feed, a imagem aparece como faixa no topo do card e some em telas com menos de 720 px de altura. Na leitura completa, aparece inteira, com legenda, crédito, licença e link para o Commons.
  - As imagens ficam fora do pré-cache do PWA; o service worker guarda as já vistas (`faisca-card-images`).
- **Narração "Ouvir"**: o feed usa a voz do aparelho (`src/lib/speech.ts`) para ler o tipo, o título, o resumo e a prática. A voz para quando o card sai da tela.
  - Na leitura completa, o botão aparece para cards com MP3 registrado em `card_audio`. O áudio para ao fechar a leitura.
  - Tocar ou guardar o card carrega o MP3 inteiro para o cache offline `faisca-audio`, que guarda até 30 arquivos e atende aos pedidos parciais do player.
- O seed local, o `supabase/seed.sql` e o banco de produção estão iguais (commit `63aab5a`).

## Como criar novos cards

> **Pausa:** o dono do projeto pediu para parar de criar cards depois do lote 18. Só crie novos cards se ele pedir de novo.

O dono do projeto quer cards que ensinem de verdade e deem ideias úteis: inteligentes, bonitos, chamativos e completos. Ele gostou do padrão atual. Mantenha ou supere esse padrão; quantidade não substitui qualidade.

### Modelo de um card

Os campos vêm exatamente nesta ordem:

```json
{
 "id": "prefixo-nome-curto",
 "card_type": "ideia | curiosidade | pergunta",
 "title": "Título com gancho, uma frase que dá vontade de abrir",
 "body": "Resumo de 40 a 60 palavras que já entrega a ideia central.",
 "practice": "Na prática: uma ação concreta que a pessoa pode fazer hoje.",
 "explanation": "Parágrafo 1: o que aconteceu ou o estudo.\n\nParágrafo 2: o mecanismo, o porquê.\n\nParágrafo 3: limites, nuances ou a lição maior.",
 "example": "Um exemplo do dia a dia brasileiro.",
 "question": null,
 "original_excerpt": null,
 "reference": "Revista, volume(número), ano | ou Livro, capítulo",
 "topics": ["tema-principal", "tema-2"],
 "thread_key": "nome-do-fio",
 "thread_order": 1,
 "source": {"kind": "artigo", "title": "Título original", "author": "Autor", "public_domain": false, "url": "https://doi.org/..."},
 "status": "rascunho"
}
```

- **`explanation`:** pelo menos 110 palavras (o ideal é 150 a 200), em 3 parágrafos separados por `\n\n`.
- **`question`:** preencha quando `card_type` for `pergunta`; nos outros tipos, use `null`.
- **`original_excerpt`:** só quando `source.public_domain` for `true`. Use uma tradução própria e curta do trecho, conferida no texto original.
- **`topics`:** use só estes slugs:
  - `arte`, `carros-e-motores`, `ciencia`, `comunicacao`, `curiosidades-do-dia-a-dia`, `dinheiro`
  - `estoicismo`, `fe-e-espiritualidade`, `filosofia`, `habitos`, `historia`, `linguas`
  - `mecanica`, `natureza`, `negocios`, `psicologia`, `saude-do-corpo`, `tecnologia`
- **`source.kind`:** use só `artigo`, `livro`, `guia`, `documento`, `relatorio`, `enciclopedia`, `carta`, `dicionario`, `ensaio` ou `poema`.

### Regras de qualidade

1. **Tudo verificável.** Nunca escreva DOI, número, data ou citação de memória.
   - Confira cada DOI na API do Crossref: `https://api.crossref.org/works/<DOI>`. Para achar o DOI certo, use `works?query.bibliographic=...`. Confira também autores, ano e revista.
   - **Verifique se o artigo foi retratado.** O título começa com "RETRACTED" ou há `is-retracted-by` na resposta. Exemplo: Ariely e Wertenbroch (2002), sobre prazos, foi retratado e não deve ser usado.
   - Confira URLs com curl e aceite 200. Um 403 de bloqueio de robô também serve. Se a página não existir, use `"url": null`.
   - No Windows, o curl precisa de `--ssl-no-revoke`.
2. **Citações de domínio público.** Baixe o texto (por exemplo, `https://www.gutenberg.org/cache/epub/<n>/pg<n>.txt`, ou o The Latin Library para Sêneca) e localize o trecho antes de traduzir. Não copie traduções modernas protegidas, como a Bíblia Almeida: reescreva com palavras próprias.
3. **Histórias duvidosas.** Se uma anedota não estiver confirmada, apresente como "uma história tradicional" ou troque por outra. Não invente detalhes.
4. **Sem repetição.** Antes de escrever, procure o assunto no seed (por palavras-chave no `title`, no `body` e na `explanation`) para não repetir temas já cobertos. O `thread_key` e o `id` precisam ser novos.
5. **Equilíbrio de temas.** Os temas mais fracos são `estoicismo` (cerca de 12), `carros-e-motores`, `linguas`, `fe-e-espiritualidade`, `mecanica` e `arte`. Também faltam cards do tipo `pergunta`; hoje há só 8.
6. **Português do Brasil natural,** com exemplos brasileiros quando fizer sentido. Faça as contas de exemplo e confira os números.

### Validar e aplicar um lote

1. Monte um lote em JSON, por exemplo 5 ou 6 fios com 3 cards cada, fora do repositório ou numa pasta temporária.
2. Rode:

   ```sh
   python -I scripts/add-cards.py caminho/lote.json --sem-banco   # valida, grava o seed e gera o seed.sql
   python -I scripts/add-cards.py caminho/lote.json               # idem, e aplica no Supabase com psql
   ```

   O script recusa:
   - campos fora de ordem;
   - `id` ou fio repetidos;
   - tema ou `kind` inválidos;
   - trecho original de fonte que não é de domínio público;
   - explicação curta ou fora de 3 parágrafos;
   - fio sem as ordens 1, 2 e 3.

   Para gerar só o SQL, use `npm run db:seed-sql`. O SQL faz upsert, então pode ser reaplicado sem problema.
3. Rode `npm run build` e, se o dono pedir, faça o commit e o push. O push publica o site.
4. Com a voz aprovada configurada em `GOOGLE_TTS_VOICE`, gere e publique só os cards do lote. Substitua os exemplos pelos IDs novos.

   ```sh
   node scripts/build-audio.mjs --simular id-do-card outro-id
   node scripts/build-audio.mjs --gerar --enviar id-do-card outro-id
   ```

   Os MP3 locais ficam em `audio-out/` e os publicados no bucket público `audio`. O nome contém um hash do texto e da voz. O script reaproveita um áudio já gerado e registra cada publicação em `card_audio`. Use `--enviar` sozinho para publicar MP3 já gerados. O envio usa `SUPABASE_SECRET_KEY` no terminal. Use `--todos --confirmo-custo` somente para um lote completo autorizado.
4. Com a voz aprovada configurada em `GOOGLE_TTS_VOICE`, gere e publique só os cards do lote. Substitua os exemplos pelos IDs novos.

   ```sh
   node scripts/build-audio.mjs --simular id-do-card outro-id
   node scripts/build-audio.mjs --gerar --enviar id-do-card outro-id
   ```

   Os MP3 locais ficam em `audio-out/` e os publicados no bucket público `audio`. O nome contém um hash do texto e da voz. O script reaproveita um áudio já gerado e registra cada publicação em `card_audio`. Use `--enviar` sozinho para publicar MP3 já gerados. O envio usa `SUPABASE_SECRET_KEY` no terminal. Use `--todos --confirmo-custo` somente para um lote completo autorizado.

## Assuntos já pesquisados (usados no lote 18)

As fontes abaixo foram conferidas, mas os cards ainda não foram escritos.

- **Estoicismo, cartas de Sêneca:** texto latino em thelatinlibrary.com, nos arquivos `sen/seneca.ep1.shtml`, `ep2`, `ep3` e `ep5`.
  - Carta 1: "vindica te tibi", sobre recuperar o tempo.
  - Carta 18: "hoc est quod timebatur?", sobre ensaiar a pobreza por alguns dias.
  - Carta 28: "Animum debes mutare, non caelum", sobre a viagem que não cura.
  - Carta 47: "Servi sunt. Immo homines", sobre os escravos que também são gente.
- **Estoicismo, Marco Aurélio:** Gutenberg 2680, livro IV. O 4.3 fala do retiro dentro de si; o 4.49 compara a pessoa a um promontório. Os cards já existentes usam II.1, V.20, IX.2 e IX.30.
- **Línguas:**
  - efeito bouba/kiki em 25 línguas: `10.1098/rstb.2020.0390`;
  - "Huh?" como palavra universal: `10.1371/journal.pone.0078273`;
  - associações entre som e significado em milhares de línguas: `10.1073/pnas.1605782113`.
- **Fé:**
  - Boécio, *A Consolação da Filosofia* (Gutenberg 14328), livro II, com a roda da Fortuna;
  - Irmão Lourenço, *A Prática da Presença de Deus* (Gutenberg 5657), com a oração no meio da cozinha;
  - Juliana de Norwich, *Revelations of Divine Love* (Gutenberg 52958).
- **Negócios e equipes:**
  - o efeito Hawthorne revisto: `10.1257/app.3.1.224`;
  - a preguiça social: `10.1037/0022-3514.37.6.822`;
  - a lei de Brooks, de *The Mythical Man-Month* (1975), com `url: null`.
- **Curiosidades sobre sabores:**
  - o receptor da capsaicina (TRPV1): `10.1038/39807`;
  - aves não sentem o ardor da pimenta: `10.1038/35086653`;
  - Ikeda e o umami: `10.1093/chemse/27.9.847`.

## Pendências

- **Supabase (painel do dono):** em Authentication → URL Configuration, conferir:
  - Site URL: `https://faisca-mvp.pages.dev`;
  - Redirect URLs: `https://faisca-mvp.pages.dev/**` e `http://localhost:5173/**`.
- **Sincronização:** as ideias guardadas e as curtidas ainda ficam só no aparelho (`src/lib/local.ts`). As tabelas `saved_ideas` e `liked_ideas` já existem no banco; falta ligar o app a elas.
- **Tamanho do bundle:** o seed embutido aumenta o bundle; o precache do PWA tem cerca de 1,35 MB, e o build mostra um aviso de chunk grande. Uma melhoria possível é carregar o seed por import dinâmico ou como JSON estático, só quando o Supabase falhar.
- **README:** ainda descreve a fase de prévia local e deve ser atualizado.
