-- Gerado por scripts/build-seed-sql.mjs. Não edite à mão.
begin;

insert into public.topics (slug, name, sort) values
  ('filosofia', 'Filosofia', 1),
  ('estoicismo', 'Estoicismo', 2),
  ('psicologia', 'Psicologia', 3),
  ('historia', 'História', 4),
  ('ciencia', 'Ciência', 5),
  ('mecanica', 'Mecânica', 6),
  ('carros-e-motores', 'Carros e motores', 7),
  ('dinheiro', 'Dinheiro', 8),
  ('negocios', 'Negócios', 9),
  ('comunicacao', 'Comunicação', 10),
  ('habitos', 'Hábitos', 11),
  ('fe-e-espiritualidade', 'Fé e espiritualidade', 12),
  ('saude-do-corpo', 'Saúde do corpo', 13),
  ('natureza', 'Natureza', 14),
  ('tecnologia', 'Tecnologia', 15),
  ('arte', 'Arte', 16),
  ('linguas', 'Línguas', 17),
  ('curiosidades-do-dia-a-dia', 'Curiosidades do dia a dia', 18)
on conflict (slug) do update set name = excluded.name, sort = excluded.sort;

insert into public.sources (kind, title, author, url, public_domain) values
  ('livro', 'Apologia de Sócrates', 'Platão', 'https://www.gutenberg.org/ebooks/1656', true),
  ('livro', 'A República', 'Platão', 'https://www.gutenberg.org/ebooks/1497', true),
  ('livro', 'Ética a Nicômaco', 'Aristóteles', 'https://www.gutenberg.org/ebooks/8438', true),
  ('livro', 'Manual', 'Epicteto', 'https://classics.mit.edu/Epictetus/epicench.html', true),
  ('livro', 'Meditações', 'Marco Aurélio', 'https://www.gutenberg.org/ebooks/2680', true),
  ('livro', 'Sobre a brevidade da vida', 'Sêneca', 'https://www.thelatinlibrary.com/sen/sen.brevita.shtml', true),
  ('livro', 'Rápido e devagar', 'Daniel Kahneman', 'https://www.nobelprize.org/prizes/economic-sciences/2002/kahneman/facts/', false),
  ('artigo', 'On the failure to eliminate hypotheses in a conceptual task', 'Peter C. Wason', 'https://doi.org/10.1080/17470216008416717', false),
  ('artigo', 'Implementation intentions and goal achievement: a meta-analysis', 'Peter Gollwitzer e Paschal Sheeran', 'https://doi.org/10.1016/S0065-2601(06)38002-1', false),
  ('enciclopedia', 'Encyclopaedia Britannica', null, 'https://www.britannica.com/event/Black-Death', false),
  ('artigo', 'Today in History — November 18', 'Biblioteca do Congresso dos EUA', 'https://www.loc.gov/item/today-in-history/november-18/', true),
  ('artigo', 'Ignaz Semmelweis and the birth of infection control', 'BMJ Quality & Safety', 'https://qualitysafety.bmj.com/content/13/3/233', false),
  ('artigo', 'Eratosthenes measures the Earth', 'American Physical Society', 'https://www.aps.org/archives/publications/apsnews/200606/history.cfm', false),
  ('artigo', 'The Nobel Prize in Physiology or Medicine 1945', 'Nobel Prize', 'https://www.nobelprize.org/prizes/medicine/1945/fleming/biographical/', false),
  ('livro', 'College Physics 2e', 'OpenStax', 'https://openstax.org/books/college-physics-2e/pages/5-1-friction', false),
  ('guia', 'Alternative Fuels Data Center', 'Departamento de Energia dos EUA', 'https://afdc.energy.gov/vehicles/how-do-all-electric-cars-work', true),
  ('guia', 'Cidadania Financeira', 'Banco Central do Brasil', 'https://www.bcb.gov.br/cidadaniafinanceira', false),
  ('guia', 'Banco Central do Brasil', 'Banco Central do Brasil', 'https://www.bcb.gov.br/controleinflacao/oqueinflacao', false),
  ('livro', 'A riqueza das nações', 'Adam Smith', 'https://www.gutenberg.org/ebooks/3300', true),
  ('livro', 'Princípios de economia política e tributação', 'David Ricardo', 'https://www.econlib.org/library/Ricardo/ricP.html', true),
  ('livro', 'O que se vê e o que não se vê', 'Frédéric Bastiat', 'https://www.econlib.org/library/Bastiat/basEss.html', true),
  ('livro', 'Retórica', 'Aristóteles', 'https://classics.mit.edu/Aristotle/rhetoric.html', true),
  ('artigo', 'Barriers and Gateways to Communication', 'Carl Rogers e F. J. Roethlisberger', 'https://hbr.org/1991/11/barriers-and-gateways-to-communication', false),
  ('livro', 'The Pyramid Principle', 'Barbara Minto', 'https://www.barbaraminto.com/', false),
  ('livro', 'O poder do hábito', 'Charles Duhigg', 'https://charlesduhigg.com/the-power-of-habit/', false),
  ('artigo', 'How are habits formed: Modelling habit formation in the real world', 'Phillippa Lally et al.', 'https://doi.org/10.1002/ejsp.674', false),
  ('artigo', 'Habits in everyday life: thought, emotion, and action', 'Wendy Wood, Jeffrey Quinn e Deborah Kashy', 'https://doi.org/10.1037/0022-3514.83.6.1281', false),
  ('livro', 'Confissões', 'Agostinho de Hipona', 'https://www.gutenberg.org/ebooks/3296', true),
  ('livro', 'Pensamentos', 'Blaise Pascal', 'https://www.gutenberg.org/ebooks/18269', true),
  ('livro', 'Bíblia — Eclesiastes', null, 'https://www.gutenberg.org/ebooks/10', true),
  ('guia', 'National Institute of Neurological Disorders and Stroke', 'NIH', 'https://www.ninds.nih.gov/health-information/public-education/brain-basics/brain-basics-understanding-sleep', true),
  ('guia', 'Diretrizes sobre atividade física e comportamento sedentário', 'Organização Mundial da Saúde', 'https://www.who.int/publications/i/item/9789240015128', false),
  ('artigo', 'The Acute Effects of Interrupting Prolonged Sitting Time in Adults with Standing and Light-Intensity Walking on Biomarkers of Cardiometabolic Health', 'Aidan Buffey et al.', 'https://doi.org/10.1007/s40279-022-01649-4', false),
  ('guia', 'National Ocean Service', 'NOAA', 'https://oceanservice.noaa.gov/facts/ocean-oxygen.html', true),
  ('relatorio', 'Assessment Report on Pollinators, Pollination and Food Production', 'IPBES', 'https://www.ipbes.net/assessment-reports/pollinators', false),
  ('guia', 'Forest Service', 'Departamento de Agricultura dos EUA', 'https://www.fs.usda.gov/visit/fall-colors/science-of-fall-colors', true),
  ('artigo', 'A Protocol for Packet Network Intercommunication', 'Vint Cerf e Bob Kahn', 'https://doi.org/10.1109/TCOM.1974.1092259', false),
  ('artigo', 'Relativity in the Global Positioning System', 'Neil Ashby', 'https://doi.org/10.12942/lrr-2003-1', false),
  ('artigo', 'New Directions in Cryptography', 'Whitfield Diffie e Martin Hellman', 'https://doi.org/10.1109/TIT.1976.1055638', false),
  ('artigo', 'Heilbrunn Timeline of Art History', 'The Metropolitan Museum of Art', 'https://www.metmuseum.org/toah/hd/lipe/hd_lipe.htm', false),
  ('documento', 'Patente americana nº 2.252 — tubo para conservar tinta', 'John Goffe Rand', 'https://patents.google.com/patent/US2252A/en', true),
  ('carta', 'Cartas a Théo', 'Vincent van Gogh', 'https://vangoghletters.org/', true),
  ('dicionario', 'Dicionário Priberam da Língua Portuguesa', null, 'https://dicionario.priberam.org/', false),
  ('livro', 'Memória: uma contribuição à psicologia experimental', 'Hermann Ebbinghaus', 'https://psychclassics.yorku.ca/Ebbinghaus/index.htm', true),
  ('livro', 'Principles and Practice in Second Language Acquisition', 'Stephen Krashen', 'https://www.sdkrashen.com/content/books/principles_and_practice.pdf', false),
  ('guia', 'Water Science School', 'Serviço Geológico dos EUA', 'https://www.usgs.gov/special-topics/water-science-school/science/ice-snow-and-glaciers-and-water-cycle', true),
  ('guia', 'Everyday Mysteries', 'Biblioteca do Congresso dos EUA', 'https://www.loc.gov/everyday-mysteries/chemistry/item/why-does-chopping-an-onion-make-you-cry/', true),
  ('guia', 'Radiation-Emitting Products', 'FDA', 'https://www.fda.gov/radiation-emitting-products/resources-you-radiation-emitting-products/microwave-oven-radiation', true)
on conflict (title, author) do update set kind = excluded.kind, url = excluded.url, public_domain = excluded.public_domain;

insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'filo-vida-examinada', s.id, 'pergunta', 'Quando foi a última vez que você mudou de opinião sobre algo importante?', 'Sócrates foi condenado à morte por fazer perguntas incômodas em praça pública. No julgamento, em vez de prometer silêncio, disse que uma vida sem exame não vale a pena ser vivida.', 'Escolha uma crença que você repete com frequência e escreva o melhor argumento contra ela, como se fosse defendê-lo diante de alguém inteligente.', 'Em 399 a.C., Atenas acusou Sócrates de corromper a juventude e desrespeitar os deuses. A Apologia, escrita por Platão, reconstrói sua defesa. O júri sugere uma saída: viver em paz, desde que pare de interrogar as pessoas. Sócrates recusa.

O motivo é o centro da filosofia dele. Sócrates não se achava sábio; achava apenas que sabia que não sabia. Ele ia até políticos, poetas e artesãos que tinham fama de saber, fazia perguntas simples e mostrava que as certezas deles não resistiam a três ou quatro passos de raciocínio.

“Examinar a vida” não é um exercício abstrato. É perguntar por que você valoriza o que valoriza, de onde vieram suas opiniões e se elas aguentam uma objeção honesta. Quem nunca faz isso vive no piloto automático de ideias alheias.', 'Alguém diz “trabalho duro sempre compensa”. Exame socrático: compensa sempre? Para quem? Há trabalho duro na direção errada? A pessoa não precisa abandonar a crença, mas sai com uma versão mais precisa e mais verdadeira dela.', 'Qual opinião sua você nunca colocou à prova, só porque todo mundo ao seu redor pensa igual?', 'A vida sem exame não vale a pena ser vivida pelo homem.', 'Apologia de Sócrates, 38a', 'filosofia-classica', 1, 'rascunho'
from public.sources s where s.title = 'Apologia de Sócrates' and s.author is not distinct from 'Platão'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'filo-caverna', s.id, 'ideia', 'Você pode passar a vida inteira confundindo sombras com a realidade', 'Na alegoria da caverna, prisioneiros acorrentados só veem sombras projetadas na parede e acham que aquilo é o mundo. Quando um deles sai e vê a luz, a primeira reação não é alegria: é dor e vontade de voltar.', 'Quando uma informação nova incomodar muito, trate o desconforto como sinal para investigar — não como prova de que ela está errada.', 'No livro VII da República, Platão imagina pessoas presas desde a infância numa caverna, de costas para a entrada. Atrás delas há uma fogueira e objetos passando; elas só enxergam as sombras desses objetos. Para elas, sombra é realidade.

Um prisioneiro é libertado. A luz fere seus olhos, as coisas reais parecem menos nítidas que as sombras familiares, e ele quer voltar. Só com o tempo se acostuma e entende o que via antes. Quando retorna para contar aos outros, eles riem dele — e, diz Platão, matariam quem tentasse libertá-los.

A alegoria tem três lições práticas. Primeiro, o que é familiar parece verdadeiro só por ser familiar. Segundo, aprender algo profundo costuma doer antes de clarear. Terceiro, quem volta com uma ideia nova enfrenta resistência — não porque a ideia é ruim, mas porque ela exige que os outros também mudem.', 'Quem só se informa por um tipo de fonte passa a ver o mundo pela sombra dessa fonte. Ler alguém sério do “outro lado” no começo irrita — esse é o sol batendo nos olhos.', null, 'Imagina homens numa morada subterrânea, em forma de caverna, com uma entrada aberta para a luz.', 'República, livro VII, 514a–517a', 'filosofia-classica', 2, 'rascunho'
from public.sources s where s.title = 'A República' and s.author is not distinct from 'Platão'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'filo-virtude-habito', s.id, 'ideia', 'Ninguém nasce corajoso: você se torna corajoso praticando atos de coragem', 'Para Aristóteles, caráter não é talento nem destino. É hábito. Assim como alguém vira tocador de lira tocando lira, vira justo praticando atos justos e corajoso enfrentando o que dá medo.', 'Escolha uma virtude que você admira e defina um ato pequeno, repetível, que a exercite esta semana — como dizer uma verdade difícil por dia.', 'Na Ética a Nicômaco, Aristóteles separa dois tipos de excelência. As intelectuais se aprendem com ensino. As de caráter — coragem, generosidade, moderação — se formam pelo costume. A própria palavra grega para ética, ēthos, é parente de “hábito”.

Isso inverte a ordem que costumamos imaginar. Não esperamos sentir coragem para então agir com coragem; agimos com coragem, repetidamente, e o sentimento vem depois. Cada escolha deixa uma marca que facilita a próxima escolha parecida — para o bem ou para o mal.

Aristóteles acrescenta a ideia do meio-termo: a virtude fica entre dois excessos. Coragem está entre a covardia e a temeridade; generosidade entre a mesquinhez e o desperdício. O ponto certo depende da situação, e só a prática ensina a encontrá-lo.', 'Uma pessoa tímida não precisa “virar extrovertida”. Basta fazer uma pergunta em cada reunião. Depois de algumas semanas, o que era esforço vira jeito de ser.', 'Que tipo de pessoa seus hábitos dos últimos 30 dias estão formando?', 'Tornamo-nos justos praticando atos justos, moderados agindo com moderação e corajosos agindo com coragem.', 'Ética a Nicômaco, livro II, 1103a–b', 'filosofia-classica', 3, 'rascunho'
from public.sources s where s.title = 'Ética a Nicômaco' and s.author is not distinct from 'Aristóteles'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'esto-dicotomia-controle', s.id, 'ideia', 'Separe o que depende de você do que não depende — e gaste energia só no primeiro', 'Epicteto, que nasceu escravizado, abre seu Manual com uma divisão: suas opiniões, escolhas e esforços dependem de você; o corpo, a reputação e os resultados, não. A angústia nasce de tratar o segundo grupo como se fosse o primeiro.', 'Diante de uma preocupação, faça duas colunas: “minha parte” e “não é minha parte”. Aja em tudo da primeira coluna e solte a segunda.', 'Epicteto viveu no século I e ensinou filosofia depois de libertado. Para ele, sofremos menos pelos fatos e mais pela forma como os julgamos. Se coloco minha paz num resultado que não controlo — ser promovido, ser amado, chover no fim de semana —, entrego minha tranquilidade a forças externas.

Isso não é passividade. É foco. Numa entrevista de emprego, o que depende de você é se preparar, chegar no horário e responder com honestidade. A decisão do recrutador não depende. O estoico se dedica totalmente à primeira parte e aceita a segunda com serenidade.

Filósofos posteriores refinaram a ideia: em muitas coisas temos influência parcial. Nesses casos, o estoico transforma o objetivo. Em vez de “vencer a partida”, a meta passa a ser “jogar o melhor que eu puder” — algo inteiramente sob seu controle.', 'Um vendedor não controla se o cliente compra. Controla quantas visitas faz, como ouve e como apresenta. Medir-se pelo segundo grupo reduz a ansiedade e, curiosamente, melhora as vendas.', null, 'Das coisas existentes, algumas dependem de nós, outras não dependem de nós.', 'Manual (Enchiridion), §1', 'estoicos-praticos', 1, 'rascunho'
from public.sources s where s.title = 'Manual' and s.author is not distinct from 'Epicteto'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'esto-manha-marco-aurelio', s.id, 'ideia', 'Comece o dia esperando encontrar gente difícil — e decida antes como vai reagir', 'O imperador mais poderoso do mundo começava o dia lembrando a si mesmo que encontraria pessoas ingratas, arrogantes e desonestas. Não era pessimismo: era ensaio. Quem antecipa o atrito não é pego de surpresa por ele.', 'Amanhã cedo, gaste um minuto imaginando o momento mais provável de irritação do dia e escolha a resposta que você quer dar.', 'As Meditações eram o diário pessoal de Marco Aurélio, imperador romano entre 161 e 180. Ele nunca pretendeu publicá-las. Por isso o texto é tão prático: são lembretes que ele escrevia para si mesmo, muitas vezes em campanha militar.

No início do livro II, ele se prepara para o dia: vai encontrar o intrometido, o ingrato, o violento, o invejoso. E continua: essas pessoas agem assim porque não distinguem o bem do mal. Eu, que entendo, não posso ser prejudicado por elas, nem ficar com raiva de quem é da mesma natureza que eu. Fomos feitos para cooperar, como as mãos e os pés.

Os estoicos chamavam esse exercício de premeditação dos males. A psicologia moderna tem algo parecido: ensaiar mentalmente uma situação difícil reduz a reação automática quando ela acontece. O imprevisto irrita muito mais do que o previsto.', 'Antes de uma reunião com um cliente conhecido por interromper, você decide: vou anotar as interrupções e voltar ao ponto com calma. Quando acontece, já não é ofensa — é o roteiro.', null, 'Ao amanhecer, diz a ti mesmo: hoje vou encontrar o intrometido, o ingrato, o insolente, o falso, o invejoso, o egoísta.', 'Meditações, livro II, 1', 'estoicos-praticos', 2, 'rascunho'
from public.sources s where s.title = 'Meditações' and s.author is not distinct from 'Marco Aurélio'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'esto-brevidade-vida', s.id, 'ideia', 'A vida não é curta: nós é que a desperdiçamos', 'Sêneca observou que ninguém deixa estranhos levarem seu dinheiro, mas todos deixam que levem seu tempo. Tratamos o tempo como se fosse infinito justamente porque ele é invisível.', 'Por três dias, anote a cada duas horas o que você fez. No fim, marque o que você escolheu e o que apenas aconteceu.', 'Em Sobre a brevidade da vida, escrito por volta do ano 49, Sêneca responde a uma queixa comum: a de que a natureza nos deu pouco tempo. Para ele, a queixa está errada. A vida é longa o bastante para grandes realizações, se for bem usada. O problema é que a espalhamos em agitação, obrigações alheias e espera.

Ele nota uma contradição curiosa: as pessoas defendem a propriedade com unhas e dentes, mas cedem horas a quem pedir. E só percebem o valor do tempo quando ele está acabando — o doente terminal pagaria qualquer preço por mais um ano.

O remédio de Sêneca não é produtividade frenética. É presença: viver o dia em vez de adiá-lo para um futuro em que “finalmente” teremos tempo. Ele critica quem diz “aos cinquenta anos me retiro para descansar”, como se tivesse garantia de chegar lá.', 'Uma hora por dia no celular sem intenção são mais de 15 dias inteiros por ano — tempo suficiente para ler uns 20 livros.', 'O que você está adiando para “quando tiver tempo” que poderia começar em versão pequena esta semana?', 'Não recebemos uma vida curta, nós a tornamos curta; não somos carentes dela, somos esbanjadores.', 'Sobre a brevidade da vida, 1.3', 'estoicos-praticos', 3, 'rascunho'
from public.sources s where s.title = 'Sobre a brevidade da vida' and s.author is not distinct from 'Sêneca'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'psi-taco-bola', s.id, 'curiosidade', 'Um taco e uma bola custam R$ 1,10. O taco custa R$ 1 a mais. Quanto custa a bola?', 'Se você pensou “10 centavos”, está em boa companhia — e errado. A bola custa 5 centavos. A pergunta mostra como seu cérebro tem dois modos: um rápido, que chuta, e um lento, que confere.', 'Em decisões com número, dinheiro ou prazo, conte até cinco e refaça a conta antes de responder. O primeiro número que vem à cabeça é um palpite, não um resultado.', 'O psicólogo Shane Frederick criou esse problema em 2005 para medir algo simples: a disposição de desconfiar da própria intuição. Mais da metade dos estudantes de universidades de elite responderam 10 centavos. A conta certa: se a bola custa 0,05, o taco custa 1,05, e os dois somam 1,10.

Daniel Kahneman, Nobel de Economia, popularizou a explicação em Rápido e devagar. O Sistema 1 é automático, rápido e econômico: reconhece rostos, completa frases, dirige numa estrada vazia. O Sistema 2 é deliberado e trabalhoso: faz contas, compara opções, segue regras.

O Sistema 1 acerta a maior parte do tempo, e por isso confiamos nele. O problema é que ele responde com a mesma confiança quando está errado. O Sistema 2, por ser preguiçoso, aceita a resposta sem checar. Erros de julgamento quase nunca parecem erros por dentro.', 'Uma oferta “leve 3, pague 2” parece sempre vantajosa. O Sistema 2 pergunta: eu precisava de três? Qual o preço por unidade no mercado ao lado?', null, null, 'Parte I, cap. 3 — “O controlador preguiçoso”', 'mente-em-acao', 1, 'rascunho'
from public.sources s where s.title = 'Rápido e devagar' and s.author is not distinct from 'Daniel Kahneman'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'psi-2-4-6', s.id, 'curiosidade', 'Seu cérebro prefere confirmar o que acha do que descobrir se está errado', 'Num experimento clássico, pessoas recebiam a sequência 2, 4, 6 e precisavam descobrir a regra por trás dela. Quase todas testaram só exemplos que confirmavam seu palpite — e anunciaram regras erradas com total confiança.', 'Quando quiser testar uma ideia, pergunte: “o que eu veria se eu estivesse errado?” — e procure exatamente isso.', 'Em 1960, o psicólogo Peter Wason pediu que participantes descobrissem uma regra secreta. Eles podiam propor sequências de três números, e o pesquisador dizia se cada uma seguia ou não a regra. A pista inicial era 2, 4, 6.

A maioria pensou “números pares crescendo de dois em dois” e testou 8, 10, 12; 20, 22, 24; 100, 102, 104. Tudo “sim”. Confiantes, anunciavam a regra. Estava errada. A regra real era apenas “quaisquer três números em ordem crescente”. Para descobrir, bastava testar algo como 1, 2, 3 ou 5, 17, 300 — algo que o palpite previa como “não”.

Esse padrão ganhou o nome de viés de confirmação. Ele não é falta de inteligência; é o jeito padrão de a mente economizar esforço. O antídoto é o hábito de procurar o caso que derrubaria sua hipótese — exatamente o que o método científico tenta institucionalizar.', 'Quem acha que um colega é preguiçoso nota cada atraso e esquece as entregas no prazo. Testar de verdade seria contar as duas coisas por um mês.', null, null, 'Wason, P. C. (1960). Quarterly Journal of Experimental Psychology, 12(3)', 'mente-em-acao', 2, 'rascunho'
from public.sources s where s.title = 'On the failure to eliminate hypotheses in a conceptual task' and s.author is not distinct from 'Peter C. Wason'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'psi-se-entao', s.id, 'ideia', '“Vou me exercitar mais” falha. “Se for terça às 7h, então caminho 20 minutos” funciona', 'Intenções vagas competem com tudo o que acontece no dia. Planos no formato “se… então…” amarram a ação a um gatilho concreto. Dezenas de estudos mostram que esse detalhe aumenta bastante a chance de cumprir o que se prometeu.', 'Reescreva um objetivo seu neste formato: “Se [situação concreta: hora, lugar, momento], então eu [ação pequena e específica].”', 'O psicólogo Peter Gollwitzer chamou isso de intenções de implementação. A ideia é transferir a decisão do momento da ação para o momento do planejamento. Quando a situação descrita aparece, a resposta já está pronta e dispara quase automaticamente — o ambiente passa a lembrar você.

Em 2006, Gollwitzer e Paschal Sheeran reuniram 94 estudos com mais de 8 mil participantes. Planos do tipo se-então tiveram efeito de médio a grande sobre o cumprimento de metas, em áreas como saúde, estudo e consumo. Em um estudo, pessoas que escreveram quando e onde fariam um exame preventivo compareceram muito mais do que as que só tinham a intenção.

O formato também serve para obstáculos: “Se eu sentir vontade de abrir o celular no trabalho, então deixo ele na gaveta e respiro três vezes.” Você não depende de força de vontade no calor do momento.', 'Em vez de “vou ler mais”, escreva: “Se eu deitar na cama, então leio duas páginas antes de pegar o celular.”', null, null, 'Gollwitzer & Sheeran (2006). Advances in Experimental Social Psychology, 38', 'mente-em-acao', 3, 'rascunho'
from public.sources s where s.title = 'Implementation intentions and goal achievement: a meta-analysis' and s.author is not distinct from 'Peter Gollwitzer e Paschal Sheeran'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'hist-gutenberg', s.id, 'curiosidade', 'Em 50 anos, a prensa de Gutenberg imprimiu mais livros do que os copistas tinham produzido em séculos', 'Antes de 1450, um livro era copiado à mão, letra por letra, e podia levar meses. Com tipos móveis de metal, uma oficina produzia centenas de cópias idênticas. Estimativas falam em cerca de 20 milhões de exemplares impressos na Europa até 1500.', 'Quando ouvir que uma tecnologia “vai mudar tudo”, pergunte: o que ela torna barato que antes era caro? É aí que costumam estar as consequências reais.', 'A invenção de Johannes Gutenberg, em Mainz, combinou ideias que já existiam: a prensa de uvas, tintas à base de óleo e, sobretudo, tipos móveis fundidos em metal, que podiam ser rearranjados para qualquer página. A Bíblia de Gutenberg ficou pronta por volta de 1455.

O efeito mais profundo não foi técnico, foi social. Livros ficaram dezenas de vezes mais baratos. Textos idênticos permitiram que leitores em cidades diferentes discutissem a mesma página. Cientistas passaram a acumular conhecimento corrigindo edições anteriores, em vez de perder informação a cada cópia manual.

Em 1517, as teses de Martinho Lutero se espalharam pela Alemanha em semanas graças às gráficas. A Reforma Protestante, a Revolução Científica e a alfabetização em massa têm a prensa como peça central. Uma tecnologia que barateia a circulação de ideias muda quem pode participar da conversa.', 'A internet repetiu o padrão: barateou publicar. Assim como no século XVI, isso trouxe tanto difusão de conhecimento quanto onda de panfletos falsos.', null, null, 'Verbete “Johannes Gutenberg”', 'viradas-historicas', 1, 'rascunho'
from public.sources s where s.title = 'Encyclopaedia Britannica' and s.author is not distinct from null
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'hist-peste-salarios', s.id, 'curiosidade', 'A peste negra matou um terço da Europa — e fez os salários dos sobreviventes dispararem', 'Entre 1347 e 1351, a peste matou algo entre 30% e 50% dos europeus. Com menos braços para trabalhar a terra, camponeses passaram a exigir pagamentos maiores. Reis tentaram congelar salários por lei, e falharam.', 'Ao analisar qualquer preço — inclusive o do seu trabalho —, pergunte: o que está escasso aqui, e o que está sobrando?', 'A peste bubônica chegou à Europa pelos portos do Mediterrâneo em 1347. Em quatro anos, devastou cidades e vilas. A tragédia teve uma consequência econômica inesperada: a terra continuava lá, mas faltava gente para cultivá-la.

Na Inglaterra, os senhores de terra disputavam os trabalhadores restantes, e os salários subiram rapidamente. A Coroa reagiu com a Ordenação dos Trabalhadores, de 1349, e o Estatuto dos Trabalhadores, de 1351, que fixavam salários nos níveis anteriores à peste e proibiam camponeses de mudar de patrão. A lei foi amplamente desrespeitada: a escassez falava mais alto.

Historiadores ligam esse período ao enfraquecimento da servidão na Europa Ocidental e à Revolta Camponesa de 1381. A lição econômica é dura e simples: quando algo fica escasso, seu valor sobe — e leis que tentam ignorar essa força costumam criar mercados paralelos, não solução.', 'Na pandemia de 2020, profissões consideradas essenciais e de oferta limitada, como enfermagem intensiva, viram salários e bônus subirem em vários países.', null, null, 'Verbete “Black Death” e “Statute of Labourers”', 'viradas-historicas', 2, 'rascunho'
from public.sources s where s.title = 'Encyclopaedia Britannica' and s.author is not distinct from null
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'hist-fusos-ferrovias', s.id, 'curiosidade', 'Até 1883, cada cidade tinha sua própria hora — foram os trens que inventaram os fusos', 'Por séculos, meio-dia era quando o sol estava mais alto no seu céu. Cidades a poucos quilômetros tinham relógios diferentes. As ferrovias, com horários a cumprir, tornaram isso um caos — e forçaram o mundo a padronizar o tempo.', 'Repare em quantas “regras naturais” do seu dia são, na verdade, combinados recentes. Isso abre espaço para questionar quais ainda fazem sentido para você.', 'A hora solar local muda cerca de quatro minutos a cada grau de longitude. Quando viajar era lento, ninguém notava. Com os trens, uma mesma linha atravessava dezenas de “horas locais”, e as companhias americanas chegaram a usar mais de 50 horários de referência diferentes. Acidentes e baldeações perdidas eram comuns.

Em 18 de novembro de 1883, as ferrovias dos Estados Unidos e do Canadá adotaram por conta própria quatro fusos horários padronizados. O dia ficou conhecido como “o dia dos dois meios-dias”, porque muitos relógios tiveram de ser atrasados ao meio-dia. No ano seguinte, a Conferência Internacional do Meridiano, em Washington, escolheu Greenwich como longitude zero.

O Brasil adotou fusos horários oficiais em 1913. O que parece uma lei da natureza — todos olharem o mesmo relógio — é uma convenção nascida de uma necessidade logística.', 'O horário de verão, a semana de cinco dias e o expediente das 9 às 18 também são convenções históricas recentes, criadas para resolver problemas específicos.', null, null, 'Standard Time, 18 de novembro de 1883', 'viradas-historicas', 3, 'rascunho'
from public.sources s where s.title = 'Today in History — November 18' and s.author is not distinct from 'Biblioteca do Congresso dos EUA'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'cien-semmelweis', s.id, 'curiosidade', 'O médico que descobriu que lavar as mãos salvava vidas foi ridicularizado por isso', 'Em 1847, Ignaz Semmelweis notou que mães morriam muito mais na ala atendida por médicos do que na de parteiras. Os médicos vinham direto das autópsias. Ao exigir lavagem das mãos com cloro, a mortalidade caiu de cerca de 18% para perto de 1%.', 'Quando os dados contrariarem o que um grupo importante acredita, espere resistência — e apresente a evidência de forma que as pessoas possam aceitá-la sem perder a face.', 'No Hospital Geral de Viena havia duas clínicas de parto. Na primeira, atendida por médicos e estudantes, a febre puerperal matava muito mais do que na segunda, atendida por parteiras. Semmelweis eliminou hipóteses uma a uma: posição do parto, ventilação, religião. A pista veio quando um colega morreu de sintomas parecidos depois de se cortar numa autópsia.

Ele concluiu que “partículas cadavéricas” nas mãos dos médicos causavam a doença. Instituiu lavagem com solução de cal clorada, e a mortalidade despencou. Mesmo assim, muitos colegas rejeitaram a ideia: não havia teoria dos germes ainda, e era ofensivo sugerir que médicos matavam pacientes.

Semmelweis também atrapalhou a própria causa: publicou tarde, escreveu cartas agressivas e chamou opositores de assassinos. Morreu em 1865, num asilo. Pouco depois, Pasteur e Lister deram a base teórica que provou que ele estava certo.', 'Ter razão não basta. Muitas boas ideias em empresas morrem não por falta de dados, mas porque quem as defende humilha quem precisa adotá-las.', null, null, 'Etiologia, conceito e profilaxia da febre puerperal (1861)', 'ciencia-por-dentro', 1, 'rascunho'
from public.sources s where s.title = 'Ignaz Semmelweis and the birth of infection control' and s.author is not distinct from 'BMJ Quality & Safety'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'cien-eratostenes', s.id, 'curiosidade', 'Há 2.200 anos, um bibliotecário mediu a Terra com uma vara e uma sombra', 'Eratóstenes sabia que, num certo dia do ano, o sol iluminava o fundo de um poço em Siena, no Egito. No mesmo dia, em Alexandria, uma vara projetava sombra. Com o ângulo dessa sombra e a distância entre as cidades, calculou a circunferência da Terra com erro pequeno.', 'Diante de um problema que parece grande demais, procure duas medidas simples que você já tem e que, combinadas, revelem o que falta.', 'Eratóstenes dirigia a Biblioteca de Alexandria por volta de 240 a.C. Ele sabia que, no solstício de verão, o sol ficava exatamente a pino em Siena — atual Assuã. Em Alexandria, mais ao norte, no mesmo horário, uma vara vertical fazia uma sombra com ângulo de cerca de 7,2 graus.

O raciocínio é de geometria escolar. Se os raios do sol chegam paralelos, a diferença de ângulo entre as cidades é a fração da circunferência que separa as duas. E 7,2 graus é um cinquenta avos de 360. Logo, a volta inteira da Terra seria 50 vezes a distância entre Siena e Alexandria, que ele estimou em 5.000 estádios: 250.000 estádios no total.

Não se sabe exatamente o tamanho do estádio que ele usou, mas as conversões mais aceitas dão algo próximo dos 40 mil quilômetros reais. Sem satélites nem viagens ao redor do mundo — só observação cuidadosa e uma boa hipótese.', 'Você estima o consumo do seu carro sem medidor: enche o tanque, anota o hodômetro, roda uma semana e enche de novo. Duas medidas simples, uma resposta precisa.', null, null, 'APS News, junho de 2006', 'ciencia-por-dentro', 2, 'rascunho'
from public.sources s where s.title = 'Eratosthenes measures the Earth' and s.author is not distinct from 'American Physical Society'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'cien-penicilina', s.id, 'ideia', 'A penicilina nasceu de uma placa esquecida — e de alguém atento o bastante para notá-la', 'Em 1928, Alexander Fleming voltou de férias e encontrou uma placa de bactérias contaminada por mofo. Em volta do fungo, as bactérias tinham morrido. Muitos teriam jogado a placa fora. Fleming parou para olhar.', 'Quando algo der “errado” de um jeito estranho, anote antes de corrigir. Anomalias são onde as descobertas costumam se esconder.', 'Fleming estudava estafilococos no Hospital St. Mary''s, em Londres. Uma das placas tinha sido contaminada por um fungo do gênero Penicillium, e ao redor dele havia um halo onde as bactérias não cresciam. Ele isolou a substância, chamou-a de penicilina e publicou o achado em 1929.

Por uma década, porém, pouca coisa aconteceu: a penicilina era difícil de purificar e produzir. Só no fim dos anos 1930 Howard Florey e Ernst Chain, em Oxford, conseguiram transformá-la em remédio. A produção em escala veio durante a Segunda Guerra. Os três dividiram o Nobel de Medicina em 1945.

A história mostra duas coisas. Primeiro, o acaso só ajuda quem está preparado para reconhecê-lo — como disse Louis Pasteur, “no campo da observação, o acaso só favorece a mente preparada”. Segundo, uma descoberta raramente basta: sem quem a transforme em algo útil, ela fica numa revista científica.', 'O post-it surgiu de uma cola “fracassada”, fraca demais, que um colega do inventor depois percebeu ser perfeita para marcar páginas sem rasgar.', null, null, 'Biografia de Alexander Fleming', 'ciencia-por-dentro', 3, 'rascunho'
from public.sources s where s.title = 'The Nobel Prize in Physiology or Medicine 1945' and s.author is not distinct from 'Nobel Prize'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'mec-alavanca', s.id, 'curiosidade', 'Uma alavanca não cria força: ela troca força por distância', '“Dê-me um ponto de apoio e moverei a Terra”, teria dito Arquimedes. A física por trás: quanto mais longe do apoio você empurra, menos força precisa — mas maior o caminho que sua mão percorre.', 'Ao soltar um parafuso emperrado, segure a chave pela ponta do cabo, não perto da cabeça. Se ainda não sair, uma extensão no cabo multiplica sua força.', 'O efeito de uma força que gira algo se chama torque, e é a força multiplicada pela distância até o ponto de giro. Se você empurra com a mesma força o dobro mais longe do apoio, produz o dobro do torque.

O preço é a distância. Para levantar uma pedra 10 centímetros com uma alavanca que dá vantagem de 5 vezes, sua mão desce 50 centímetros. A energia — força vezes deslocamento — é a mesma dos dois lados, descontado o atrito. Ninguém ganha trabalho de graça; você só escolhe como pagá-lo.

Alavancas estão por toda parte: tesoura, alicate, carrinho de mão, abridor de garrafa, maçaneta, remo, e até o seu antebraço, em que o cotovelo é o apoio e o bíceps puxa perto dele — o corpo troca força por velocidade na mão.', 'Uma maçaneta comprida abre a fechadura com pouco esforço. Uma maçaneta redonda pequena exige mais força — por isso maçanetas de alavanca são recomendadas para idosos.', null, null, 'Capítulo 9 — Estática e torque', 'mecanica-cotidiano', 1, 'rascunho'
from public.sources s where s.title = 'College Physics 2e' and s.author is not distinct from 'OpenStax'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'mec-engrenagens', s.id, 'curiosidade', 'Na bicicleta, a marcha leve não te deixa mais forte: troca velocidade por força', 'Engrenagens são alavancas que giram sem parar. Uma engrenagem pequena movendo uma grande multiplica a força e reduz a velocidade. Uma grande movendo uma pequena faz o oposto. É a mesma troca, aplicada à rotação.', 'Na próxima subida de bicicleta, troque para a coroa menor na frente e a catraca maior atrás antes de começar a subir, não no meio dela.', 'Se uma engrenagem com 10 dentes move outra com 30, a maior dá uma volta a cada três voltas da menor. Ela gira três vezes mais devagar, mas com três vezes mais torque. O produto de velocidade de giro e torque — a potência — se mantém, tirando perdas por atrito.

Na bicicleta, suas pernas têm uma faixa de cadência confortável. Na subida, você precisa de mais torque na roda; a marcha leve entrega isso fazendo você pedalar mais voltas para avançar o mesmo trecho. Na descida, a marcha pesada permite aproveitar a velocidade sem girar as pernas em falso.

O mesmo princípio está em batedeiras, relógios mecânicos, guinchos e câmbios de carro. Sempre que você vê engrenagens de tamanhos diferentes, há uma troca entre rapidez e força acontecendo.', 'Um guincho manual gira uma manivela dezenas de vezes para enrolar poucos metros de cabo — e com isso uma pessoa puxa um carro.', null, null, 'Capítulo 10 — Rotação e momento angular', 'mecanica-cotidiano', 2, 'rascunho'
from public.sources s where s.title = 'College Physics 2e' and s.author is not distinct from 'OpenStax'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'mec-roda-atrito', s.id, 'curiosidade', 'A grande sacada da roda não é girar: é trocar arrastar por rolar', 'Arrastar uma caixa pesada exige vencer o atrito de deslizamento entre as superfícies. Rolar quase elimina esse atrito, porque o ponto da roda que toca o chão não escorrega. Por isso um carrinho carrega o que você mal consegue empurrar.', 'Para mover um móvel pesado, coloque panos ou bases deslizantes embaixo dos pés, ou use cabos de vassoura como rolos — a mesma ideia usada para mover blocos gigantes antes da roda.', 'Quando você arrasta algo, as microirregularidades das duas superfícies se engancham e se raspam continuamente. Isso é o atrito de deslizamento, e ele é proporcional ao peso do objeto. Em muitos materiais, a força necessária fica entre um terço e metade do peso.

Na roda, o ponto de contato com o chão está parado em relação a ele a cada instante — ele é “colocado” e “retirado”, não arrastado. Sobra a resistência ao rolamento, causada principalmente pela deformação do pneu e do piso, que costuma ser dezenas de vezes menor. O atrito restante fica no eixo, e é aí que entram graxa e rolamentos de esferas: pequenas rodas dentro da roda.

Calibrar os pneus importa por isso: pneu murcho deforma mais, aumenta a resistência ao rolamento e faz o carro gastar mais combustível.', 'Uma mala com rodinhas de 23 kg é puxada com um dedo; a mesma mala sem rodas, arrastada, exige as duas mãos e esforço real.', null, null, 'Capítulo 5 — Atrito', 'mecanica-cotidiano', 3, 'rascunho'
from public.sources s where s.title = 'College Physics 2e' and s.author is not distinct from 'OpenStax'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'car-quatro-tempos', s.id, 'curiosidade', 'Admissão, compressão, explosão, escape: o motor do seu carro repete isso milhares de vezes por minuto', 'Em cada cilindro, um pistão desce puxando ar e combustível, sobe comprimindo a mistura, é empurrado para baixo pela explosão causada pela vela e sobe de novo expulsando os gases. Só um desses quatro movimentos gera força.', 'Ao ouvir “motor 1.0” ou “2.0”, lembre: é o volume total que os pistões varrem nos cilindros, em litros. Mais volume queima mais mistura por ciclo — mais força e, em geral, mais consumo.', 'O ciclo de quatro tempos foi transformado em motor comercial por Nikolaus Otto em 1876, e o princípio quase não mudou. No primeiro tempo, a válvula de admissão abre e o pistão desce, enchendo o cilindro. No segundo, as válvulas fecham e o pistão sobe, comprimindo a mistura. No terceiro, a vela solta uma faísca, a mistura queima e a pressão empurra o pistão para baixo — é o tempo de força. No quarto, a válvula de escape abre e o pistão sobe empurrando os gases para fora.

O movimento de sobe-e-desce vira rotação no virabrequim, o mesmo princípio de uma bicicleta em que as pernas empurram os pedais. Com vários cilindros defasados, sempre há algum no tempo de força, o que deixa o giro mais suave.

Um detalhe que surpreende: a maior parte da energia do combustível vira calor, não movimento. Por isso o carro precisa de radiador — e por isso motores elétricos, que desperdiçam muito menos, são tão mais eficientes.', 'A 3.000 rotações por minuto, cada pistão completa 1.500 ciclos de quatro tempos por minuto — 25 explosões por segundo em cada cilindro.', null, null, 'How Do Gasoline Cars Work?', 'por-dentro-do-carro', 1, 'rascunho'
from public.sources s where s.title = 'Alternative Fuels Data Center' and s.author is not distinct from 'Departamento de Energia dos EUA'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'car-cambio', s.id, 'curiosidade', 'O câmbio existe porque o motor só trabalha bem numa faixa estreita de rotação', 'Um motor a combustão não funciona parado e perde força se girar devagar ou rápido demais. As rodas, porém, precisam ir de zero a mais de 100 km/h. O câmbio é o tradutor entre as duas velocidades.', 'Num carro manual, troque de marcha pelo som e pelo conta-giros, não só pela velocidade: motor “gritando” pede marcha acima; motor “engasgando” em subida pede marcha abaixo.', 'O motor de um carro comum gira entre cerca de 800 rotações por minuto, em marcha lenta, e 6 mil ou 7 mil no limite. Ele entrega mais força numa faixa intermediária. Já as rodas precisam girar desde bem devagar, na arrancada, até rápido, na estrada.

A primeira marcha funciona como a marcha leve da bicicleta: o motor gira muitas vezes para cada volta da roda, multiplicando o torque para tirar o carro da inércia. As marchas altas fazem o oposto: menos giros do motor por volta da roda, o que permite velocidade alta com motor calmo e econômico.

Carros elétricos geralmente têm uma única relação de marcha. O motor elétrico entrega força máxima já do zero e gira bem até rotações muito altas — não precisa do tradutor. É por isso que arrancam tão rápido e não dão trancos.', 'Subir uma ladeira íngreme em terceira faz o motor tremer: ele está abaixo da faixa em que tem força. Em primeira, o mesmo motor sobe sem esforço.', null, null, 'Transmissão e motor elétrico de tração', 'por-dentro-do-carro', 2, 'rascunho'
from public.sources s where s.title = 'Alternative Fuels Data Center' and s.author is not distinct from 'Departamento de Energia dos EUA'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'car-freio-regenerativo', s.id, 'curiosidade', 'No carro elétrico, frear recarrega a bateria', 'Num carro comum, frear transforma o movimento em calor nas pastilhas, e essa energia se perde. No elétrico e no híbrido, o motor passa a funcionar como gerador: a roda gira o motor, que produz eletricidade e devolve energia à bateria enquanto segura o carro.', 'Se dirigir um elétrico ou híbrido, antecipe as paradas e alivie o acelerador cedo. Freadas longas e suaves recuperam mais energia do que freadas bruscas.', 'Um motor elétrico e um gerador são, no fundo, a mesma máquina. Passar corrente pelas bobinas faz o eixo girar; girar o eixo à força faz surgir corrente nas bobinas. O freio regenerativo aproveita essa simetria.

Quando o motorista tira o pé do acelerador ou pisa levemente no freio, o sistema inverte o papel do motor. A inércia do carro gira o eixo, o motor gera eletricidade, e essa geração cria uma resistência que desacelera o veículo. Parte da energia que seria calor volta para a bateria.

Os freios de atrito continuam lá para paradas bruscas e para os últimos metros. Mas, no trânsito urbano, com para-e-anda constante, a regeneração faz grande diferença na autonomia — e as pastilhas de freio duram muito mais do que num carro a combustão.', 'Em descidas longas de serra, um elétrico chega lá embaixo com mais carga do que tinha no meio do caminho.', null, null, 'Regenerative braking', 'por-dentro-do-carro', 3, 'rascunho'
from public.sources s where s.title = 'Alternative Fuels Data Center' and s.author is not distinct from 'Departamento de Energia dos EUA'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'din-juros-compostos', s.id, 'ideia', 'Divida 72 pela taxa de juros e descubra em quantos anos seu dinheiro dobra', 'Juros compostos são juros sobre juros: o rendimento de hoje também rende amanhã. A “regra do 72” dá uma estimativa rápida: a 6% ao ano, o dinheiro dobra em cerca de 12 anos; a 12%, em cerca de 6.', 'Aplique a regra também às dívidas. Um cartão de crédito a 10% ao mês dobra o que você deve em pouco mais de 7 meses.', 'Se você aplica R$ 1.000 a 10% ao ano com juros simples, ganha R$ 100 por ano, sempre. Com juros compostos, no segundo ano você ganha 10% sobre R$ 1.100; no terceiro, sobre R$ 1.210, e assim por diante. Em 10 anos, chega a cerca de R$ 2.594. Em 30, a cerca de R$ 17.449 — mais de 17 vezes o valor inicial.

O crescimento é lento no começo e acelera no fim. Por isso o fator mais poderoso não é a taxa nem o valor aplicado: é o tempo. Quem começa a guardar dez anos antes, mesmo com menos dinheiro, frequentemente termina com mais.

A regra do 72 é uma aproximação que funciona bem para taxas entre 2% e 20%. E vale nos dois sentidos: a mesma força que faz um investimento crescer faz uma dívida no rotativo virar uma bola de neve.', 'R$ 200 por mês, a 8% ao ano, viram cerca de R$ 36 mil em 10 anos — mas passam de R$ 280 mil em 30 anos. A diferença está nos últimos anos.', null, null, 'Caderno de Educação Financeira — Gestão de Finanças Pessoais', 'dinheiro-que-trabalha', 1, 'rascunho'
from public.sources s where s.title = 'Cidadania Financeira' and s.author is not distinct from 'Banco Central do Brasil'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'din-inflacao', s.id, 'ideia', 'Dinheiro parado não fica parado: perde valor todo ano', 'Com inflação de 5% ao ano, R$ 100 guardados no colchão compram, depois de 10 anos, o que R$ 61 compram hoje. A nota continua igual; o que ela compra encolhe.', 'Ao comparar investimentos, olhe o rendimento real: a taxa oferecida menos a inflação esperada. Um investimento que rende abaixo da inflação faz você perder dinheiro, mesmo “rendendo”.', 'Inflação é o aumento geral dos preços ao longo do tempo. No Brasil, o índice oficial é o IPCA, medido pelo IBGE, e o Banco Central tenta mantê-lo perto de uma meta usando a taxa Selic.

A regra do 72 também funciona aqui, ao contrário: com inflação de 6% ao ano, os preços dobram em cerca de 12 anos. Quem guardou dinheiro sem rendimento nesse período passa a comprar metade do que comprava.

Por isso o rendimento que importa é o real. Uma aplicação que paga 10% ao ano com inflação de 4% entrega cerca de 6% de ganho real de poder de compra. Uma poupança que rende 6% com inflação de 7% faz você ficar mais pobre, embora o extrato mostre um número maior. A inflação também explica por que salários precisam de reajuste só para ficar no mesmo lugar.', 'Quem ganhava R$ 3.000 em 2015 e continuou ganhando o mesmo valor em 2025 teve, na prática, uma redução salarial grande, porque os preços subiram bastante nesse intervalo.', null, null, 'O que é inflação', 'dinheiro-que-trabalha', 2, 'rascunho'
from public.sources s where s.title = 'Banco Central do Brasil' and s.author is not distinct from 'Banco Central do Brasil'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'din-reserva-emergencia', s.id, 'ideia', 'A reserva de emergência não é investimento: é o que impede um imprevisto de virar dívida', 'Sem dinheiro guardado, um pneu furado, uma demissão ou uma consulta viram cartão de crédito ou cheque especial — as dívidas mais caras do país. A reserva compra tempo e calma para decidir.', 'Calcule seu custo mensal essencial (moradia, comida, contas, transporte). Sua primeira meta é um mês disso; depois, três; depois, seis. Guarde em algo seguro e de resgate imediato.', 'Educadores financeiros costumam recomendar uma reserva equivalente a três a seis meses de despesas essenciais. Quem tem renda instável, como autônomos, tende a precisar de mais. O valor não é calculado sobre o salário, e sim sobre o que você precisa para viver.

Onde guardar importa. A reserva precisa de três qualidades: segurança, liquidez — poder sacar no mesmo dia — e algum rendimento para não perder para a inflação. Ações, imóveis e aplicações com prazo de carência são ruins para isso, porque podem estar em baixa ou travadas justo quando você precisar.

O efeito psicológico é tão importante quanto o financeiro. Com reserva, você negocia salário com mais firmeza, troca de emprego com mais liberdade e não aceita uma dívida a juros altos por desespero.', 'Uma emergência de R$ 2.000 no rotativo do cartão, a juros acima de 10% ao mês, pode passar de R$ 4.000 em menos de um ano. Com reserva, custa R$ 2.000.', 'Se sua renda parasse hoje, por quantos meses você conseguiria pagar o essencial?', null, 'Caderno de Educação Financeira — Gestão de Finanças Pessoais', 'dinheiro-que-trabalha', 3, 'rascunho'
from public.sources s where s.title = 'Cidadania Financeira' and s.author is not distinct from 'Banco Central do Brasil'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'neg-alfinetes', s.id, 'ideia', 'Dez pessoas dividindo o trabalho fizeram 48 mil alfinetes por dia; sozinhas, talvez 20 cada', 'Adam Smith abriu A riqueza das nações descrevendo uma pequena fábrica de alfinetes. Um homem puxa o arame, outro endireita, outro corta, outro afia a ponta. Dividindo as etapas, a produção por pessoa se multiplica centenas de vezes.', 'Olhe para o seu trabalho como uma linha de etapas. Agrupe tarefas parecidas em blocos — todos os e-mails de uma vez, todas as ligações juntas — em vez de alternar o tempo todo.', 'Smith contou cerca de 18 operações distintas para fazer um alfinete. Na oficina que observou, dez trabalhadores produziam juntos uns 48 mil alfinetes por dia, ou 4.800 por pessoa. Um trabalhador isolado, fazendo tudo do zero, talvez não fizesse 20.

Ele apontou três motivos. A destreza aumenta quando alguém repete uma só operação. Perde-se menos tempo trocando de tarefa e de ferramenta. E quem foca numa etapa tende a inventar máquinas e atalhos para ela.

Smith também viu o lado sombrio: um trabalho repetitivo demais embrutece, e ele defendia educação pública para compensar. Hoje a ideia vale além da fábrica. Especializar-se dá produtividade; mas pessoas e empresas inteligentes cuidam para não ficar presas numa única tarefa que a próxima máquina pode fazer.', 'Uma cozinha de restaurante funciona como a fábrica de Smith: um cozinheiro na chapa, outro nas saladas, outro montando pratos. Um só cozinheiro fazendo tudo atenderia uma fração das mesas.', null, 'O maior aprimoramento das forças produtivas do trabalho parece ter sido efeito da divisão do trabalho.', 'A riqueza das nações, livro I, cap. 1', 'economia-classica', 1, 'rascunho'
from public.sources s where s.title = 'A riqueza das nações' and s.author is not distinct from 'Adam Smith'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'neg-vantagem-comparativa', s.id, 'ideia', 'Mesmo sendo melhor em tudo, vale a pena deixar os outros fazerem parte do trabalho', 'David Ricardo mostrou que Portugal, mesmo produzindo vinho e tecido com menos esforço que a Inglaterra, ganhava ao se concentrar no vinho e comprar tecido inglês. O que importa não é em que você é melhor, mas onde sua vantagem é maior.', 'Liste suas tarefas da semana e pergunte em quais seu custo de oportunidade é mais alto. Delegue as outras — mesmo as que você faz melhor que a pessoa que vai assumi-las.', 'No exemplo de Ricardo, de 1817, a Inglaterra precisava do trabalho de 100 homens por ano para produzir certa quantidade de tecido e de 120 para o vinho. Portugal precisava de 90 para o tecido e de apenas 80 para o vinho. Portugal era mais eficiente nas duas coisas.

Mesmo assim, compensava para os dois países se especializar. Em Portugal, cada unidade de tecido “custava” o vinho que deixava de ser feito, e esse custo era alto. Na Inglaterra, o tecido custava relativamente pouco vinho. Cada um produzindo aquilo em que sua desvantagem é menor, ou sua vantagem maior, e trocando, o total produzido aumenta.

Esse é o princípio da vantagem comparativa, uma das ideias mais contraintuitivas e mais testadas da economia. Ele explica o comércio entre países e também a divisão de tarefas numa empresa ou numa casa.', 'Uma advogada que digita mais rápido que a secretária ainda deve delegar a digitação: cada hora que ela digita é uma hora a menos de trabalho jurídico, que vale muito mais.', null, null, 'Princípios de economia política e tributação, cap. 7', 'economia-classica', 2, 'rascunho'
from public.sources s where s.title = 'Princípios de economia política e tributação' and s.author is not distinct from 'David Ricardo'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'neg-janela-quebrada', s.id, 'ideia', 'Toda decisão tem um efeito que se vê e outro que não se vê', 'Bastiat imaginou um menino que quebra uma vidraça. Alguém comenta: “pelo menos o vidraceiro ganha trabalho”. O que não se vê é o par de sapatos que o dono da loja deixou de comprar para pagar o vidro.', 'Antes de uma compra ou decisão grande, complete a frase: “Com esse mesmo dinheiro e tempo, eu deixaria de…”. Esse é o custo real.', 'Em 1850, o economista francês Frédéric Bastiat escreveu O que se vê e o que não se vê. A história da janela é a mais famosa: o conserto gera um efeito visível, os seis francos pagos ao vidraceiro. O efeito invisível é tudo o que o lojista faria com esses seis francos se a janela estivesse inteira. A cidade não ficou mais rica; só trocou um sapato novo por uma janela igual à que já tinha.

Bastiat dizia que a diferença entre um mau e um bom economista é que o mau olha só o efeito visível, e o bom considera também os efeitos que precisam ser previstos.

A ideia ficou conhecida como custo de oportunidade: o valor da melhor alternativa abandonada. Ele vale para governos, empresas e para a sua própria agenda. Toda hora gasta em uma coisa é uma hora não gasta em outra.', 'Uma loja gasta R$ 50 mil numa reforma de fachada e vê o movimento subir. A pergunta de Bastiat: e se os mesmos R$ 50 mil tivessem ido para estoque ou marketing — o que teria acontecido?', null, 'Entre um mau e um bom economista, eis toda a diferença: um se atém ao efeito visível; o outro leva em conta o efeito que se vê e aqueles que é preciso prever.', 'O que se vê e o que não se vê, cap. 1 — A vidraça quebrada', 'economia-classica', 3, 'rascunho'
from public.sources s where s.title = 'O que se vê e o que não se vê' and s.author is not distinct from 'Frédéric Bastiat'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'com-ethos-pathos-logos', s.id, 'ideia', 'Para convencer alguém, Aristóteles dizia que você precisa de três coisas — e argumentos são só uma delas', 'Ethos é a confiança em quem fala. Pathos é o estado emocional de quem ouve. Logos é o argumento em si. Um discurso perfeito na lógica falha se o público desconfia de você ou não se importa com o assunto.', 'Antes da próxima apresentação, responda três perguntas: por que confiariam em mim? Por que deveriam se importar? Qual a prova principal? Se uma ficar sem resposta, corrija antes de falar.', 'Na Retórica, escrita no século IV a.C., Aristóteles define a retórica como a capacidade de enxergar, em cada caso, os meios disponíveis de persuasão. E identifica três.

O ethos vem do caráter percebido do orador: competência, boa intenção e honestidade. Por isso apresentamos credenciais, admitimos limites e mostramos que entendemos o lado do outro. O pathos é levar o ouvinte a um estado emocional que favoreça o julgamento — não manipular, mas fazer a pessoa sentir o que está em jogo. O logos é demonstrar, com exemplos e raciocínio, que algo é verdadeiro ou provável.

O erro mais comum de especialistas é apostar tudo no logos. O erro de vendedores ruins é apostar tudo no pathos. Os bons comunicadores combinam os três, e a ordem costuma importar: primeiro conquistar a confiança, depois o interesse, e então as provas.', 'Um médico que explica um tratamento começa dizendo há quantos anos trata a doença (ethos), fala do que o paciente vai poder voltar a fazer (pathos) e mostra os resultados de estudos (logos).', null, 'Das provas fornecidas pelo discurso, há três espécies: umas residem no caráter de quem fala, outras em dispor o ouvinte de certa maneira, outras no próprio discurso.', 'Retórica, livro I, cap. 2, 1356a', 'falar-e-ouvir', 1, 'rascunho'
from public.sources s where s.title = 'Retórica' and s.author is not distinct from 'Aristóteles'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'com-rogers-parafrasear', s.id, 'ideia', 'Numa discussão, tente esta regra: só responda depois de resumir o outro do jeito que ele concordaria', 'O psicólogo Carl Rogers propôs um teste simples: antes de dar sua opinião, repita a ideia e o sentimento da outra pessoa com precisão suficiente para ela dizer “é isso”. Parece fácil. Quase ninguém consegue de primeira.', 'Na próxima conversa tensa, comece com: “Deixa eu ver se entendi: você está dizendo que… e isso te incomoda porque…”. Só avance quando a pessoa confirmar.', 'Em 1951, Carl Rogers argumentou que a maior barreira à comunicação é nossa tendência natural de julgar o que o outro diz — aprovar ou desaprovar — antes de entender. Quanto mais emoção há na conversa, mais forte é essa tendência, e cada lado acaba respondendo a uma versão distorcida do outro.

O remédio dele é escutar compreendendo: ver a ideia do ponto de vista de quem fala. Para testar se você realmente faz isso, ele sugeriu a regra de resumir o outro até ele concordar com o resumo.

O efeito é duplo. Você descobre que muitas vezes discordava de algo que a pessoa nem disse. E ela, por se sentir ouvida, baixa a guarda e passa a ouvir você. Rogers avisa que isso exige coragem: entender de verdade o ponto de vista alheio é arriscar ser mudado por ele.', 'Num conflito de casal sobre louça, o resumo pode revelar que a briga não é sobre louça, e sim sobre sentir que só um lado percebe o que falta em casa.', null, null, 'Harvard Business Review, 1952; republicado em 1991', 'falar-e-ouvir', 2, 'rascunho'
from public.sources s where s.title = 'Barriers and Gateways to Communication' and s.author is not distinct from 'Carl Rogers e F. J. Roethlisberger'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'com-piramide', s.id, 'ideia', 'Comece pela conclusão: quem lê não quer acompanhar seu raciocínio para descobrir onde você vai chegar', 'Contamos as coisas na ordem em que as descobrimos: contexto, análise, e só no fim a conclusão. Quem ouve prefere o inverso. O princípio da pirâmide propõe abrir com a resposta e só então dar os motivos que a sustentam.', 'No próximo e-mail ou mensagem de trabalho, escreva a primeira frase como se fosse a única que a pessoa vai ler. Depois, liste no máximo três razões que a sustentam.', 'Barbara Minto, uma das primeiras consultoras mulheres da McKinsey, desenvolveu nos anos 1960 e 1970 o que chamou de Princípio da Pirâmide. No topo fica a ideia principal. Abaixo, um pequeno grupo de argumentos que a sustentam. Abaixo de cada argumento, os dados e exemplos.

O motivo é como a mente funciona. Quem recebe informação sem saber para onde ela vai tenta adivinhar a conclusão, guarda tudo na memória de curto prazo e se cansa. Quem já conhece a conclusão encaixa cada detalhe no lugar certo.

Isso não significa ser seco. Uma boa abertura apresenta brevemente a situação e a pergunta que ela levanta, e logo responde. Em uma frase: “Precisamos adiar o lançamento em duas semanas; o motivo principal são falhas no pagamento, e eis o plano.”', 'Em vez de “Ontem conversei com o fornecedor, ele disse que houve atraso no porto, e com isso…”, escreva: “O estoque vai atrasar 10 dias. Motivo: atraso no porto. Proposta: avisar os clientes hoje.”', null, null, 'The Pyramid Principle (1987)', 'falar-e-ouvir', 3, 'rascunho'
from public.sources s where s.title = 'The Pyramid Principle' and s.author is not distinct from 'Barbara Minto'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'hab-loop', s.id, 'ideia', 'Todo hábito tem três partes: gatilho, rotina e recompensa — e só a do meio é fácil de trocar', 'Pesquisadores observaram que hábitos seguem um ciclo: algo dispara o comportamento, você executa a rotina e recebe uma recompensa que reforça o ciclo. Tentar eliminar um hábito raramente funciona. Trocar a rotina mantendo gatilho e recompensa funciona melhor.', 'Escolha um hábito que quer mudar e investigue por uma semana: a que horas acontece? Onde você está? Como se sente? O que realmente ganha com ele? Só então escolha a rotina substituta.', 'Em O poder do hábito, o jornalista Charles Duhigg reuniu pesquisas de neurociência, como as do MIT com ratos em labirintos. Quando um comportamento é repetido, o cérebro o transforma em sequência automática para economizar esforço. A atividade mental cai durante a rotina e se concentra no início, quando o gatilho aparece, e no fim, quando vem a recompensa.

O gatilho pode ser um lugar, um horário, uma emoção, outras pessoas ou a ação anterior. A recompensa nem sempre é óbvia. Quem come um doce às 15h pode estar buscando açúcar, uma pausa ou conversa com colegas.

Por isso o método é investigar antes de agir. Se a recompensa real é conversar, um café rápido com um colega às 15h substitui o doce sem sensação de perda. O gatilho continua lá, a recompensa também, e só a rotina muda.', 'Quem pega o celular sempre que fica entediado numa fila pode trocar a rotina: o gatilho é a fila, a recompensa é estímulo. Um livro de bolso ou um podcast entregam a mesma recompensa.', null, null, 'Parte 1, cap. 1 — O loop do hábito', 'como-habitos-se-formam', 1, 'rascunho'
from public.sources s where s.title = 'O poder do hábito' and s.author is not distinct from 'Charles Duhigg'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'hab-66-dias', s.id, 'curiosidade', 'Um hábito não se forma em 21 dias: no estudo mais citado, a média foi 66 — e variou de 18 a 254', 'Pesquisadores da University College London acompanharam pessoas tentando criar um hábito novo, como beber água no almoço ou correr antes do jantar. O tempo até o comportamento ficar automático variou muito. E falhar um dia não atrapalhou o resultado.', 'Planeje seu hábito novo para durar pelo menos dois meses antes de virar automático. Se falhar um dia, retome no seguinte sem culpa — o que conta é a repetição no mesmo contexto.', 'O mito dos 21 dias vem de observações informais de um cirurgião plástico nos anos 1960 sobre como pacientes se acostumavam com a própria imagem. Não era estudo sobre hábitos.

Em 2009, Phillippa Lally e colegas pediram a 96 voluntários que escolhessem um comportamento novo e o repetissem diariamente no mesmo contexto. Todos os dias, os participantes respondiam o quanto a ação já parecia automática. A automaticidade cresceu rápido no início e depois foi se estabilizando, como uma curva que achata.

O tempo mediano até o platô foi de 66 dias, com variação de 18 a 254. Hábitos simples, como beber um copo d''água, se firmaram mais rápido que hábitos exigentes, como fazer 50 abdominais. E uma falha isolada não afetou significativamente o processo.', 'Quem decide meditar 10 minutos depois do café provavelmente ainda vai sentir esforço no dia 30. Isso não é sinal de fracasso; é a curva normal.', null, null, 'European Journal of Social Psychology, 40(6), 2010', 'como-habitos-se-formam', 2, 'rascunho'
from public.sources s where s.title = 'How are habits formed: Modelling habit formation in the real world' and s.author is not distinct from 'Phillippa Lally et al.'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'hab-ambiente', s.id, 'ideia', 'Quase metade do que você faz num dia é hábito — então mude o ambiente, não a força de vontade', 'Pesquisas de Wendy Wood estimam que cerca de 43% das ações diárias são feitas no automático, geralmente enquanto pensamos em outra coisa. Pessoas que parecem ter muita disciplina, na verdade, costumam ter arranjado a vida para precisar menos dela.', 'Acrescente atrito ao que quer evitar e tire atrito do que quer fazer. Deixe a roupa de treino pronta na noite anterior. Deixe o celular carregando fora do quarto.', 'Em estudos em que participantes anotavam o que faziam e pensavam ao longo do dia, Wendy Wood e colegas descobriram que perto de 43% das ações eram repetidas quase diariamente, no mesmo contexto, sem pensamento deliberado. Hábitos são respostas ao ambiente: o lugar, o horário, os objetos por perto.

Isso tem uma implicação libertadora. Força de vontade é um recurso que oscila com cansaço e estresse. Atrito, a quantidade de passos ou esforço entre você e uma ação, é algo que você pode desenhar. Pequenas mudanças de atrito produzem grandes mudanças de comportamento.

Em estudos de refeitório, por exemplo, deixar a fruta à vista e o doce num lugar menos acessível muda o que as pessoas escolhem, sem nenhuma proibição. O mesmo vale em casa: o que está à vista e à mão tende a ser feito.', 'Desinstalar um aplicativo e só abrir pelo navegador não proíbe nada, mas acrescenta três toques de atrito. Para muita gente, isso já reduz o uso pela metade.', 'Que objeto na sua casa está facilitando um hábito que você gostaria de largar?', null, 'Journal of Personality and Social Psychology, 83(6), 2002', 'como-habitos-se-formam', 3, 'rascunho'
from public.sources s where s.title = 'Habits in everyday life: thought, emotion, and action' and s.author is not distinct from 'Wendy Wood, Jeffrey Quinn e Deborah Kashy'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'fe-agostinho-inquieto', s.id, 'ideia', '“Nosso coração vive inquieto”: há 1.600 anos, Agostinho já descrevia a sensação de que sempre falta algo', 'Nas Confissões, Agostinho conta como buscou satisfação em prestígio, prazer e sucesso como professor de retórica — e sempre sentiu que faltava algo. Sua conclusão abre o livro: fomos feitos para algo maior, e só nele o coração descansa.', 'Note a próxima vez que conquistar algo que desejava muito. Observe quanto tempo leva até surgir o próximo desejo. Essa observação, sozinha, já muda a relação com as conquistas.', 'Agostinho de Hipona escreveu as Confissões por volta do ano 400. É considerada a primeira grande autobiografia do Ocidente: um homem narrando, com honestidade às vezes desconfortável, a própria busca. Ele fala de ambição, de relacionamentos, de amizades perdidas e do dia em que, num jardim em Milão, ouviu uma criança cantar “toma e lê”.

A frase mais famosa aparece logo no primeiro parágrafo. Para ele, a inquietação humana não é defeito a ser eliminado; é bússola. Ela aponta para o fato de que nenhum bem finito satisfaz completamente.

Mesmo quem não compartilha a fé de Agostinho reconhece o fenômeno. A psicologia o descreve como adaptação hedônica: depois de cada conquista, voltamos rapidamente ao nível habitual de satisfação. Agostinho propõe que essa esteira é um sinal, não um acaso.', 'O celular novo traz alegria por algumas semanas; depois vira só “o celular”. A inquietação volta, agora mirando o próximo modelo.', null, 'Fizeste-nos para ti, e inquieto está o nosso coração enquanto não repousa em ti.', 'Confissões, livro I, 1', 'fe-e-sentido', 1, 'rascunho'
from public.sources s where s.title = 'Confissões' and s.author is not distinct from 'Agostinho de Hipona'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'fe-pascal-quarto', s.id, 'pergunta', 'Você consegue ficar 15 minutos sozinho num quarto, sem fazer nada?', 'Pascal escreveu no século XVII que toda a infelicidade humana vem de não saber ficar em repouso num quarto. Em 2014, psicólogos testaram: muitos participantes preferiram dar a si mesmos choques elétricos leves a ficar 15 minutos apenas pensando.', 'Hoje, fique 10 minutos sem tela, sem música e sem tarefa. Só sente e observe o que aparece. Repita por uma semana e note o que muda.', 'Blaise Pascal, matemático, físico e pensador cristão, deixou anotações que foram publicadas depois de sua morte como Pensamentos. Numa delas, ele observa que as pessoas buscam ocupação, jogo e conversa não porque essas coisas as façam felizes, mas para não ter de pensar na própria condição. Ele chama isso de divertissement — distração, no sentido de desviar o olhar.

Três séculos e meio depois, o psicólogo Timothy Wilson e colegas publicaram na revista Science uma série de experimentos. Participantes ficavam de 6 a 15 minutos sozinhos numa sala, sem celular, apenas com os próprios pensamentos. A maioria achou a experiência desagradável. Numa versão, podiam apertar um botão que dava um choque leve; 67% dos homens e 25% das mulheres se deram pelo menos um choque.

Pascal não propunha isolamento, e sim coragem para encarar as grandes perguntas em vez de abafá-las com barulho.', 'Pegar o celular no semáforo, na fila e no elevador não é só hábito. Muitas vezes é fuga de um segundo de silêncio com a própria cabeça.', 'Do que você estaria fugindo se não tivesse nenhuma distração à mão?', 'Toda a infelicidade dos homens vem de uma só coisa: não saber ficar em repouso num quarto.', 'Pensamentos, fr. 139 (Brunschvicg)', 'fe-e-sentido', 2, 'rascunho'
from public.sources s where s.title = 'Pensamentos' and s.author is not distinct from 'Blaise Pascal'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'fe-eclesiastes-tempo', s.id, 'ideia', '“Há tempo de plantar e tempo de arrancar”: um dos textos mais antigos sobre ritmo da vida', 'O capítulo 3 do Eclesiastes lista pares opostos: nascer e morrer, chorar e rir, calar e falar. A ideia não é resignação, e sim discernimento: muitas angústias vêm de querer colher na estação de plantar.', 'Pergunte-se em que estação está cada área importante da sua vida — semear, crescer, colher ou descansar. Ajuste suas expectativas a essa estação, não à de outra pessoa.', 'O Eclesiastes, ou Qohélet, é um livro sapiencial da Bíblia hebraica, tradicionalmente atribuído a Salomão e escrito, segundo boa parte dos estudiosos, entre os séculos V e III a.C. É um texto desconcertante: seu refrão é “vaidade das vaidades, tudo é vaidade” — tudo é sopro, passageiro.

No meio dessa reflexão aparece o poema dos tempos, com 14 pares de opostos. Ele sugere que a vida não é uma linha reta de progresso, mas uma sucessão de estações. Cada ação tem sua hora apropriada, e sabedoria é reconhecer qual hora é agora.

O poema influenciou da literatura à música popular — a canção “Turn! Turn! Turn!”, gravada pelos Byrds, é quase uma citação literal. Para quem está num período difícil, ele oferece algo raro: a lembrança de que estações passam, e de que calar, esperar e chorar também são tempos legítimos.', 'Quem acabou de mudar de carreira está em tempo de plantar. Comparar-se com quem está há 15 anos na área, em tempo de colher, gera frustração desnecessária.', null, 'Tudo tem o seu tempo determinado, e há tempo para todo propósito debaixo do céu.', 'Eclesiastes 3,1–8', 'fe-e-sentido', 3, 'rascunho'
from public.sources s where s.title = 'Bíblia — Eclesiastes' and s.author is not distinct from null
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'sau-sono-memoria', s.id, 'curiosidade', 'Estudar e virar a noite é sabotar o próprio estudo: é dormindo que o cérebro grava o que aprendeu', 'Durante o sono, o cérebro reativa e reorganiza o que você viveu no dia, transferindo memórias frágeis para armazenamento de longo prazo. Sem sono, boa parte do que foi estudado simplesmente não fica.', 'Revise o conteúdo mais importante no fim da tarde ou à noite e durma pelo menos 7 horas. Na véspera de uma prova, uma noite inteira de sono rende mais que horas extras de leitura.', 'O sono não é um estado passivo. Ele passa por ciclos de cerca de 90 minutos, alternando sono não REM — incluindo o sono profundo, de ondas lentas — e sono REM, quando acontecem os sonhos mais vívidos. Cada fase parece cumprir papéis diferentes.

No sono profundo, o hipocampo, que funciona como memória temporária, “reapresenta” ao córtex as experiências do dia. Essas repetições fortalecem conexões e consolidam fatos e conceitos. O sono REM parece ajudar a integrar o que foi aprendido com o que você já sabia e a processar emoções.

O Instituto Nacional de Distúrbios Neurológicos dos EUA destaca que o sono afeta quase todos os tecidos e sistemas do corpo, do coração ao sistema imunológico. Adultos precisam, em geral, de 7 horas ou mais por noite. Dormir pouco cronicamente prejudica atenção, humor e a capacidade de aprender coisas novas no dia seguinte.', 'Estudantes que aprendem uma lista de palavras à noite e dormem costumam lembrar mais no dia seguinte do que os que aprendem de manhã e são testados à noite, após o mesmo intervalo acordados.', null, null, 'Brain Basics: Understanding Sleep', 'corpo-em-dia', 1, 'rascunho'
from public.sources s where s.title = 'National Institute of Neurological Disorders and Stroke' and s.author is not distinct from 'NIH'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'sau-150-minutos', s.id, 'ideia', 'A OMS recomenda de 150 a 300 minutos de atividade moderada por semana — e qualquer quantidade já conta', 'Isso dá de 20 a 40 minutos por dia de algo que acelere o coração, como caminhada rápida. A orientação atual da Organização Mundial da Saúde abandonou a ideia de sessões mínimas de 10 minutos: todo movimento soma.', 'Some o que você já faz: escada, ir a pé ao mercado, brincar com os filhos. Depois acrescente 10 minutos de caminhada rápida após uma refeição e duas sessões semanais de força, como agachamentos ou flexões.', 'As diretrizes de 2020 da OMS recomendam, para adultos, de 150 a 300 minutos de atividade aeróbica moderada por semana, ou de 75 a 150 minutos de atividade vigorosa. Moderada é quando você consegue falar, mas não cantar. Vigorosa é quando fica difícil dizer mais que algumas palavras sem pausa.

Além disso, a OMS recomenda fortalecimento muscular em pelo menos dois dias por semana. Músculo não é só estética: protege articulações, ajuda a controlar a glicemia e é decisivo para a autonomia na velhice.

A mudança mais importante em relação às diretrizes anteriores é a mensagem de que fazer um pouco é melhor do que nada e que mais é melhor ainda. Os maiores ganhos de saúde acontecem quando alguém sai do sedentarismo total para um nível baixo de atividade. A OMS também recomenda reduzir o tempo sentado e substituí-lo por movimento de qualquer intensidade.', 'Uma caminhada de 15 minutos para ir e outra para voltar do trabalho, cinco dias por semana, já cumprem o mínimo de 150 minutos.', null, null, 'WHO Guidelines on Physical Activity and Sedentary Behaviour, 2020', 'corpo-em-dia', 2, 'rascunho'
from public.sources s where s.title = 'Diretrizes sobre atividade física e comportamento sedentário' and s.author is not distinct from 'Organização Mundial da Saúde'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'sau-caminhar-refeicao', s.id, 'curiosidade', 'Dois a cinco minutos de caminhada depois de comer já reduzem o pico de açúcar no sangue', 'Uma revisão de estudos de 2022 comparou ficar sentado depois das refeições com levantar e andar um pouco. Mesmo caminhadas leves e curtas reduziram a alta de glicose que vem depois de comer.', 'Depois do almoço e do jantar, levante e ande alguns minutos: lave a louça em pé, dê uma volta no quarteirão ou faça uma ligação andando.', 'Quando você come, especialmente carboidratos, a glicose no sangue sobe. O corpo libera insulina para levar essa glicose às células. Picos altos e frequentes, ao longo dos anos, estão associados a maior risco de diabetes tipo 2 e doenças cardiovasculares.

Músculos em atividade consomem glicose diretamente, inclusive por mecanismos que funcionam com menos dependência da insulina. Por isso o movimento logo após a refeição, justamente quando a glicose está subindo, tem efeito desproporcional ao esforço.

A revisão publicada na revista Sports Medicine reuniu sete estudos e concluiu que pausas de caminhada leve, de 2 a 5 minutos, ao longo do dia, reduziram os níveis de glicose pós-refeição em comparação com ficar sentado. Ficar em pé ajudou um pouco; caminhar ajudou mais. Não substitui exercício regular, mas é um dos hábitos com melhor relação custo-benefício que existem.', 'Em vez de ir direto do prato para o sofá, levar o lixo para fora e voltar já é uma caminhada pós-refeição.', null, null, 'Sports Medicine, 52, 2022', 'corpo-em-dia', 3, 'rascunho'
from public.sources s where s.title = 'The Acute Effects of Interrupting Prolonged Sitting Time in Adults with Standing and Light-Intensity Walking on Biomarkers of Cardiometabolic Health' and s.author is not distinct from 'Aidan Buffey et al.'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'nat-oxigenio-oceano', s.id, 'curiosidade', 'Pelo menos metade do oxigênio que você respira vem do oceano, não das florestas', 'Plâncton microscópico que flutua na superfície dos mares faz fotossíntese como as plantas. Somados, esses organismos produzem cerca de metade do oxigênio da Terra. Uma única espécie de bactéria marinha responde por até 20% do oxigênio da biosfera.', 'Da próxima vez que ouvir que uma floresta é “o pulmão do mundo”, lembre que o maior produtor de oxigênio é invisível — e que proteger o oceano também é proteger o ar.', 'Fotossíntese é o processo em que organismos usam luz para transformar gás carbônico e água em açúcar, liberando oxigênio. Árvores fazem isso, mas também o fitoplâncton: algas microscópicas e bactérias que vivem nas camadas iluminadas do oceano.

Segundo a Administração Nacional Oceânica e Atmosférica dos EUA, cientistas estimam que entre 50% e 80% da produção de oxigênio do planeta vem do oceano. Uma das protagonistas é a Prochlorococcus, possivelmente o organismo fotossintetizante mais abundante da Terra, identificada apenas nos anos 1980.

Há um detalhe importante: a Amazônia é vital para chuvas, clima e biodiversidade, mas consome em respiração quase todo o oxigênio que produz. O mesmo acontece com boa parte do fitoplâncton. O oxigênio que se acumulou na atmosfera é resultado de bilhões de anos desse processo, sobretudo no mar.', 'Uma gota de água do mar pode conter dezenas de milhares de Prochlorococcus — cada uma, uma minúscula fábrica de oxigênio.', null, null, 'How much oxygen comes from the ocean?', 'natureza-invisivel', 1, 'rascunho'
from public.sources s where s.title = 'National Ocean Service' and s.author is not distinct from 'NOAA'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'nat-polinizadores', s.id, 'curiosidade', 'Três em cada quatro tipos de cultivo alimentar se beneficiam de animais polinizadores', 'Abelhas, borboletas, morcegos e pássaros carregam pólen de flor em flor. Mais de 75% dos principais tipos de culturas alimentares do mundo dependem, em algum grau, desse trabalho. Sem eles, café, maçã, cacau e castanhas ficariam raros e caros.', 'Se tiver quintal, varanda ou vaso, plante flores nativas variadas e evite inseticidas nelas. Até uma floreira de janela vira parada de abastecimento para polinizadores urbanos.', 'Muitas plantas não conseguem se fecundar sozinhas: o pólen precisa ir de uma flor a outra. Ao buscar néctar, animais carregam esse pólen no corpo. Em troca do alimento, fazem o transporte.

O relatório da IPBES, a plataforma científica da ONU sobre biodiversidade, de 2016, concluiu que mais de 75% dos principais tipos de cultivos alimentares se beneficiam da polinização animal. Em volume total, a dependência é menor — cereais como arroz, trigo e milho são polinizados pelo vento —, mas são justamente as frutas, verduras, castanhas e sementes, ricas em vitaminas, que mais dependem dos polinizadores.

O mesmo relatório aponta que muitas espécies de abelhas e borboletas estão em declínio, por perda de habitat, agrotóxicos, doenças e mudanças climáticas. O Brasil tem centenas de espécies de abelhas nativas sem ferrão, como a jataí, importantes para a flora e para a agricultura.', 'O maracujá depende quase inteiramente de abelhas grandes, as mamangavas. Em lavouras sem elas, produtores chegam a polinizar flor por flor, à mão.', null, null, 'Relatório de avaliação sobre polinizadores, polinização e produção de alimentos (2016)', 'natureza-invisivel', 2, 'rascunho'
from public.sources s where s.title = 'Assessment Report on Pollinators, Pollination and Food Production' and s.author is not distinct from 'IPBES'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'nat-cores-outono', s.id, 'curiosidade', 'O amarelo das folhas no outono estava lá o ano inteiro — escondido pelo verde', 'Folhas têm clorofila, que é verde, e carotenoides, que são amarelos e laranja. Quando os dias encurtam, a árvore para de produzir clorofila, o verde se desfaz e as outras cores aparecem. O vermelho, por sua vez, é fabricado nessa época.', 'Observe as árvores da sua cidade ao longo do ano. No Brasil, muitas espécies trocam de folhas na estação seca — os ipês, por exemplo, perdem as folhas antes de florir.', 'A clorofila é o pigmento que captura a luz para a fotossíntese. Ela é instável e precisa ser produzida o tempo todo. Enquanto há luz e calor suficientes, a folha fica verde porque a clorofila está em grande quantidade e mascara os outros pigmentos.

Nas regiões de clima temperado, quando as noites ficam longas e frias, a árvore se prepara para o inverno. Ela reabsorve nutrientes da folha e para de repor clorofila. O verde some e revela os carotenoides — os mesmos pigmentos da cenoura e da gema do ovo — que estavam ali desde a primavera.

Os vermelhos e roxos vêm das antocianinas, que muitas espécies produzem justamente no outono, a partir de açúcares presos na folha. Dias ensolarados e noites frias, sem geada, intensificam esses tons. Por isso o mesmo bosque pode ter cores muito diferentes de um ano para outro.', 'Uma folha de bordo no Canadá pode passar do verde ao laranja e ao vermelho em poucas semanas — mudanças que dependem do clima daquele outono específico.', null, null, 'The Science of Color in Autumn Leaves', 'natureza-invisivel', 3, 'rascunho'
from public.sources s where s.title = 'Forest Service' and s.author is not distinct from 'Departamento de Agricultura dos EUA'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'tec-pacotes', s.id, 'curiosidade', 'Uma mensagem que você envia viaja picada em pedaços, por caminhos diferentes, e é remontada no destino', 'A internet não abre um “cano” entre você e o destinatário. Ela divide os dados em pacotes pequenos, cada um com endereço de origem e destino. Roteadores encaminham cada pacote pelo caminho disponível, e o aparelho de destino os reorganiza na ordem certa.', 'Quando um vídeo trava, mas a página continua carregando, lembre: alguns pacotes se perderam ou atrasaram. Muitas vezes é congestionamento no caminho, não o seu aparelho.', 'A rede telefônica antiga reservava um circuito inteiro para cada ligação, mesmo durante o silêncio. Nos anos 1960, pesquisadores propuseram algo diferente: a comutação por pacotes. Os dados são fatiados; cada fatia viaja de forma independente e compartilha os fios com pacotes de milhões de outras pessoas.

Em 1974, Vint Cerf e Bob Kahn publicaram o desenho do protocolo que se tornaria o TCP/IP. O IP cuida do endereçamento e do encaminhamento: cada roteador olha o endereço e passa o pacote adiante, como uma agência de correio. O TCP cuida da confiabilidade: numera os pacotes, confirma o que chegou e pede de novo o que se perdeu.

A vantagem é a robustez. Se um caminho cai, os pacotes seguintes desviam por outro. Não há um centro que, se destruído, derrube tudo. Esse desenho descentralizado é uma das razões de a internet ter escalado de poucos computadores para bilhões de aparelhos.', 'Uma foto de 3 MB enviada pelo celular vira mais de dois mil pacotes. Parte deles pode passar por cabos submarinos diferentes antes de se reencontrar no aparelho de quem recebe.', null, null, 'IEEE Transactions on Communications, 22(5), 1974', 'tecnologia-invisivel', 1, 'rascunho'
from public.sources s where s.title = 'A Protocol for Packet Network Intercommunication' and s.author is not distinct from 'Vint Cerf e Bob Kahn'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'tec-gps-relatividade', s.id, 'curiosidade', 'Sem a teoria da relatividade de Einstein, o GPS do seu celular erraria vários quilômetros por dia', 'Os relógios dos satélites de GPS adiantam cerca de 38 microssegundos por dia em relação aos da Terra, por efeitos previstos pela relatividade. Parece nada, mas sem correção o erro de posição cresceria uns 10 km a cada dia.', 'Quando o mapa demorar a achar sua posição, saiba que o celular precisa ouvir pelo menos quatro satélites. Céu aberto ajuda; prédios altos atrapalham.', 'O GPS funciona medindo tempo. Cada satélite transmite continuamente a hora exata e sua posição. Seu celular compara quando o sinal saiu com quando chegou e calcula a distância, já que o sinal viaja à velocidade da luz. Com a distância a pelo menos quatro satélites, calcula onde você está.

Como a luz percorre 30 centímetros em um bilionésimo de segundo, qualquer erro mínimo de relógio vira metros de erro. E aí entra Einstein. Pela relatividade especial, relógios em movimento rápido andam mais devagar: os satélites perdem cerca de 7 microssegundos por dia. Pela relatividade geral, relógios mais longe da gravidade da Terra andam mais rápido: eles ganham cerca de 45. O saldo é um adiantamento de cerca de 38 microssegundos por dia.

Os engenheiros compensam isso ajustando a frequência dos relógios antes do lançamento. Toda vez que o GPS acerta sua rua, é uma confirmação prática de uma teoria que parecia pura abstração em 1915.', 'Um aplicativo de corrida que mede sua distância está, sem que você perceba, aplicando correções relativísticas.', null, null, 'Relativity in the Global Positioning System, Living Reviews in Relativity, 2003', 'tecnologia-invisivel', 2, 'rascunho'
from public.sources s where s.title = 'Relativity in the Global Positioning System' and s.author is not distinct from 'Neil Ashby'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'tec-chave-publica', s.id, 'curiosidade', 'O cadeado do navegador funciona como um cadeado aberto que qualquer um pode fechar, mas só você abre', 'Na criptografia de chave pública, cada lado tem duas chaves: uma pública, que pode ser espalhada, e uma privada, que nunca sai de casa. O que é trancado com a chave pública só pode ser aberto com a privada.', 'Antes de digitar senha ou cartão, confira se o endereço começa com https e é exatamente o site que você espera. O cadeado garante que a conversa é secreta, não que o site é honesto.', 'Durante séculos, a criptografia teve um problema central: para trocar mensagens secretas, as duas partes precisavam combinar antes uma chave secreta, pessoalmente ou por um mensageiro confiável. Como fazer isso com um site que você nunca visitou?

Em 1976, Whitfield Diffie e Martin Hellman publicaram “New Directions in Cryptography”, propondo que a chave de trancar e a de destrancar fossem diferentes. Um ano depois, Rivest, Shamir e Adleman criaram o RSA, baseado no fato de que multiplicar dois números primos enormes é fácil, mas descobrir quais primos geraram o resultado é praticamente impossível.

Na prática, quando você abre um site com https, o navegador usa a chave pública do site para combinar, em segredo, uma chave temporária. A partir daí, a conversa é criptografada com ela. Mesmo que alguém no Wi-Fi do café capture os pacotes, vê só ruído.', 'Imagine distribuir cadeados abertos pela cidade. Qualquer pessoa pode colocar uma carta numa caixa e fechá-la com um deles. Só você, com a única chave, consegue abrir.', null, null, 'IEEE Transactions on Information Theory, 22(6), 1976', 'tecnologia-invisivel', 3, 'rascunho'
from public.sources s where s.title = 'New Directions in Cryptography' and s.author is not distinct from 'Whitfield Diffie e Martin Hellman'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'arte-perspectiva', s.id, 'curiosidade', 'Durante séculos, os pintores não sabiam fazer um corredor parecer fundo — até um experimento com espelho', 'Por volta de 1415, o arquiteto Filippo Brunelleschi pintou o Batistério de Florença num painel com um furo. Olhando pelo furo, por trás, para um espelho que refletia a pintura, as pessoas não distinguiam pintura de prédio. Nascia a perspectiva linear.', 'Tire uma foto de uma rua comprida e trace com o dedo as linhas das calçadas e telhados. Elas se encontram num único ponto na altura dos seus olhos: o ponto de fuga.', 'A arte medieval usava tamanho para indicar importância, não distância. Figuras sagradas eram maiores; prédios pareciam empilhados. Havia intuições de profundidade, mas sem um método consistente.

Brunelleschi, o mesmo que projetou a cúpula da catedral de Florença, demonstrou que linhas paralelas que se afastam do observador parecem convergir para um ponto no horizonte. Seu experimento com o painel furado e o espelho, relatado por seu biógrafo Antonio Manetti, mostrava que uma imagem construída com essa regra coincidia com a visão real.

Em 1435, Leon Battista Alberti sistematizou o método no tratado Da pintura, explicando-o como uma janela aberta para a cena. Em poucas décadas, pintores como Masaccio, Piero della Francesca e depois Leonardo transformaram a pintura europeia. A perspectiva mostrou que matemática e arte podiam andar juntas.', 'A Santíssima Trindade de Masaccio, pintada por volta de 1427 numa igreja de Florença, cria uma capela falsa tão convincente que parece haver um nicho real escavado na parede.', null, null, 'Linear perspective — Heilbrunn Timeline of Art History', 'arte-e-olhar', 1, 'rascunho'
from public.sources s where s.title = 'Heilbrunn Timeline of Art History' and s.author is not distinct from 'The Metropolitan Museum of Art'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'arte-tubo-tinta', s.id, 'curiosidade', 'O impressionismo talvez não existisse sem uma invenção banal: o tubo de tinta', 'Até o século XIX, pintores moíam pigmentos e guardavam a tinta em bexigas de porco que secavam rápido. Em 1841, o pintor americano John Goffe Rand patenteou o tubo de metal dobrável. De repente, dava para levar dezenas de cores ao ar livre.', 'Quando uma mudança grande parecer surgir do nada, procure a ferramenta pequena que a tornou possível. Na sua área, qual ferramenta simples poderia mudar o que você faz?', 'Antes do tubo, pintar ao ar livre era uma aventura de logística. A tinta preparada no ateliê durava pouco, e as bexigas furavam. Por isso a maioria das paisagens era feita de esboços rápidos, concluídos dentro do ateliê, com luz controlada.

O tubo de estanho de Rand manteve a tinta úmida por muito mais tempo e cabia no bolso. Fabricantes como a Winsor & Newton logo o adotaram, e surgiram também cores sintéticas novas e mais vivas. Junto com cavaletes portáteis e as ferrovias, que levavam os artistas de Paris ao campo em poucas horas, isso mudou a forma de pintar.

Monet, Renoir e Pissarro passaram a pintar a luz como ela era naquele momento, com pinceladas rápidas antes que a sombra mudasse. Segundo o relato de seu filho Jean, Renoir teria dito que sem as tintas em tubo não haveria Cézanne, Monet, Sisley, Pissarro, nem impressionismo.', 'A série das Catedrais de Rouen, de Monet, mostra a mesma fachada em mais de 30 telas, cada uma numa hora e luz diferentes. Seria quase impossível sem tinta pronta à mão.', null, null, 'Patente de 11 de setembro de 1841', 'arte-e-olhar', 2, 'rascunho'
from public.sources s where s.title = 'Patente americana nº 2.252 — tubo para conservar tinta' and s.author is not distinct from 'John Goffe Rand'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'arte-van-gogh-voz', s.id, 'ideia', '“Se uma voz dentro de você disser que você não sabe pintar, pinte — e a voz vai se calar”', 'Van Gogh começou a pintar aos 27 anos, sem formação regular, e foi considerado desajeitado por muitos professores. Nas cartas ao irmão Théo, insiste que habilidade vem do trabalho constante, não do talento esperado.', 'Escolha algo que você gostaria de fazer, mas acha que “não tem jeito para”. Faça uma versão pequena e imperfeita hoje e repita amanhã. Avalie depois de 30 dias, não no primeiro.', 'Vincent van Gogh produziu cerca de 860 pinturas a óleo em uma década de carreira, a maior parte nos últimos cinco anos de vida. No início, seus desenhos eram rígidos, e ele sabia disso. Copiava manuais de desenho, estudava anatomia, refazia a mesma figura dezenas de vezes.

As mais de 800 cartas que trocou com Théo, preservadas e publicadas, mostram essa disciplina. Em outubro de 1883, escrevendo da região de Drenthe, na Holanda, ele fala da dúvida que paralisa e da resposta que encontrou: agir justamente onde a dúvida grita mais alto.

A frase costuma circular como motivacional, mas, no contexto, é quase técnica. Van Gogh descreve como a tela em branco intimida, como o medo de errar impede de começar, e como só a prática repetida desfaz o encanto. A confiança veio depois do trabalho, não antes.', 'Quem acha que “não sabe desenhar” e faz um esboço por dia durante um mês quase sempre se surpreende ao comparar o primeiro com o último.', null, 'Se ouvires uma voz dentro de ti dizer “tu não és pintor”, então pinta, por todos os meios, e essa voz será silenciada.', 'Carta a Théo van Gogh, Nieuw-Amsterdam, outubro de 1883', 'arte-e-olhar', 3, 'rascunho'
from public.sources s where s.title = 'Cartas a Théo' and s.author is not distinct from 'Vincent van Gogh'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'lin-arabe-portugues', s.id, 'curiosidade', 'Açúcar, azeite, alface, arroz, almofada: o português tem centenas de palavras de origem árabe', 'Por mais de cinco séculos, boa parte da Península Ibérica esteve sob domínio muçulmano. O árabe deixou marcas no vocabulário, sobretudo em agricultura, comércio, ciência e casa. Muitas dessas palavras começam com “al”, o artigo definido árabe.', 'Quando encontrar uma palavra começada com “al” ou “a” seguida de consoante dobrada — como “azeite” ou “arroz” —, procure a etimologia. É um jeito rápido de ver história dentro da língua.', 'A partir de 711, povos vindos do norte da África ocuparam a maior parte da Península Ibérica. Al-Andalus foi por séculos um dos centros culturais e científicos mais ricos da Europa. A presença árabe no território que viria a ser Portugal durou até meados do século XIII.

O contato deixou vocabulário em áreas onde os árabes trouxeram técnicas ou produtos novos: irrigação (açude, nora), agricultura (alface, laranja, açafrão), comércio (armazém, alfândega, tarifa), administração (alcaide, aldeia), matemática (algarismo, álgebra, zero). Estimativas variam conforme o critério, mas falam em centenas de palavras, e algumas passam de mil.

Um caso curioso é “oxalá”, que vem de uma expressão árabe que significa “se Deus quiser”. Quem diz “oxalá” está, sem saber, repetindo uma fórmula religiosa de mais de mil anos.', '“Alfaiate”, “almoxarifado”, “azulejo”, “xarope” e “sofá” também vieram do árabe, cada uma contando um pedaço de quem trouxe o quê.', null, null, 'Verbetes etimológicos', 'aprender-linguas', 1, 'rascunho'
from public.sources s where s.title = 'Dicionário Priberam da Língua Portuguesa' and s.author is not distinct from null
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'lin-curva-esquecimento', s.id, 'ideia', 'Você esquece a maior parte do que aprende em poucos dias — a menos que revise no momento certo', 'Em 1885, Hermann Ebbinghaus memorizou listas de sílabas sem sentido e mediu quanto esquecia com o tempo. O esquecimento é rápido no começo e depois desacelera. Revisar espaçadamente, pouco antes de esquecer, fixa a memória com muito menos esforço.', 'Ao aprender vocabulário ou qualquer conteúdo, revise após 1 dia, depois 3, depois 7, depois 15. Aplicativos de cartões com repetição espaçada fazem esse cálculo por você.', 'Ebbinghaus foi o primeiro a estudar a memória com experimentos controlados. Usou a si mesmo como sujeito e listas de sílabas como “DAX” e “BOK”, para evitar que significados prévios ajudassem. Depois media quanto tempo levava para reaprender cada lista após diferentes intervalos.

O resultado foi a curva do esquecimento: grande parte do material se perde nas primeiras horas e dias, e o que sobra decai cada vez mais devagar. Ele também observou que distribuir as repetições ao longo de vários dias era muito mais eficiente que concentrá-las numa sessão só.

Mais de um século de pesquisa confirmou esse efeito de espaçamento. Uma grande revisão de 2006, de Cepeda e colegas, reuniu centenas de experimentos e concluiu que estudar em sessões espaçadas produz retenção muito superior à de estudar tudo de uma vez — a famosa “decoreba de véspera”.', 'Quem estuda 20 palavras de inglês por 30 minutos num dia lembra menos, uma semana depois, do que quem estuda 10 minutos em três dias diferentes.', null, null, 'Über das Gedächtnis (1885)', 'aprender-linguas', 2, 'rascunho'
from public.sources s where s.title = 'Memória: uma contribuição à psicologia experimental' and s.author is not distinct from 'Hermann Ebbinghaus'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'lin-input-compreensivel', s.id, 'ideia', 'Para aprender uma língua, consuma muito conteúdo um pouco acima do seu nível', 'O linguista Stephen Krashen propôs que adquirimos línguas sobretudo entendendo mensagens, não decorando regras. O conteúdo ideal é aquele que você entende quase todo, com algumas palavras novas que o contexto ajuda a decifrar.', 'Escolha uma série ou podcast na língua que estuda em que você entenda cerca de 80% a 90%. Use legendas na própria língua, não em português, e assista um pouco todos os dias.', 'Nos anos 1980, Krashen formulou a hipótese do input compreensível, resumida na fórmula i+1: se você está no nível i, aprende ao receber mensagens de nível i+1, ligeiramente acima. Conteúdo fácil demais não ensina nada novo; difícil demais vira ruído.

Ele distinguia aquisição, o processo inconsciente pelo qual crianças aprendem a língua materna, de aprendizado, o estudo consciente de regras. Para Krashen, a fluência vem principalmente da aquisição; as regras servem mais para revisar o que você já disse.

A teoria é debatida: muitos pesquisadores mostram que falar, receber correção e estudar gramática explicitamente também ajudam. Mas há amplo consenso de que exposição abundante a conteúdo compreensível é indispensável. Quem só estuda gramática e nunca lê ou ouve muito raramente chega à fluência.', 'Um iniciante em espanhol tem mais a ganhar com livros infantis e vídeos para estudantes do que com notícias da televisão. Um intermediário ganha mais com séries do que com mais listas de verbos.', null, null, 'Principles and Practice in Second Language Acquisition (1982)', 'aprender-linguas', 3, 'rascunho'
from public.sources s where s.title = 'Principles and Practice in Second Language Acquisition' and s.author is not distinct from 'Stephen Krashen'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'dia-gelo-flutua', s.id, 'curiosidade', 'O gelo boia porque a água faz algo raro: fica maior ao congelar', 'A maioria das substâncias encolhe ao virar sólido. A água congelada ocupa cerca de 9% a mais de espaço que a líquida, por isso é menos densa e flutua. Se não fosse assim, lagos congelariam de baixo para cima e a vida aquática morreria no inverno.', 'Nunca coloque garrafa de vidro cheia ou lata fechada no congelador: a água se expande e pode estourar o recipiente. Deixe espaço livre no topo de potes que vão congelar.', 'Moléculas de água são ligeiramente “tortas”: o oxigênio puxa elétrons, ficando levemente negativo, e os hidrogênios ficam levemente positivos. Isso faz as moléculas se atraírem por ligações de hidrogênio.

Na água líquida, essas ligações se formam e se desfazem o tempo todo, e as moléculas ficam relativamente próximas. Ao congelar, elas se fixam numa rede hexagonal regular, que deixa espaços vazios entre as moléculas. A estrutura do gelo ocupa mais volume com a mesma massa: menor densidade.

A água líquida é mais densa por volta de 4 °C. Num lago no inverno, a água a 4 °C desce para o fundo e a mais fria sobe. O gelo forma uma tampa na superfície, que isola a água de baixo. Peixes e plantas sobrevivem embaixo dessa camada. É também essa expansão que racha rochas e estradas quando a água entra nas fendas e congela.', 'Cerca de 90% de um iceberg fica submerso, porque o gelo é só um pouco menos denso que a água do mar. A parte visível é mesmo “a ponta do iceberg”.', null, null, 'Ice, Snow, and Glaciers and the Water Cycle', 'ciencia-da-cozinha', 1, 'rascunho'
from public.sources s where s.title = 'Water Science School' and s.author is not distinct from 'Serviço Geológico dos EUA'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'dia-cebola-choro', s.id, 'curiosidade', 'A cebola faz você chorar com uma arma química que ela só monta quando é cortada', 'Dentro das células da cebola, certas substâncias e a enzima que as transforma ficam separadas. Quando a faca rompe as células, elas se misturam e formam um gás irritante que chega aos olhos. As lágrimas são o corpo tentando lavá-lo.', 'Gele a cebola por 15 minutos antes de cortar, use faca bem afiada, que rompe menos células, e corte a raiz por último — ela concentra mais dos compostos irritantes.', 'A cebola absorve enxofre do solo e o armazena em moléculas chamadas sulfóxidos de aminoácidos. Em outra parte da célula fica a enzima aliinase. Enquanto a cebola está inteira, as duas não se encontram.

Ao cortar, a aliinase transforma os sulfóxidos em ácidos sulfênicos. Uma segunda enzima, descoberta por pesquisadores japoneses em 2002, converte esses ácidos num gás volátil chamado sin-propanotial-S-óxido. Ele sobe até os olhos, estimula os nervos da córnea, e o cérebro manda as glândulas lacrimais trabalharem.

É um mecanismo de defesa: animais que mordem a cebola recebem uma dose desagradável. O frio reduz a volatilidade do gás e a velocidade das reações. Faca cega esmaga mais células e libera mais gás. Cortar perto de uma corrente de ar ou exaustor também ajuda.', 'Cebolas cozidas não fazem chorar: o calor destrói as enzimas, e por isso o sabor fica mais doce e suave.', null, null, 'Everyday Mysteries — Why does chopping an onion make you cry?', 'ciencia-da-cozinha', 2, 'rascunho'
from public.sources s where s.title = 'Everyday Mysteries' and s.author is not distinct from 'Biblioteca do Congresso dos EUA'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'dia-micro-ondas', s.id, 'curiosidade', 'O micro-ondas não aquece de dentro para fora: ele faz as moléculas de água girarem bilhões de vezes por segundo', 'O forno emite ondas de cerca de 2,45 GHz. As moléculas de água tentam se alinhar ao campo, que muda de direção bilhões de vezes por segundo. Esse giro constante gera atrito e calor nos primeiros centímetros do alimento; o resto esquenta por condução.', 'Pare na metade do tempo para mexer ou virar o alimento, e deixe descansar um minuto antes de comer. Isso espalha o calor e evita bordas fervendo com centro gelado.', 'As micro-ondas são ondas eletromagnéticas, como a luz e o rádio, mas com frequência própria. A água é uma molécula polar: tem um lado mais positivo e outro mais negativo. Quando o campo elétrico oscila, essas moléculas são puxadas para girar de um lado para outro, e a agitação vira calor.

A radiação penetra apenas alguns centímetros na comida. Por isso pedaços grossos esquentam por fora primeiro e o centro depende da condução, que leva tempo. O prato giratório e as pausas para mexer existem para compensar pontos quentes e frios, causados por ondas que se reforçam em alguns lugares e se cancelam em outros.

A FDA, agência reguladora dos EUA, explica que o alimento aquecido no micro-ondas não fica radioativo: as ondas param assim que o forno desliga. E metal faísca porque concentra cargas nas pontas e bordas, criando pequenos arcos elétricos.', 'Gelo esquenta mal no micro-ondas porque, no sólido, as moléculas de água estão presas e giram pouco. Por isso a função descongelar liga e desliga: espera parte virar líquido.', null, null, 'Microwave Oven Radiation', 'ciencia-da-cozinha', 3, 'rascunho'
from public.sources s where s.title = 'Radiation-Emitting Products' and s.author is not distinct from 'FDA'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();

delete from public.idea_topics where idea_id in ('filo-vida-examinada', 'filo-caverna', 'filo-virtude-habito', 'esto-dicotomia-controle', 'esto-manha-marco-aurelio', 'esto-brevidade-vida', 'psi-taco-bola', 'psi-2-4-6', 'psi-se-entao', 'hist-gutenberg', 'hist-peste-salarios', 'hist-fusos-ferrovias', 'cien-semmelweis', 'cien-eratostenes', 'cien-penicilina', 'mec-alavanca', 'mec-engrenagens', 'mec-roda-atrito', 'car-quatro-tempos', 'car-cambio', 'car-freio-regenerativo', 'din-juros-compostos', 'din-inflacao', 'din-reserva-emergencia', 'neg-alfinetes', 'neg-vantagem-comparativa', 'neg-janela-quebrada', 'com-ethos-pathos-logos', 'com-rogers-parafrasear', 'com-piramide', 'hab-loop', 'hab-66-dias', 'hab-ambiente', 'fe-agostinho-inquieto', 'fe-pascal-quarto', 'fe-eclesiastes-tempo', 'sau-sono-memoria', 'sau-150-minutos', 'sau-caminhar-refeicao', 'nat-oxigenio-oceano', 'nat-polinizadores', 'nat-cores-outono', 'tec-pacotes', 'tec-gps-relatividade', 'tec-chave-publica', 'arte-perspectiva', 'arte-tubo-tinta', 'arte-van-gogh-voz', 'lin-arabe-portugues', 'lin-curva-esquecimento', 'lin-input-compreensivel', 'dia-gelo-flutua', 'dia-cebola-choro', 'dia-micro-ondas');
insert into public.idea_topics (idea_id, topic_slug, position) values
  ('filo-vida-examinada', 'filosofia', 0),
  ('filo-vida-examinada', 'psicologia', 1),
  ('filo-caverna', 'filosofia', 0),
  ('filo-virtude-habito', 'filosofia', 0),
  ('filo-virtude-habito', 'habitos', 1),
  ('esto-dicotomia-controle', 'estoicismo', 0),
  ('esto-dicotomia-controle', 'filosofia', 1),
  ('esto-dicotomia-controle', 'psicologia', 2),
  ('esto-manha-marco-aurelio', 'estoicismo', 0),
  ('esto-manha-marco-aurelio', 'comunicacao', 1),
  ('esto-manha-marco-aurelio', 'habitos', 2),
  ('esto-brevidade-vida', 'estoicismo', 0),
  ('esto-brevidade-vida', 'habitos', 1),
  ('esto-brevidade-vida', 'filosofia', 2),
  ('psi-taco-bola', 'psicologia', 0),
  ('psi-taco-bola', 'dinheiro', 1),
  ('psi-2-4-6', 'psicologia', 0),
  ('psi-2-4-6', 'ciencia', 1),
  ('psi-se-entao', 'psicologia', 0),
  ('psi-se-entao', 'habitos', 1),
  ('hist-gutenberg', 'historia', 0),
  ('hist-gutenberg', 'tecnologia', 1),
  ('hist-peste-salarios', 'historia', 0),
  ('hist-peste-salarios', 'dinheiro', 1),
  ('hist-peste-salarios', 'negocios', 2),
  ('hist-fusos-ferrovias', 'historia', 0),
  ('hist-fusos-ferrovias', 'tecnologia', 1),
  ('hist-fusos-ferrovias', 'curiosidades-do-dia-a-dia', 2),
  ('cien-semmelweis', 'ciencia', 0),
  ('cien-semmelweis', 'historia', 1),
  ('cien-semmelweis', 'saude-do-corpo', 2),
  ('cien-eratostenes', 'ciencia', 0),
  ('cien-eratostenes', 'historia', 1),
  ('cien-penicilina', 'ciencia', 0),
  ('cien-penicilina', 'saude-do-corpo', 1),
  ('cien-penicilina', 'historia', 2),
  ('mec-alavanca', 'mecanica', 0),
  ('mec-alavanca', 'ciencia', 1),
  ('mec-alavanca', 'curiosidades-do-dia-a-dia', 2),
  ('mec-engrenagens', 'mecanica', 0),
  ('mec-engrenagens', 'ciencia', 1),
  ('mec-roda-atrito', 'mecanica', 0),
  ('mec-roda-atrito', 'carros-e-motores', 1),
  ('mec-roda-atrito', 'curiosidades-do-dia-a-dia', 2),
  ('car-quatro-tempos', 'carros-e-motores', 0),
  ('car-quatro-tempos', 'mecanica', 1),
  ('car-cambio', 'carros-e-motores', 0),
  ('car-cambio', 'mecanica', 1),
  ('car-freio-regenerativo', 'carros-e-motores', 0),
  ('car-freio-regenerativo', 'tecnologia', 1),
  ('car-freio-regenerativo', 'mecanica', 2),
  ('din-juros-compostos', 'dinheiro', 0),
  ('din-inflacao', 'dinheiro', 0),
  ('din-inflacao', 'negocios', 1),
  ('din-reserva-emergencia', 'dinheiro', 0),
  ('din-reserva-emergencia', 'habitos', 1),
  ('neg-alfinetes', 'negocios', 0),
  ('neg-alfinetes', 'historia', 1),
  ('neg-alfinetes', 'dinheiro', 2),
  ('neg-vantagem-comparativa', 'negocios', 0),
  ('neg-vantagem-comparativa', 'dinheiro', 1),
  ('neg-janela-quebrada', 'negocios', 0),
  ('neg-janela-quebrada', 'dinheiro', 1),
  ('neg-janela-quebrada', 'filosofia', 2),
  ('com-ethos-pathos-logos', 'comunicacao', 0),
  ('com-ethos-pathos-logos', 'filosofia', 1),
  ('com-ethos-pathos-logos', 'negocios', 2),
  ('com-rogers-parafrasear', 'comunicacao', 0),
  ('com-rogers-parafrasear', 'psicologia', 1),
  ('com-piramide', 'comunicacao', 0),
  ('com-piramide', 'negocios', 1),
  ('hab-loop', 'habitos', 0),
  ('hab-loop', 'psicologia', 1),
  ('hab-66-dias', 'habitos', 0),
  ('hab-66-dias', 'psicologia', 1),
  ('hab-66-dias', 'ciencia', 2),
  ('hab-ambiente', 'habitos', 0),
  ('hab-ambiente', 'psicologia', 1),
  ('fe-agostinho-inquieto', 'fe-e-espiritualidade', 0),
  ('fe-agostinho-inquieto', 'filosofia', 1),
  ('fe-agostinho-inquieto', 'psicologia', 2),
  ('fe-pascal-quarto', 'fe-e-espiritualidade', 0),
  ('fe-pascal-quarto', 'psicologia', 1),
  ('fe-pascal-quarto', 'filosofia', 2),
  ('fe-eclesiastes-tempo', 'fe-e-espiritualidade', 0),
  ('fe-eclesiastes-tempo', 'filosofia', 1),
  ('fe-eclesiastes-tempo', 'habitos', 2),
  ('sau-sono-memoria', 'saude-do-corpo', 0),
  ('sau-sono-memoria', 'ciencia', 1),
  ('sau-sono-memoria', 'habitos', 2),
  ('sau-150-minutos', 'saude-do-corpo', 0),
  ('sau-150-minutos', 'habitos', 1),
  ('sau-caminhar-refeicao', 'saude-do-corpo', 0),
  ('sau-caminhar-refeicao', 'habitos', 1),
  ('sau-caminhar-refeicao', 'ciencia', 2),
  ('nat-oxigenio-oceano', 'natureza', 0),
  ('nat-oxigenio-oceano', 'ciencia', 1),
  ('nat-polinizadores', 'natureza', 0),
  ('nat-polinizadores', 'ciencia', 1),
  ('nat-cores-outono', 'natureza', 0),
  ('nat-cores-outono', 'ciencia', 1),
  ('nat-cores-outono', 'curiosidades-do-dia-a-dia', 2),
  ('tec-pacotes', 'tecnologia', 0),
  ('tec-pacotes', 'historia', 1),
  ('tec-gps-relatividade', 'tecnologia', 0),
  ('tec-gps-relatividade', 'ciencia', 1),
  ('tec-chave-publica', 'tecnologia', 0),
  ('tec-chave-publica', 'historia', 1),
  ('arte-perspectiva', 'arte', 0),
  ('arte-perspectiva', 'historia', 1),
  ('arte-perspectiva', 'ciencia', 2),
  ('arte-tubo-tinta', 'arte', 0),
  ('arte-tubo-tinta', 'historia', 1),
  ('arte-tubo-tinta', 'tecnologia', 2),
  ('arte-van-gogh-voz', 'arte', 0),
  ('arte-van-gogh-voz', 'habitos', 1),
  ('arte-van-gogh-voz', 'psicologia', 2),
  ('lin-arabe-portugues', 'linguas', 0),
  ('lin-arabe-portugues', 'historia', 1),
  ('lin-curva-esquecimento', 'linguas', 0),
  ('lin-curva-esquecimento', 'psicologia', 1),
  ('lin-curva-esquecimento', 'habitos', 2),
  ('lin-input-compreensivel', 'linguas', 0),
  ('lin-input-compreensivel', 'psicologia', 1),
  ('dia-gelo-flutua', 'curiosidades-do-dia-a-dia', 0),
  ('dia-gelo-flutua', 'ciencia', 1),
  ('dia-gelo-flutua', 'natureza', 2),
  ('dia-cebola-choro', 'curiosidades-do-dia-a-dia', 0),
  ('dia-cebola-choro', 'ciencia', 1),
  ('dia-micro-ondas', 'curiosidades-do-dia-a-dia', 0),
  ('dia-micro-ondas', 'tecnologia', 1),
  ('dia-micro-ondas', 'ciencia', 2);

commit;
