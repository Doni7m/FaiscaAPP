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
  ('livro', 'College Physics 2e', 'OpenStax', 'https://openstax.org/books/college-physics-2e/pages/7-2-kinetic-energy-and-the-work-energy-theorem', false),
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
  ('dicionario', 'Dicionário Priberam da Língua Portuguesa', null, 'https://dicionario.priberam.org/voc%C3%AA', false),
  ('livro', 'Memória: uma contribuição à psicologia experimental', 'Hermann Ebbinghaus', 'https://psychclassics.yorku.ca/Ebbinghaus/index.htm', true),
  ('livro', 'Principles and Practice in Second Language Acquisition', 'Stephen Krashen', 'https://www.sdkrashen.com/content/books/principles_and_practice.pdf', false),
  ('guia', 'Water Science School', 'Serviço Geológico dos EUA', 'https://www.usgs.gov/faqs/why-ocean-salty', true),
  ('guia', 'Everyday Mysteries', 'Biblioteca do Congresso dos EUA', 'https://www.loc.gov/everyday-mysteries/agriculture/item/what-makes-popcorn-pop/', true),
  ('guia', 'Radiation-Emitting Products', 'FDA', 'https://www.fda.gov/radiation-emitting-products/resources-you-radiation-emitting-products/microwave-oven-radiation', true),
  ('artigo', 'The spotlight effect in social judgment', 'Thomas Gilovich, Victoria Medvec e Kenneth Savitsky', 'https://doi.org/10.1037/0022-3514.78.2.211', false),
  ('artigo', 'Prospect Theory: An Analysis of Decision under Risk', 'Daniel Kahneman e Amos Tversky', 'https://doi.org/10.2307/1914185', false),
  ('artigo', 'The IKEA effect: When labor leads to love', 'Michael Norton, Daniel Mochon e Dan Ariely', 'https://doi.org/10.1016/j.jcps.2011.08.002', false),
  ('artigo', 'James Lind and scurvy: The first clinical trial in history?', 'The James Lind Library', 'https://www.jameslindlibrary.org/lind-j-1753/', false),
  ('livro', 'On the Mode of Communication of Cholera', 'John Snow', 'https://archive.org/details/b28985266', true),
  ('guia', 'Global Volcanism Program — Tambora', 'Smithsonian Institution', 'https://volcano.si.edu/volcano.cfm?vn=264040', false),
  ('guia', 'NASA Space Place', 'NASA', 'https://spaceplace.nasa.gov/blue-sky/', true),
  ('ensaio', 'Lamentações sobre meu velho roupão', 'Denis Diderot', 'https://fr.wikisource.org/wiki/Regrets_sur_ma_vieille_robe_de_chambre', true),
  ('artigo', 'Judgment under Uncertainty: Heuristics and Biases', 'Amos Tversky e Daniel Kahneman', 'https://doi.org/10.1126/science.185.4157.1124', false),
  ('artigo', 'To do or to have? That is the question', 'Leaf Van Boven e Thomas Gilovich', 'https://doi.org/10.1037/0022-3514.85.6.1193', false),
  ('guia', 'QRcode.com', 'Denso Wave', 'https://www.qrcode.com/en/history/', false),
  ('guia', 'Apple Batteries', 'Apple', 'https://www.apple.com/batteries/maximizing-performance/', false),
  ('artigo', 'When more pain is preferred to less: Adding a better end', 'Daniel Kahneman, Barbara Fredrickson, Charles Schreiber e Donald Redelmeier', 'https://doi.org/10.1111/j.1467-9280.1993.tb00589.x', false),
  ('artigo', 'Attitudinal effects of mere exposure', 'Robert Zajonc', 'https://doi.org/10.1037/h0025848', false),
  ('artigo', 'The effect of a pratfall on increasing interpersonal attractiveness', 'Elliot Aronson, Ben Willerman e Joanne Floyd', 'https://doi.org/10.3758/BF03342263', false),
  ('carta', 'Cartas a Lucílio', 'Sêneca', 'https://en.wikisource.org/wiki/Moral_letters_to_Lucilius/Letter_13', true),
  ('livro', 'Em busca de sentido', 'Viktor Frankl', 'https://www.viktorfrankl.org/', false),
  ('artigo', 'Counting blessings versus burdens', 'Robert Emmons e Michael McCullough', 'https://doi.org/10.1037/0022-3514.84.2.377', false),
  ('livro', 'Regra de São Bento', 'Bento de Núrsia', 'https://www.gutenberg.org/ebooks/50040', true),
  ('artigo', 'Mona Lisa — Portrait of Lisa Gherardini', 'Museu do Louvre', 'https://collections.louvre.fr/en/ark:/53355/cl010062370', false),
  ('artigo', 'Pigments through the Ages — Ultramarine', 'WebExhibits', 'https://www.webexhibits.org/pigments/indiv/overview/ultramarine.html', false),
  ('poema', 'Rime (sonetos)', 'Michelangelo Buonarroti', 'https://www.museivaticani.va/content/museivaticani/en/collezioni/musei/cappella-sistina/volta.html', true),
  ('dicionario', 'Dicionário Houaiss da Língua Portuguesa', 'Instituto Antônio Houaiss', 'https://houaiss.uol.com.br/', false),
  ('livro', 'OK: The Improbable Story of America''s Greatest Word', 'Allan Metcalf', 'https://global.oup.com/academic/product/ok-9780199892532', false),
  ('artigo', 'The foreign-language effect: Thinking in a foreign tongue reduces decision biases', 'Boaz Keysar, Sayuri Hayakawa e Sun Gyu An', 'https://doi.org/10.1177/0956797611432178', false),
  ('guia', 'Beginner''s Guide to Aeronautics', 'NASA Glenn Research Center', 'https://www.grc.nasa.gov/www/k-12/airplane/wrong1.html', true),
  ('guia', 'Pneus e segurança', 'Inmetro', 'https://www.gov.br/inmetro/pt-br', false),
  ('guia', 'Consumer Updates', 'FDA', 'https://www.fda.gov/consumers/consumer-updates/spilling-beans-how-much-caffeine-too-much', true),
  ('relatorio', 'Dietary Reference Intakes for Water', 'National Academies of Sciences', 'https://doi.org/10.17226/10925', false),
  ('artigo', 'How Breath-Control Can Change Your Life: A Systematic Review on Psycho-Physiological Correlates of Slow Breathing', 'Andrea Zaccaro et al.', 'https://doi.org/10.3389/fnhum.2018.00353', false),
  ('livro', 'Vidas paralelas — Teseu', 'Plutarco', 'https://www.gutenberg.org/ebooks/674', true),
  ('enciclopedia', 'Stanford Encyclopedia of Philosophy', null, 'https://plato.stanford.edu/entries/ockham/', false),
  ('livro', 'Os problemas da filosofia', 'Bertrand Russell', 'https://www.gutenberg.org/ebooks/5827', true),
  ('artigo', 'Parkinson''s Law', 'Cyril Northcote Parkinson', 'https://www.economist.com/news/1955/11/19/parkinsons-law', false),
  ('artigo', 'Promotions and the Peter Principle', 'Alan Benson, Danielle Li e Kelly Shue', 'https://doi.org/10.1093/qje/qjz022', false),
  ('artigo', 'Of Rats, Rice, and Race: The Great Hanoi Rat Massacre', 'Michael G. Vann', 'https://doi.org/10.1353/fch.2003.0027', false),
  ('guia', 'Smithsonian Ocean', 'Smithsonian Institution', 'https://ocean.si.edu/ocean-life/invertebrates/octopus', false),
  ('artigo', 'Tardigrades survive exposure to space in low Earth orbit', 'K. Ingemar Jönsson et al.', 'https://doi.org/10.1016/j.cub.2008.06.048', false),
  ('artigo', 'Shaping of Hooks in New Caledonian Crows', 'Alex Weir, Jackie Chappell e Alex Kacelnik', 'https://doi.org/10.1126/science.1073433', false),
  ('livro', 'A arte de fazer acontecer (Getting Things Done)', 'David Allen', 'https://gettingthingsdone.com/', false),
  ('artigo', 'Multitasking: Switching costs', 'American Psychological Association', 'https://www.apa.org/topics/research/multitasking', false),
  ('livro', 'The Pomodoro Technique', 'Francesco Cirillo', 'https://www.pomodorotechnique.com/', false),
  ('artigo', 'Revised Estimates for the Number of Human and Bacteria Cells in the Body', 'Ron Sender, Shai Fuchs e Ron Milo', 'https://doi.org/10.1371/journal.pbio.1002533', false),
  ('guia', 'NASA Science — Stars', 'NASA', 'https://science.nasa.gov/universe/stars/', true),
  ('livro', 'Chemistry 2e', 'OpenStax', 'https://openstax.org/books/chemistry-2e/pages/2-2-evolution-of-atomic-theory', false),
  ('livro', 'On Food and Cooking', 'Harold McGee', 'https://www.simonandschuster.com/books/On-Food-and-Cooking/Harold-McGee/9780684800011', false),
  ('documento', 'Tratado de Tordesilhas', 'Wikisource', 'https://pt.wikisource.org/wiki/Tratado_de_Tordesilhas', true),
  ('livro', 'A Revolta da Vacina: mentes insanas em corpos rebeldes', 'Nicolau Sevcenko', null, false),
  ('documento', 'Constituição da República dos Estados Unidos do Brasil (1891)', 'Planalto — Presidência da República', 'https://www.planalto.gov.br/ccivil_03/constituicao/constituicao91.htm', true),
  ('livro', 'Autobiografia', 'Benjamin Franklin', 'https://www.gutenberg.org/ebooks/20203', true),
  ('guia', 'Silent Messages — A Wealth of Information About Nonverbal Communication', 'Albert Mehrabian', 'https://www.kaaj.com/psych/smorder.html', false),
  ('livro', 'Ideias que colam (Made to Stick)', 'Chip Heath e Dan Heath', 'https://heathbrothers.com/books/made-to-stick/', false),
  ('guia', 'NASA Science', 'NASA', 'https://science.nasa.gov/exoplanets/what-is-a-light-year/', true),
  ('guia', 'International Space Station', 'NASA', 'https://www.nasa.gov/international-space-station/space-station-facts-and-figures/', true),
  ('guia', 'Voyager', 'NASA Jet Propulsion Laboratory', 'https://science.nasa.gov/mission/voyager/', true),
  ('artigo', 'The psychology of sunk cost', 'Hal Arkes e Catherine Blumer', 'https://doi.org/10.1016/0749-5978(85)90049-4', false),
  ('livro', 'Previsivelmente irracional', 'Dan Ariely', 'https://danariely.com/books/predictably-irrational/', false),
  ('artigo', 'Mental accounting matters', 'Richard Thaler', 'https://doi.org/10.1002/(SICI)1099-0771(199909)12:3%3C183::AID-BDM318%3E3.0.CO;2-F', false),
  ('guia', 'National Institute of General Medical Sciences', 'NIH', 'https://www.nigms.nih.gov/education/fact-sheets/Pages/circadian-rhythms.aspx', true),
  ('relatorio', 'Crew Factors in Flight Operations IX: Effects of Planned Cockpit Rest on Crew Performance and Alertness in Long-Haul Operations', 'Mark Rosekind et al. (NASA)', 'https://ntrs.nasa.gov/citations/19950006379', true),
  ('guia', 'Sleep Foundation', 'Sleep Foundation', 'https://www.sleepfoundation.org/bedroom-environment/best-temperature-for-sleep', false),
  ('guia', 'Programa Nacional de Conservação de Energia Elétrica', 'Procel', 'https://www.procelinfo.com.br/', false),
  ('artigo', 'Revisiting the Marshmallow Test', 'Tyler Watts, Greg Duncan e Haonan Quan', 'https://doi.org/10.1177/0956797618761661', false),
  ('artigo', 'Placebos without Deception: A Randomized Controlled Trial in Irritable Bowel Syndrome', 'Ted Kaptchuk et al.', 'https://doi.org/10.1371/journal.pone.0015591', false),
  ('artigo', 'Unskilled and unaware of it', 'Justin Kruger e David Dunning', 'https://doi.org/10.1037/0022-3514.77.6.1121', false),
  ('guia', 'NASA Earth Observatory', 'NASA', 'https://earthobservatory.nasa.gov/images/5045/great-wall-of-china', true),
  ('artigo', 'Did Vikings really wear horned helmets?', 'Encyclopaedia Britannica', 'https://www.britannica.com/story/did-vikings-really-wear-horned-helmets', false),
  ('artigo', 'Was Napoleon Short?', 'Encyclopaedia Britannica', 'https://www.britannica.com/story/was-napoleon-short', false),
  ('artigo', 'Karl von Frisch — Nobel Lecture', 'Nobel Prize', 'https://www.nobelprize.org/prizes/medicine/1973/frisch/lecture/', false),
  ('artigo', 'Bottlenose dolphins can use learned vocal labels to address each other', 'Stephanie King e Vincent Janik', 'https://doi.org/10.1073/pnas.1304459110', false),
  ('artigo', 'Infrasonic calls of the Asian elephant', 'Katharine Payne, William Langbauer e Elizabeth Thomas', 'https://doi.org/10.1007/BF00300007', false),
  ('artigo', 'Computing Machinery and Intelligence', 'Alan Turing', 'https://doi.org/10.1093/mind/LIX.236.433', false),
  ('artigo', 'Cramming more components onto integrated circuits', 'Gordon Moore', 'https://doi.org/10.1109/JPROC.1998.658762', false),
  ('documento', 'Log Book With Computer Bug', 'Smithsonian National Museum of American History', 'https://americanhistory.si.edu/collections/object/nmah_334663', false),
  ('artigo', 'Anatomically distinct dopamine release during anticipation and experience of peak emotion to music', 'Valorie Salimpoor et al.', 'https://doi.org/10.1038/nn.2726', false),
  ('artigo', 'Dissecting an earworm: Melodic features and song popularity predict involuntary musical imagery', 'Kelly Jakubowski et al.', 'https://doi.org/10.1037/aca0000090', false),
  ('artigo', 'Mozart effect–Shmozart effect: A meta-analysis', 'Jakob Pietschnig, Martin Voracek e Anton Formann', 'https://doi.org/10.1016/j.intell.2010.03.001', false),
  ('artigo', 'Orelhão: projeto e história do telefone público brasileiro', 'Chu Ming Silveira', null, false),
  ('artigo', 'Salt and salary: were Roman soldiers paid in salt?', 'Peter Gainsford', 'https://kiwihellenist.blogspot.com/2017/01/salt-and-salary.html', false),
  ('carta', 'Carta a Meneceu (em Vidas dos filósofos ilustres, livro X)', 'Epicuro', 'https://www.gutenberg.org/ebooks/57342', true),
  ('livro', 'Vidas paralelas — Alexandre', 'Plutarco', 'https://www.gutenberg.org/ebooks/674', true),
  ('livro', 'Ensaios', 'Michel de Montaigne', 'https://www.gutenberg.org/ebooks/3600', true),
  ('livro', 'An Inquiry into the Causes and Effects of the Variolae Vaccinae', 'Edward Jenner', 'https://www.gutenberg.org/ebooks/29414', true),
  ('guia', 'Smallpox', 'Organização Mundial da Saúde', 'https://www.who.int/health-topics/smallpox', false),
  ('guia', 'The Discovery and Early Development of Insulin', 'University of Toronto Libraries', 'https://insulin.library.utoronto.ca/', false),
  ('artigo', 'Kodak''s First Digital Moment', 'The New York Times (Lens)', 'https://archive.nytimes.com/lens.blogs.nytimes.com/2015/08/12/kodaks-first-digital-moment/', false),
  ('guia', 'Toyota Production System', 'Toyota Motor Corporation', 'https://global.toyota/en/company/vision-and-philosophy/production-system/', false),
  ('guia', 'The story of Velcro', 'Velcro Companies', 'https://www.velcro.com/original-thinking/', false),
  ('artigo', 'Benefits of zebra stripes: Behaviour of tabanid flies around zebras and horses', 'Tim Caro et al.', 'https://doi.org/10.1371/journal.pone.0210831', false),
  ('guia', 'San Diego Zoo Wildlife Alliance — Flamingo', 'San Diego Zoo', 'https://animals.sandiegozoo.org/animals/flamingo', false),
  ('artigo', 'Photonic crystals cause active colour change in chameleons', 'Jérémie Teyssier et al.', 'https://doi.org/10.1038/ncomms7368', false),
  ('guia', 'Digital Identity Guidelines: Authentication and Lifecycle Management', 'NIST', 'https://pages.nist.gov/800-63-4/sp800-63b.html', true),
  ('artigo', 'New research: How effective is basic account hygiene at preventing hijacking', 'Google Security Blog', 'https://security.googleblog.com/2019/05/new-research-how-effective-is-basic.html', false),
  ('guia', 'Cartilha de Segurança para Internet', 'CERT.br', 'https://cartilha.cert.br/fasciculos/#golpes', false),
  ('artigo', 'The Fresh Start Effect: Temporal Landmarks Motivate Aspirational Behavior', 'Hengchen Dai, Katherine Milkman e Jason Riis', 'https://doi.org/10.1287/mnsc.2014.1901', false),
  ('artigo', 'Holding the Hunger Games Hostage at the Gym: An Evaluation of Temptation Bundling', 'Katherine Milkman, Julia Minson e Kevin Volpp', 'https://doi.org/10.1287/mnsc.2013.1784', false),
  ('artigo', 'Save More Tomorrow: Using Behavioral Economics to Increase Employee Saving', 'Richard Thaler e Shlomo Benartzi', 'https://doi.org/10.1086/380085', false),
  ('guia', 'Programa Brasileiro de Etiquetagem Veicular', 'Inmetro', 'https://www.gov.br/inmetro/pt-br/assuntos/avaliacao-da-conformidade/programa-brasileiro-de-etiquetagem/tabelas-de-eficiencia-energetica/veiculos-automotivos-pbe-veicular', false),
  ('guia', 'Fuel Economy — Advanced Technologies', 'Departamento de Energia dos EUA', 'https://www.fueleconomy.gov/feg/tech_engine_more.shtml', true),
  ('artigo', 'Opinions and Social Pressure', 'Solomon Asch', 'https://doi.org/10.1038/scientificamerican1155-31', false),
  ('artigo', 'Bystander intervention in emergencies: Diffusion of responsibility', 'John Darley e Bibb Latané', 'https://doi.org/10.1037/h0025589', false),
  ('artigo', 'Pygmalion in the classroom', 'Robert Rosenthal e Lenore Jacobson', 'https://doi.org/10.1007/BF02322211', false),
  ('relatorio', 'O futuro climático da Amazônia', 'Antonio Donato Nobre', null, false),
  ('guia', 'Instituto do Patrimônio Histórico e Artístico Nacional', 'Iphan', 'https://www.gov.br/iphan/pt-br', false),
  ('guia', 'Pantanal Conservation Area', 'Unesco World Heritage Centre', 'https://whc.unesco.org/en/list/999/', false),
  ('livro', 'Memórias póstumas de Brás Cubas', 'Machado de Assis', 'https://www.gutenberg.org/ebooks/54829', true),
  ('livro', 'Dom Quixote de la Mancha', 'Miguel de Cervantes', 'https://www.gutenberg.org/ebooks/996', true),
  ('guia', 'World Book and Copyright Day', 'Unesco', 'https://www.unesco.org/en/days/world-book-and-copyright', false),
  ('guia', 'Taxa Selic', 'Banco Central do Brasil', 'https://www.bcb.gov.br/controleinflacao/taxaselic', false),
  ('guia', 'Real — a moeda brasileira', 'Banco Central do Brasil', 'https://www.bcb.gov.br/cedulasemoedas/historiamoeda', false),
  ('documento', 'Lei nº 14.690, de 3 de outubro de 2023', 'Planalto — Presidência da República', 'https://www.planalto.gov.br/ccivil_03/_ato2023-2026/2023/lei/l14690.htm', true),
  ('livro', 'Bíblia — Salmos', null, 'https://www.gutenberg.org/ebooks/10', true),
  ('livro', 'Bíblia — Êxodo', null, 'https://www.gutenberg.org/ebooks/10', true),
  ('artigo', 'Meditation Programs for Psychological Stress and Well-being: A Systematic Review and Meta-analysis', 'Madhav Goyal et al.', 'https://doi.org/10.1001/jamainternmed.2013.13018', false),
  ('livro', 'Introduction to Probability', 'Charles Grinstead e J. Laurie Snell', 'https://math.dartmouth.edu/~prob/prob/prob.pdf', false),
  ('artigo', 'A Problem in Probability (letter to the editor)', 'Steve Selvin', 'https://doi.org/10.1080/00031305.1975.10479121', false),
  ('artigo', 'The Law of Anomalous Numbers', 'Frank Benford', 'https://www.jstor.org/stable/984802', false),
  ('livro', 'Freefall: From 41,000 Feet to Zero', 'William Hoffer e Marilyn Mona Hoffer', null, false),
  ('artigo', 'Fatigue failure of the de Havilland Comet I', 'P. A. Withey', 'https://doi.org/10.1016/S1350-6307(97)00005-8', false),
  ('guia', 'Earth Atmosphere Model', 'NASA Glenn Research Center', 'https://www.grc.nasa.gov/www/k-12/airplane/atmos.html', true),
  ('artigo', 'Ophthalmology and Art: Simulation of Monet''s Cataracts and Degas'' Retinal Disease', 'Michael Marmor', 'https://doi.org/10.1001/archopht.124.12.1764', false),
  ('artigo', 'Was El Greco Astigmatic?', 'Stuart Anstis', 'https://doi.org/10.1162/00240940252940612', false),
  ('artigo', 'Daily steps and all-cause mortality: a meta-analysis of 15 international cohorts', 'Amanda Paluch et al.', 'https://doi.org/10.1016/S2468-2667(21)00302-9', false),
  ('artigo', 'Prognostic value of grip strength: findings from the Prospective Urban Rural Epidemiology (PURE) study', 'Darryl Leong et al.', 'https://doi.org/10.1016/S0140-6736(14)62000-6', false),
  ('artigo', 'Effect of exercise for depression: systematic review and network meta-analysis of randomised controlled trials', 'Michael Noetel et al.', 'https://doi.org/10.1136/bmj-2023-075847', false),
  ('livro', 'Courage Under Fire: Testing Epictetus''s Doctrines in a Laboratory of Human Behavior', 'James Stockdale', null, false),
  ('livro', 'Manual (Enchiridion)', 'Epicteto', 'https://www.gutenberg.org/ebooks/45109', true),
  ('artigo', 'Cross-language speech perception: Evidence for perceptual reorganization during the first year of life', 'Janet Werker e Richard Tees', 'https://doi.org/10.1016/S0163-6383(84)80022-3', false),
  ('artigo', 'Foreign-language experience in infancy: Effects of short-term exposure and social interaction on phonetic learning', 'Patricia Kuhl, Feng-Ming Tsao e Huei-Mei Liu', 'https://doi.org/10.1073/pnas.1532872100', false),
  ('artigo', 'Beyond the 30-Million-Word Gap: Children''s Conversational Exposure Is Associated With Language-Related Brain Function', 'Rachel Romeo et al.', 'https://doi.org/10.1177/0956797617742725', false),
  ('artigo', 'Experience teaches plants to learn faster and forget slower in environments where it matters', 'Monica Gagliano et al.', 'https://doi.org/10.1007/s00442-013-2873-7', false),
  ('artigo', 'Circadian regulation of sunflower heliotropism, floral orientation, and pollinator visits', 'Hagop Atamian et al.', 'https://doi.org/10.1126/science.aaf9793', false),
  ('artigo', 'Plants respond to leaf vibrations caused by insect herbivore chewing', 'Heidi Appel e Rex Cocroft', 'https://doi.org/10.1007/s00442-014-2995-6', false),
  ('livro', 'My Airships', 'Alberto Santos-Dumont', 'https://www.gutenberg.org/ebooks/42344', true),
  ('documento', 'Wireless telephone — US Patent 775,337', 'Roberto Landell de Moura', 'https://patents.google.com/patent/US775337A/en', true),
  ('guia', 'Urna eletrônica', 'Tribunal Superior Eleitoral', 'https://www.tse.jus.br/', false),
  ('artigo', 'Loss of recent memory after bilateral hippocampal lesions', 'William Scoville e Brenda Milner', 'https://doi.org/10.1136/jnnp.20.1.11', false),
  ('artigo', 'Navigation-related structural change in the hippocampi of taxi drivers', 'Eleanor Maguire et al.', 'https://doi.org/10.1073/pnas.070039597', false),
  ('artigo', 'Test-Enhanced Learning: Taking Memory Tests Improves Long-Term Retention', 'Henry Roediger e Jeffrey Karpicke', 'https://doi.org/10.1111/j.1467-9280.2006.01693.x', false),
  ('artigo', 'Abraham Wald''s Work on Aircraft Survivability', 'Marc Mangel e Francisco Samaniego', 'https://doi.org/10.1080/01621459.1984.10478038', false),
  ('artigo', 'Sex Bias in Graduate Admissions: Data from Berkeley', 'Peter Bickel, Eugene Hammel e J. William O''Connell', 'https://doi.org/10.1126/science.187.4175.398', false),
  ('livro', 'Notes on Matters Affecting the Health, Efficiency, and Hospital Administration of the British Army', 'Florence Nightingale', null, true),
  ('artigo', 'The mindlessness of ostensibly thoughtful action: The role of “placebic” information in interpersonal interaction', 'Ellen Langer, Arthur Blank e Benzion Chanowitz', 'https://doi.org/10.1037/0022-3514.36.6.635', false),
  ('artigo', 'Compliance without pressure: The foot-in-the-door technique', 'Jonathan Freedman e Scott Fraser', 'https://doi.org/10.1037/h0023552', false),
  ('artigo', 'Reciprocal concessions procedure for inducing compliance: The door-in-the-face technique', 'Robert Cialdini et al.', 'https://doi.org/10.1037/h0076284', false),
  ('artigo', '“From Jerusalem to Jericho”: A study of situational and dispositional variables in helping behavior', 'John Darley e Daniel Batson', 'https://doi.org/10.1037/h0034449', false),
  ('livro', 'Analectos', 'Confúcio', 'https://www.gutenberg.org/ebooks/3330', true),
  ('artigo', 'Spending Money on Others Promotes Happiness', 'Elizabeth Dunn, Lara Aknin e Michael Norton', 'https://doi.org/10.1126/science.1150952', false),
  ('livro', 'The Island of Stone Money: Uap of the Carolines', 'William Henry Furness III', 'https://www.gutenberg.org/ebooks/72830', true),
  ('livro', 'The Travels of Marco Polo — Volume 1', 'Marco Polo (trad. Henry Yule)', 'https://www.gutenberg.org/ebooks/10636', true),
  ('guia', 'Pix', 'Banco Central do Brasil', 'https://www.bcb.gov.br/estabilidadefinanceira/pix', false),
  ('artigo', 'Regularly occurring periods of eye motility, and concomitant phenomena, during sleep', 'Eugene Aserinsky e Nathaniel Kleitman', 'https://doi.org/10.1126/science.118.3062.273', false),
  ('artigo', 'Sleep Drives Metabolite Clearance from the Adult Brain', 'Lulu Xie et al.', 'https://doi.org/10.1126/science.1241224', false),
  ('artigo', 'Moderate sleep deprivation produces impairments in cognitive and motor performance equivalent to legally prescribed levels of alcohol intoxication', 'Ann Williamson e Anne-Marie Feyer', 'https://doi.org/10.1136/oem.57.10.649', false),
  ('artigo', 'Resonance, Tacoma Narrows bridge failure, and undergraduate physics textbooks', 'K. Yusuf Billah e Robert Scanlan', 'https://doi.org/10.1119/1.16590', false),
  ('artigo', 'The Stabilisation of the Leaning Tower of Pisa', 'John Burland, Michele Jamiolkowski e Carlo Viggiani', 'https://doi.org/10.3208/sandf.43.5_63', false),
  ('artigo', 'The Honeycomb Conjecture', 'Thomas Hales', 'https://doi.org/10.1007/s004540010071', false),
  ('artigo', 'Novel Fibonacci and non-Fibonacci structure in the sunflower: results of a citizen science experiment', 'Jonathan Swinton et al.', 'https://doi.org/10.1098/rsos.160091', false),
  ('artigo', 'How Long Is the Coast of Britain? Statistical Self-Similarity and Fractional Dimension', 'Benoit Mandelbrot', 'https://doi.org/10.1126/science.156.3775.636', false),
  ('artigo', 'The Duchenne smile: Emotional expression and brain physiology II', 'Paul Ekman, Richard Davidson e Wallace Friesen', 'https://doi.org/10.1037/0022-3514.58.2.342', false),
  ('artigo', 'Registered Replication Report: Strack, Martin, & Stepper (1988)', 'Eric-Jan Wagenmakers et al.', 'https://doi.org/10.1177/1745691616674458', false),
  ('artigo', 'Assessing the Robustness of Power Posing: No Effect on Hormones and Risk Tolerance in a Large Sample of Men and Women', 'Eva Ranehill et al.', 'https://doi.org/10.1177/0956797614553946', false),
  ('relatorio', 'The Eruption of Krakatoa and Subsequent Phenomena', 'Royal Society (Krakatoa Committee)', null, true),
  ('livro', 'Die Entstehung der Kontinente und Ozeane', 'Alfred Wegener', 'https://www.gutenberg.org/ebooks/45460', true),
  ('livro', 'Cândido, ou o otimismo', 'Voltaire', 'https://www.gutenberg.org/ebooks/19942', true),
  ('artigo', 'Does knuckle cracking lead to arthritis of the fingers?', 'Donald Unger', 'https://doi.org/10.1002/1529-0131(199805)41:5<949::AID-ART36>3.0.CO;2-3', false),
  ('artigo', 'The Effect of Sugar on Behavior or Cognition in Children: A Meta-analysis', 'Mark Wolraich, David Wilson e J. Wade White', 'https://doi.org/10.1001/jama.1995.03530200053037', false),
  ('artigo', 'Do People Only Use 10 Percent of Their Brains?', 'Robynne Boyd (Scientific American)', 'https://www.scientificamerican.com/article/do-people-only-use-10-percent-of-their-brains/', false),
  ('livro', 'Life of St. Francis of Assisi (com o Cântico das Criaturas)', 'Paul Sabatier', 'https://www.gutenberg.org/ebooks/18787', true),
  ('livro', 'Poesias — Nada te turbe', 'Teresa d''Ávila', null, true),
  ('livro', 'Noite escura (poema e comentário)', 'João da Cruz', null, true),
  ('artigo', 'When choice is demotivating: Can one desire too much of a good thing?', 'Sheena Iyengar e Mark Lepper', 'https://doi.org/10.1037/0022-3514.79.6.995', false),
  ('artigo', 'Penny Wise and Pound Foolish: The Left-Digit Effect in Price Cognition', 'Manoj Thomas e Vicki Morwitz', 'https://doi.org/10.1086/429600', false),
  ('artigo', 'Using Background Music to Affect the Behavior of Supermarket Shoppers', 'Ronald Milliman', 'https://doi.org/10.1177/002224298204600313', false),
  ('documento', 'Classifying apparatus and method — US Patent 2,612,994', 'Norman Joseph Woodland e Bernard Silver', 'https://patents.google.com/patent/US2612994A/en', true),
  ('documento', 'Separable fastener — US Patent 1,219,881', 'Gideon Sundback', 'https://patents.google.com/patent/US1219881A/en', true),
  ('documento', 'Acrylate copolymer microspheres — US Patent 3,691,140', 'Spencer Silver', 'https://patents.google.com/patent/US3691140A/en', true),
  ('livro', 'Dua Libro de l'' Lingvo Internacia', 'Ludwik Zamenhof', 'https://www.gutenberg.org/ebooks/20006', true),
  ('documento', 'Lei nº 10.436, de 24 de abril de 2002', 'Planalto — Presidência da República', 'https://www.planalto.gov.br/ccivil_03/leis/2002/l10436.htm', true),
  ('artigo', 'Children Creating Language: How Nicaraguan Sign Language Acquired a Spatial Grammar', 'Ann Senghas e Marie Coppola', 'https://doi.org/10.1111/1467-9280.00359', false),
  ('artigo', 'A Dive to Challenger Deep', 'Richard Lutz e Paul Falkowski', 'https://doi.org/10.1126/science.1222641', false),
  ('artigo', 'Quantification of bioluminescence from the surface to the deep sea demonstrates its predominance as an ecological trait', 'Séverine Martini e Steven Haddock', 'https://doi.org/10.1038/srep45750', false),
  ('artigo', 'Extreme bradycardia and tachycardia in the world''s largest animal', 'Jeremy Goldbogen et al.', 'https://doi.org/10.1073/pnas.1914273116', false),
  ('livro', 'Tao Te Ching', 'Lao-Tsé (trad. James Legge)', 'https://www.gutenberg.org/ebooks/216', true),
  ('livro', 'Chuang Tzu: Mystic, Moralist, and Social Reformer', 'Zhuangzi (trad. Herbert Giles)', 'https://www.gutenberg.org/ebooks/59709', true),
  ('livro', 'Sallatha Sutta: The Arrow', 'Cânone Páli (trad. Thanissaro Bhikkhu)', 'https://www.accesstoinsight.org/tipitaka/sn/sn36/sn36.006.than.html', false),
  ('artigo', 'The Domestication of Social Cognition in Dogs', 'Brian Hare et al.', 'https://doi.org/10.1126/science.1072702', false),
  ('artigo', 'Oxytocin-gaze positive loop and the coevolution of human-dog bonds', 'Miho Nagasawa et al.', 'https://doi.org/10.1126/science.1261022', false),
  ('artigo', 'Domestic cats (Felis catus) discriminate their names from other words', 'Atsuko Saito et al.', 'https://doi.org/10.1038/s41598-019-40616-4', false),
  ('livro', 'The Red Sea Scrolls: How Ancient Papyri Reveal the Secrets of the Pyramids', 'Pierre Tallet e Mark Lehner', null, false),
  ('artigo', 'Hot mixing: Mechanistic insights into the durability of ancient Roman concrete', 'Linda Seymour et al.', 'https://doi.org/10.1126/sciadv.add1602', false),
  ('livro', 'Os dez livros de arquitetura', 'Vitrúvio', 'https://www.gutenberg.org/ebooks/20239', true),
  ('artigo', 'Yawning as a Stereotyped Action Pattern and Releasing Stimulus', 'Robert Provine', 'https://doi.org/10.1111/j.1439-0310.1986.tb00611.x', false),
  ('artigo', 'A phylogenetic hypothesis for the origin of hiccough', 'Christian Straus et al.', 'https://doi.org/10.1002/bies.10224', false),
  ('artigo', 'Photic sneeze reflex', 'Keeton (Neurology)', 'https://doi.org/10.1212/wnl.45.7.1422', false),
  ('livro', 'The Natural History of Pliny, Volume 2', 'Plínio, o Velho (trad. John Bostock e H. T. Riley)', 'https://www.gutenberg.org/ebooks/60230', true),
  ('artigo', 'On the discovery and history of Prussian blue', 'Alexander Kraft', 'https://doi.org/10.70359/bhc2008v033p061', false),
  ('artigo', 'Arsenic in Napoleon''s wallpaper', 'David Jones e Kenneth Ledingham', 'https://doi.org/10.1038/299626a0', false),
  ('artigo', 'Insensibility during Surgical Operations Produced by Inhalation', 'Henry Jacob Bigelow', 'https://doi.org/10.1056/NEJM184611180351601', true),
  ('artigo', 'On a New Kind of Rays', 'Wilhelm Röntgen (trad. Arthur Stanton)', 'https://doi.org/10.1038/053274b0', true),
  ('livro', 'Observations on M. Laennec''s method of forming a diagnosis of the diseases of the chest by means of the stethoscope', 'John Forbes (sobre a obra de René Laennec)', 'https://www.gutenberg.org/ebooks/74999', true),
  ('livro', 'Eureka: A Prose Poem', 'Edgar Allan Poe', 'https://www.gutenberg.org/ebooks/32037', true),
  ('documento', 'Carta Régia de 28 de janeiro de 1808', 'Príncipe regente dom João', null, true),
  ('documento', 'Lei nº 3.353, de 13 de maio de 1888 (Lei Áurea)', 'Império do Brasil', 'https://www.planalto.gov.br/ccivil_03/leis/lim/lim3353.htm', true),
  ('documento', 'Lei nº 11.756, de 23 de julho de 2008 (anistia a João Cândido)', 'Planalto — Presidência da República', 'https://www.planalto.gov.br/ccivil_03/_ato2007-2010/2008/lei/l11756.htm', true),
  ('artigo', 'The illusion of transparency: Biased assessments of others'' ability to read one''s emotional states', 'Thomas Gilovich, Kenneth Savitsky e Victoria Medvec', 'https://doi.org/10.1037/0022-3514.75.2.332', false),
  ('artigo', 'The Bias Blind Spot: Perceptions of Bias in Self Versus Others', 'Emily Pronin, Daniel Lin e Lee Ross', 'https://doi.org/10.1177/0146167202286008', false),
  ('artigo', 'The “false consensus effect”: An egocentric bias in social perception and attribution processes', 'Lee Ross, David Greene e Pamela House', 'https://doi.org/10.1016/0022-1031(77)90049-X', false),
  ('artigo', 'A determination of the deflection of light by the sun''s gravitational field, from observations made at the total eclipse of May 29, 1919', 'Frank Dyson, Arthur Eddington e Charles Davidson', 'https://doi.org/10.1098/rsta.1920.0009', true),
  ('guia', 'Pluto', 'NASA Science', 'https://science.nasa.gov/dwarf-planets/pluto/', true),
  ('guia', '1P/Halley', 'NASA Science', 'https://science.nasa.gov/solar-system/comets/1p-halley/', true),
  ('guia', 'Compound Interest Calculator', 'Investor.gov (SEC)', 'https://www.investor.gov/financial-tools-calculators/calculators/compound-interest-calculator', true),
  ('guia', 'Calculadora do Cidadão', 'Banco Central do Brasil', 'https://www3.bcb.gov.br/CALCIDADAO/', false),
  ('documento', 'Lei nº 13.455, de 26 de junho de 2017', 'Planalto — Presidência da República', 'https://www.planalto.gov.br/ccivil_03/_ato2015-2018/2017/lei/l13455.htm', true),
  ('documento', 'Safety belt — US Patent 3,043,625', 'Nils Bohlin', 'https://patents.google.com/patent/US3043625A/en', true),
  ('documento', 'Lei nº 11.910, de 18 de março de 2009', 'Planalto — Presidência da República', 'https://www.planalto.gov.br/ccivil_03/_ato2007-2010/2009/lei/l11910.htm', true),
  ('guia', 'How Do All-Electric Cars Work?', 'Alternative Fuels Data Center (Departamento de Energia dos EUA)', 'https://afdc.energy.gov/vehicles/how-do-all-electric-cars-work', true),
  ('livro', 'Vidas e doutrinas dos filósofos ilustres', 'Diógenes Laércio', 'https://www.gutenberg.org/ebooks/57342', true),
  ('livro', 'Minor Dialogues (Of Anger)', 'Sêneca (trad. Aubrey Stewart)', 'https://www.gutenberg.org/ebooks/64576', true),
  ('artigo', 'Does monitoring goal progress promote goal attainment? A meta-analysis of the experimental evidence', 'Benjamin Harkin et al.', 'https://doi.org/10.1037/bul0000025', false),
  ('artigo', 'Motivating voter turnout by invoking the self', 'Christopher Bryan, Gregory Walton, Todd Rogers e Carol Dweck', 'https://doi.org/10.1073/pnas.1103343108', false),
  ('artigo', 'Put Your Money Where Your Butt Is: A Commitment Contract for Smoking Cessation', 'Xavier Giné, Dean Karlan e Jonathan Zinman', 'https://doi.org/10.1257/app.2.4.213', false),
  ('artigo', 'First offers as anchors: The role of perspective-taking and negotiator focus', 'Adam Galinsky e Thomas Mussweiler', 'https://doi.org/10.1037/0022-3514.81.4.657', false),
  ('artigo', 'Precise offers are potent anchors: Conciliatory counteroffers and attributions of knowledge in negotiations', 'Malia Mason et al.', 'https://doi.org/10.1016/j.jesp.2013.02.012', false),
  ('livro', 'Getting to Yes: Negotiating Agreement Without Giving In', 'Roger Fisher e William Ury', null, false),
  ('artigo', 'Bilingualism as a protection against the onset of symptoms of dementia', 'Ellen Bialystok, Fergus Craik e Morris Freedman', 'https://doi.org/10.1016/j.neuropsychologia.2006.10.009', false),
  ('artigo', 'Number as a cognitive technology: Evidence from Pirahã language and cognition', 'Michael Frank et al.', 'https://doi.org/10.1016/j.cognition.2008.04.007', false),
  ('artigo', 'Russian blues reveal effects of language on color discrimination', 'Jonathan Winawer et al.', 'https://doi.org/10.1073/pnas.0701644104', false),
  ('documento', 'Improvement in type-writing machines — US Patent 207,559', 'Christopher Latham Sholes', 'https://patents.google.com/patent/US207559A/en', true),
  ('artigo', 'Human Factors Engineering Studies of the Design and Use of Pushbutton Telephone Sets', 'Richard Deininger', 'https://doi.org/10.1002/j.1538-7305.1960.tb04447.x', false),
  ('documento', 'Decreto nº 9.772, de 25 de abril de 2019', 'Planalto — Presidência da República', 'https://www.planalto.gov.br/ccivil_03/_ato2019-2022/2019/decreto/D9772.htm', true),
  ('artigo', 'Minds, brains, and programs', 'John Searle', 'https://doi.org/10.1017/S0140525X00005756', false),
  ('artigo', 'The Problem of Abortion and the Doctrine of the Double Effect', 'Philippa Foot', null, false),
  ('livro', 'Anarchy, State, and Utopia', 'Robert Nozick', null, false),
  ('livro', 'Bíblia — Evangelho de Lucas', null, 'https://www.gutenberg.org/ebooks/10', true),
  ('livro', 'Bíblia — Evangelho de Mateus', null, 'https://www.gutenberg.org/ebooks/10', true),
  ('livro', 'Bíblia — Evangelho de Marcos', null, 'https://www.gutenberg.org/ebooks/10', true),
  ('artigo', 'The halo effect: Evidence for unconscious alteration of judgments', 'Richard Nisbett e Timothy Wilson', 'https://doi.org/10.1037/0022-3514.35.4.250', false),
  ('artigo', 'The fallacy of personal validation: A classroom demonstration of gullibility', 'Bertram Forer', 'https://doi.org/10.1037/h0059240', false),
  ('artigo', 'How Consumers are Affected by the Framing of Attribute Information Before and After Consuming the Product', 'Irwin Levin e Gary Gaeth', 'https://doi.org/10.1086/209174', false),
  ('artigo', 'Tracking of Arctic terns Sterna paradisaea reveals longest animal migration', 'Carsten Egevang et al.', 'https://doi.org/10.1073/pnas.0909493107', false),
  ('artigo', 'Empirical observations of the spawning migration of European eels: The long and dangerous road to the Sargasso Sea', 'David Righton et al.', 'https://doi.org/10.1126/sciadv.1501694', false),
  ('artigo', 'Demystifying Monarch Butterfly Migration', 'Steven Reppert e Jacobus de Roode', 'https://doi.org/10.1016/j.cub.2018.02.067', false),
  ('artigo', 'A Brief History of the Internet', 'Barry Leiner et al. (Internet Society)', 'https://www.internetsociety.org/internet/history-internet/brief-history-internet/', false),
  ('artigo', 'Interviews: Raymond Tomlinson: Email Pioneer, Part 1', 'IEEE Annals of the History of Computing', 'https://doi.org/10.1353/ahc.2016.0024', false),
  ('documento', 'Information Management: A Proposal', 'Tim Berners-Lee', 'https://www.w3.org/History/1989/proposal.html', false),
  ('artigo', 'Surprised by the Hot Hand Fallacy? A Truth in the Law of Small Numbers', 'Joshua Miller e Adam Sanjurjo', 'https://doi.org/10.3982/ECTA14943', false),
  ('artigo', 'Action bias among elite soccer goalkeepers: The case of penalty kicks', 'Michael Bar-Eli et al.', 'https://doi.org/10.1016/j.joep.2006.12.001', false),
  ('artigo', 'Red enhances human performance in contests', 'Russell Hill e Robert Barton', 'https://doi.org/10.1038/435293a', false),
  ('artigo', 'The Tragedy of the Commons', 'Garrett Hardin', 'https://doi.org/10.1126/science.162.3859.1243', false),
  ('guia', 'Elinor Ostrom — Facts', 'NobelPrize.org', 'https://www.nobelprize.org/prizes/economic-sciences/2009/ostrom/facts/', false),
  ('artigo', 'The Evolution of Cooperation', 'Robert Axelrod e William Hamilton', 'https://doi.org/10.1126/science.7466396', false),
  ('artigo', 'Does the Kuleshov Effect Really Exist? Revisiting a Classic Film Experiment on Facial Expressions and Emotional Contexts', 'Daniel Barratt et al.', 'https://doi.org/10.1177/0301006616638595', false),
  ('artigo', 'Lumière''s Arrival of the Train: Cinema''s Founding Myth', 'Martin Loiperdinger', 'https://doi.org/10.1353/mov.2004.0014', false),
  ('documento', 'The Horse in Motion', 'Eadweard Muybridge', null, true),
  ('artigo', 'Income and emotional well-being: A conflict resolved', 'Matthew Killingsworth, Daniel Kahneman e Barbara Mellers', 'https://doi.org/10.1073/pnas.2208661120', false),
  ('artigo', 'Buying time promotes happiness', 'Ashley Whillans et al.', 'https://doi.org/10.1073/pnas.1706541114', false),
  ('artigo', 'High income improves evaluation of life but not emotional well-being', 'Daniel Kahneman e Angus Deaton', 'https://doi.org/10.1073/pnas.1011492107', false),
  ('artigo', 'Diretrizes Brasileiras de Hipertensão Arterial – 2020', 'Sociedade Brasileira de Cardiologia et al.', 'https://doi.org/10.36660/abc.20201238', false),
  ('artigo', 'Indices of relative weight and obesity', 'Ancel Keys et al.', 'https://doi.org/10.1016/0021-9681(72)90027-6', false),
  ('artigo', 'Decreasing human body temperature in the United States since the Industrial Revolution', 'Myroslava Protsiv et al.', 'https://doi.org/10.7554/eLife.49555', false),
  ('artigo', 'Player preferences among new and old violins', 'Claudia Fritz et al.', 'https://doi.org/10.1073/pnas.1114999109', false),
  ('documento', 'ISO 16:1975 — Acoustics: Standard tuning frequency (Standard musical pitch)', 'International Organization for Standardization', null, false),
  ('documento', 'O cravo bem temperado (Das Wohltemperierte Klavier), livro I', 'Johann Sebastian Bach', null, true),
  ('artigo', 'Major evolutionary transitions in ant agriculture', 'Ted R. Schultz e Seán G. Brady', 'https://doi.org/10.1073/pnas.0711024105', false),
  ('artigo', 'A vast 4,000-year-old spatial pattern of termite mounds', 'Stephen J. Martin, Roy R. Funch e outros', 'https://doi.org/10.1016/j.cub.2018.09.061', false),
  ('artigo', 'Fire ants self-assemble into waterproof rafts to survive floods', 'Nathan J. Mlot, Craig A. Tovey e David L. Hu', 'https://doi.org/10.1073/pnas.1016658108', false),
  ('artigo', 'Exploring the "planning fallacy": Why people underestimate their task completion time', 'Roger Buehler, Dale Griffin e Michael Ross', 'https://doi.org/10.1037/0022-3514.67.3.366', false),
  ('artigo', 'Increasing Saving Behavior Through Age-Progressed Renderings of the Future Self', 'Hal E. Hershfield, Daniel G. Goldstein e outros', 'https://doi.org/10.1509/jmkr.48.SPL.S23', false),
  ('artigo', 'Resource Slack and Propensity to Discount Delayed Investments of Time Versus Money', 'Gal Zauberman e John G. Lynch Jr.', 'https://doi.org/10.1037/0096-3445.134.1.23', false),
  ('livro', 'Fundamentação da Metafísica dos Costumes', 'Immanuel Kant', 'https://www.gutenberg.org/ebooks/5682', true),
  ('livro', 'Tratado da Natureza Humana', 'David Hume', 'https://www.gutenberg.org/ebooks/4705', true),
  ('livro', 'Sobre a Liberdade', 'John Stuart Mill', 'https://www.gutenberg.org/ebooks/34901', true),
  ('documento', 'Method of and apparatus for converting heat into work', 'Rudolf Diesel', 'https://patents.google.com/patent/US542846A/en', true),
  ('livro', 'My Life and Work', 'Henry Ford e Samuel Crowther', 'https://www.gutenberg.org/ebooks/7213', true),
  ('documento', 'Decreto nº 76.593, de 14 de novembro de 1975 (institui o Programa Nacional do Álcool)', 'Presidência da República', null, false),
  ('artigo', 'Sexual Dimorphism in European Upper Paleolithic Cave Art', 'Dean R. Snow', 'https://doi.org/10.7183/0002-7316.78.4.746', false),
  ('guia', 'Serra da Capivara National Park', 'UNESCO World Heritage Centre', 'https://whc.unesco.org/en/list/606/', false),
  ('guia', 'Prehistoric Sites and Decorated Caves of the Vézère Valley', 'UNESCO World Heritage Centre', 'https://whc.unesco.org/en/list/85/', false)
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
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'psi-efeito-holofote', s.id, 'curiosidade', 'Quase ninguém reparou naquilo que te envergonhou — o “efeito holofote” mostra por quê', 'Num experimento, estudantes vestiram uma camiseta constrangedora e entraram numa sala cheia. Eles apostaram que metade das pessoas notaria. Na verdade, só cerca de um quarto percebeu. Superestimamos sistematicamente o quanto os outros prestam atenção em nós.', 'Da próxima vez que errar uma palavra numa reunião ou tropeçar na rua, pergunte-se: “eu lembraria disso se fosse outra pessoa?”. Quase sempre a resposta é não.', 'Em 2000, os psicólogos Thomas Gilovich, Victoria Medvec e Kenneth Savitsky pediram a universitários que vestissem uma camiseta estampada com o rosto de um cantor considerado brega pelos colegas. O participante entrava atrasado numa sala onde outros alunos preenchiam questionários, ficava um instante e saía.

Depois, ele estimava quantos tinham notado a camiseta. O palpite médio ficou perto de 50%. Quando os pesquisadores perguntaram aos presentes, só cerca de 23% lembravam da estampa. O mesmo padrão apareceu com coisas positivas: as pessoas também superestimam o quanto os outros notam suas boas contribuições numa discussão.

O motivo é simples: você vive o dia inteiro no centro da sua própria experiência. Seu cabelo, seu erro, sua frase atrapalhada parecem enormes porque estão em primeiro plano para você. Para os outros, você é só um detalhe no fundo de um dia cheio das próprias preocupações — cada um está ocupado demais com o próprio holofote.', 'Alguém passa a festa inteira preocupado com uma mancha na camisa. No dia seguinte, ninguém lembra da mancha — lembram que ele estava quieto e distante.', 'O que você deixaria de fazer por medo de ser notado, sabendo que quase ninguém está olhando?', null, 'Journal of Personality and Social Psychology, 78(2), 2000', 'mente-que-engana', 1, 'rascunho'
from public.sources s where s.title = 'The spotlight effect in social judgment' and s.author is not distinct from 'Thomas Gilovich, Victoria Medvec e Kenneth Savitsky'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'psi-aversao-perda', s.id, 'ideia', 'Perder R$ 100 dói mais ou menos o dobro do que ganhar R$ 100 alegra', 'Ofereça a alguém uma aposta de cara ou coroa: se der cara, ganha R$ 150; se der coroa, perde R$ 100. A maioria recusa, embora a aposta seja vantajosa. Kahneman e Tversky mostraram que perdas pesam cerca de duas vezes mais que ganhos equivalentes.', 'Antes de recusar uma mudança, reescreva a decisão sem a palavra “perder”: compare os dois cenários pelo que cada um entrega, não pelo que você deixaria para trás.', 'Em 1979, Daniel Kahneman e Amos Tversky publicaram a teoria do prospecto, um dos trabalhos que renderiam a Kahneman o Nobel de Economia. Uma das descobertas centrais: avaliamos resultados como ganhos ou perdas em relação a um ponto de referência, e as perdas pesam muito mais. Em estudos posteriores, o fator ficou em torno de 2 — é preciso a chance de ganhar uns R$ 200 para compensar o risco de perder R$ 100.

Isso explica comportamentos que parecem irracionais. Seguramos ações que caem esperando “recuperar”, mantemos assinaturas que não usamos, ficamos em empregos ruins por medo do que poderíamos perder ao sair. Também explica por que promoções do tipo “últimas unidades” e “não perca” funcionam tão bem.

A aversão à perda não é defeito puro: para nossos ancestrais, perder comida ou abrigo podia ser fatal, enquanto um ganho extra era só um bônus. O problema é aplicar essa cautela de sobrevivência a decisões em que o risco é pequeno e o ganho, real.', 'Um teste grátis que vira cobrança automática aposta nisso: depois de 30 dias, cancelar parece “perder” algo que já é seu.', null, null, 'Econometrica, 47(2), 1979', 'mente-que-engana', 2, 'rascunho'
from public.sources s where s.title = 'Prospect Theory: An Analysis of Decision under Risk' and s.author is not distinct from 'Daniel Kahneman e Amos Tversky'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'psi-efeito-ikea', s.id, 'curiosidade', 'Você valoriza mais o que montou com as próprias mãos — mesmo que tenha ficado torto', 'Pesquisadores pediram que pessoas montassem caixas da IKEA ou dobrassem origamis. Depois, quem montou estava disposto a pagar bem mais pelo próprio trabalho do que por uma peça idêntica pronta. Eles chamaram isso de efeito IKEA.', 'Se quer que um time abrace um projeto, deixe as pessoas construírem uma parte dele. Se quer avaliar seu trabalho com honestidade, peça a opinião de quem não participou.', 'Em 2012, Michael Norton, Daniel Mochon e Dan Ariely publicaram uma série de experimentos. Em um deles, participantes montaram caixas simples da IKEA; outros receberam a mesma caixa já montada. Quem montou ofereceu cerca de 63% a mais por ela. Em outro, pessoas que dobraram origamis amadores avaliaram seus papéis quase como se fossem de especialistas.

Há uma condição importante: o efeito só apareceu quando a tarefa foi concluída. Quem montou e depois desmontou, ou não terminou, não valorizou mais o objeto. O esforço vira amor quando resulta em algo completo.

O efeito tem um lado útil e um perigoso. Útil, porque participar de uma construção gera senso de dono — por isso massas de bolo que pedem para você acrescentar um ovo fizeram sucesso. Perigoso, porque nos torna cegos para os defeitos do que fizemos: o fundador apaixonado pelo produto que ninguém compra é uma versão cara do efeito IKEA.', 'Uma refeição feita em casa, mesmo simples, parece mais gostosa para quem cozinhou do que para os convidados — e o cozinheiro sinceramente não entende por que sobrou comida.', null, null, 'Journal of Consumer Psychology, 22(3), 2012', 'mente-que-engana', 3, 'rascunho'
from public.sources s where s.title = 'The IKEA effect: When labor leads to love' and s.author is not distinct from 'Michael Norton, Daniel Mochon e Dan Ariely'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'hist-lind-escorbuto', s.id, 'curiosidade', 'Em 1747, um médico dividiu 12 marinheiros doentes em seis grupos — e fez um dos primeiros testes clínicos da história', 'O escorbuto matava mais marinheiros que batalhas. A bordo do HMS Salisbury, James Lind deu a cada dupla de doentes um tratamento diferente: vinagre, água do mar, sidra… e laranjas com limões. Os dois que comeram frutas cítricas melhoraram em dias.', 'Quando estiver em dúvida entre várias soluções, teste-as lado a lado, em condições parecidas, em vez de escolher pela opinião mais confiante.', 'Viagens longas significavam meses sem alimentos frescos. Os marinheiros ficavam com gengivas inchadas, dentes moles, feridas que não cicatrizavam e, sem tratamento, morriam. Hoje sabemos que a causa é a falta de vitamina C, mas no século XVIII as teorias eram muitas.

Lind escolheu 12 marinheiros com sintomas parecidos, deu a todos a mesma dieta básica e acrescentou um tratamento diferente para cada dupla. A comparação justa — mesmas condições, só uma variável mudando — é a lógica de um ensaio clínico. Os que receberam duas laranjas e um limão por dia foram os únicos a se recuperar de forma dramática; um deles voltou ao trabalho em menos de uma semana.

Mesmo assim, Lind não percebeu totalmente a força do próprio achado, e a Marinha Real britânica só tornou o suco de limão obrigatório em 1795, quase 50 anos depois. Evidência sozinha não muda instituições rápido.', 'Empresas digitais fazem o mesmo com os “testes A/B”: mostram duas versões de uma página a grupos parecidos e medem qual funciona melhor.', null, null, 'A Treatise of the Scurvy (1753)', 'acasos-que-mudaram-tudo', 1, 'rascunho'
from public.sources s where s.title = 'James Lind and scurvy: The first clinical trial in history?' and s.author is not distinct from 'The James Lind Library'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'hist-john-snow-bomba', s.id, 'curiosidade', 'Um mapa de mortes e a alavanca de uma bomba d''água mudaram a medicina em 1854', 'Durante um surto de cólera em Londres, o médico John Snow marcou num mapa a casa de cada morto. As mortes se amontoavam em volta de uma bomba de água na Broad Street. Ele convenceu as autoridades a remover a alavanca da bomba.', 'Quando um problema se repete, coloque os casos num mapa, numa planilha ou numa linha do tempo. Padrões invisíveis em lista aparecem quando você enxerga onde e quando eles acontecem.', 'Na época, a teoria dominante dizia que a cólera se espalhava pelo “miasma”, o ar podre. Snow desconfiava da água. Em agosto de 1854, um surto matou centenas de pessoas no bairro do Soho em poucos dias, e ele foi de porta em porta perguntando de onde cada família tirava água.

Os casos se concentravam ao redor da bomba da Broad Street. As exceções reforçavam a hipótese: os trabalhadores de uma cervejaria vizinha, que bebiam cerveja e tinham poço próprio, quase não adoeceram; uma mulher que morava longe, mas mandava buscar água daquela bomba porque gostava do sabor, morreu.

A alavanca foi retirada em 8 de setembro. O surto já estava em queda, e a teoria do miasma ainda resistiu por anos. Mas o método de Snow — coletar casos, mapear e procurar a fonte comum — se tornou o nascimento da epidemiologia moderna.', 'Na pandemia de covid-19, equipes de saúde fizeram o mesmo raciocínio ao rastrear contatos e mapear surtos em festas, empresas e hospitais.', null, null, 'On the Mode of Communication of Cholera, 2ª ed. (1855)', 'acasos-que-mudaram-tudo', 2, 'rascunho'
from public.sources s where s.title = 'On the Mode of Communication of Cholera' and s.author is not distinct from 'John Snow'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'hist-ano-sem-verao', s.id, 'curiosidade', 'Um vulcão na Indonésia fez nevar em junho nos EUA — e ajudou a criar Frankenstein', 'Em 1815, o monte Tambora explodiu na maior erupção dos tempos modernos. As cinzas na atmosfera esfriaram o planeta, e 1816 ficou conhecido como “o ano sem verão”: colheitas perdidas na Europa e na América do Norte, fome e chuva sem fim.', 'Quando algo der errado em grande escala, lembre que efeitos raramente ficam só onde começaram. Pergunte: que consequências de segunda ordem isso pode ter longe daqui?', 'A erupção do Tambora, em abril de 1815, lançou uma quantidade imensa de partículas e gases de enxofre na estratosfera. Esse véu refletiu parte da luz do Sol e baixou a temperatura média do hemisfério norte por cerca de um ano.

Em 1816, houve geadas e neve em junho na Nova Inglaterra, chuvas incessantes na Europa e safras perdidas em vários países. O preço dos grãos disparou, houve fome e revoltas, e milhares de europeus emigraram em busca de terra fértil.

Na Suíça, o verão chuvoso prendeu dentro de casa um grupo de escritores à beira do lago de Genebra. Para passar o tempo, Lord Byron propôs que cada um escrevesse uma história de terror. Mary Shelley, então com 18 anos, começou ali o que viria a ser Frankenstein. Uma explosão do outro lado do mundo acabou no nascimento da ficção científica.', 'Grandes erupções recentes também esfriaram o planeta: depois do Pinatubo, nas Filipinas, em 1991, a temperatura média global caiu cerca de meio grau no ano seguinte.', null, null, 'Tambora, 1815', 'acasos-que-mudaram-tudo', 3, 'rascunho'
from public.sources s where s.title = 'Global Volcanism Program — Tambora' and s.author is not distinct from 'Smithsonian Institution'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'cien-ceu-azul', s.id, 'curiosidade', 'O céu é azul porque o ar espalha a luz azul cerca de cinco vezes mais do que a vermelha', 'A luz do Sol tem todas as cores. Ao atravessar a atmosfera, ela bate em moléculas de nitrogênio e oxigênio, que espalham muito mais as cores de onda curta, como o azul. Esse azul espalhado chega aos seus olhos de todas as direções.', 'Num dia claro, compare o céu perto do horizonte com o céu bem acima da sua cabeça. Perto do horizonte ele é mais pálido — a luz atravessou mais ar e se misturou mais.', 'O fenômeno se chama espalhamento de Rayleigh, em homenagem ao físico britânico que o descreveu no século XIX. A intensidade do espalhamento depende fortemente do comprimento de onda: cai com a quarta potência dele. A luz azul, com comprimento de onda perto de 450 nanômetros, é espalhada cerca de cinco vezes mais que a vermelha, perto de 700.

Se o violeta tem onda ainda mais curta, por que o céu não é violeta? Por três motivos: o Sol emite menos violeta, parte dele é absorvida no alto da atmosfera, e nossos olhos são bem menos sensíveis a essa cor. O resultado que o cérebro monta é azul.

Na Lua, que não tem atmosfera, não há nada para espalhar a luz. Mesmo de dia, o céu lunar é preto, e os astronautas viam estrelas e o Sol brilhando ao mesmo tempo.', 'A fumaça fina de um cigarro contra um fundo escuro parece azulada pelo mesmo motivo: as partículas minúsculas espalham mais o azul.', null, null, 'Why Is the Sky Blue?', 'ceu-e-mar', 1, 'rascunho'
from public.sources s where s.title = 'NASA Space Place' and s.author is not distinct from 'NASA'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'cien-por-do-sol', s.id, 'curiosidade', 'O pôr do sol é laranja pelo mesmo motivo que o céu do meio-dia é azul', 'Ao entardecer, a luz do Sol atravessa muito mais atmosfera até chegar a você. No caminho, quase todo o azul é espalhado para os lados. O que sobra em linha reta são os tons de onda longa: amarelo, laranja e vermelho.', 'Repare nos pores do sol depois de dias secos e com poeira ou fumaça no ar: costumam ser mais intensos, porque partículas extras espalham ainda mais as cores curtas.', 'Ao meio-dia, a luz desce quase na vertical e cruza uma camada relativamente fina de ar. Uma parte do azul é espalhada, pintando o céu, mas a luz direta do Sol continua quase branca.

No fim da tarde, o Sol está baixo no horizonte e a luz percorre uma distância muitas vezes maior dentro da atmosfera. Ao longo desse caminho, o azul e o verde vão sendo desviados até quase sumir da luz direta. Por isso o disco do Sol e as nuvens iluminadas por ele ficam alaranjados e avermelhados.

Em Marte acontece o contrário. A poeira fina da atmosfera marciana espalha a luz de um jeito diferente, e o céu do dia tem um tom amarelado ou caramelo, enquanto o pôr do sol, visto pelos robôs da NASA, aparece azulado em volta do Sol.', 'Depois de grandes queimadas, cidades a centenas de quilômetros veem o Sol vermelho no meio da tarde: a fumaça faz o papel do caminho longo.', null, null, 'Why Is the Sky Blue? — e o pôr do sol em Marte', 'ceu-e-mar', 2, 'rascunho'
from public.sources s where s.title = 'NASA Space Place' and s.author is not distinct from 'NASA'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'cien-mar-salgado', s.id, 'curiosidade', 'O mar é salgado porque os rios levam sal para ele há bilhões de anos — e a água evapora, o sal fica', 'A chuva é levemente ácida e dissolve minerais das rochas. Os rios carregam esses minerais até o oceano. Lá, a água evapora e volta a chover, mas o sal não evapora. Ao longo de eras geológicas, ele se acumulou até cerca de 3,5% da água do mar.', 'Num dia de calor, deixe um pires com água do mar ou água com sal ao sol. Quando secar, o que sobra é o mesmo processo que tornou os oceanos salgados.', 'A água da chuva absorve um pouco de gás carbônico do ar e fica ligeiramente ácida. Ao escorrer sobre as rochas, ela dissolve aos poucos seus minerais, liberando íons como sódio, cálcio, potássio e magnésio. Os rios levam esses íons ao mar. Fontes hidrotermais no fundo do oceano e vulcões submarinos acrescentam cloro e outros elementos.

O oceano funciona como uma panela que nunca esvazia: a evaporação retira só a água pura, que volta como chuva e recomeça o ciclo. Os sais ficam. Em média, cada litro de água do mar tem cerca de 35 gramas de sal, a maior parte cloreto de sódio, o sal de cozinha.

Segundo o Serviço Geológico dos EUA, se todo o sal dos oceanos fosse retirado e espalhado sobre os continentes, formaria uma camada com mais de 150 metros de altura.', 'O mar Morto é quase dez vezes mais salgado que o oceano, porque recebe rios mas não tem saída: só perde água por evaporação. Por isso as pessoas boiam sem esforço.', null, null, 'Why is the ocean salty?', 'ceu-e-mar', 3, 'rascunho'
from public.sources s where s.title = 'Water Science School' and s.author is not distinct from 'Serviço Geológico dos EUA'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'din-efeito-diderot', s.id, 'ideia', 'Um roupão novo fez um filósofo francês trocar a casa inteira — e explicar por que uma compra puxa outra', 'Em 1769, Denis Diderot ganhou um roupão escarlate luxuoso. De repente, sua cadeira de palha, a mesa e as tapeçarias pareceram pobres perto dele. Ele foi trocando tudo, se endividou e escreveu um ensaio lamentando a troca.', 'Antes de uma compra importante, pergunte: “o que mais vou sentir vontade de trocar por causa disso?”. Some esse custo escondido ao preço da etiqueta.', 'No ensaio Lamentações sobre meu velho roupão, Diderot conta que seu roupão antigo combinava com o resto: era gasto, confortável e fazia parte de um escritório simples. O novo, elegante demais, criou um desconforto estético. Primeiro veio uma cadeira nova, depois uma escrivaninha, quadros, uma estante. “Eu era o senhor absoluto do meu velho roupão”, escreveu ele, “e me tornei escravo do novo.”

Em 1988, o antropólogo Grant McCracken deu ao fenômeno o nome de efeito Diderot: bens de consumo formam conjuntos coerentes, e um item que destoa pressiona os outros a mudar.

O efeito aparece em toda parte. Um celular novo pede capa, fone e carregador melhores. Um sofá novo faz o tapete parecer velho. Uma promoção de carreira pede roupas, carro e bairro “à altura”. Não há nada de errado em melhorar — o problema é quando a cadeia de compras acontece sem decisão consciente.', 'Quem compra uma bicicleta de R$ 3 mil costuma gastar mais R$ 2 mil em capacete, roupas, sapatilhas e acessórios no primeiro ano — uma conta que não aparecia na vitrine.', null, 'Eu era o senhor absoluto do meu velho roupão; tornei-me escravo do novo.', 'Regrets sur ma vieille robe de chambre (1769)', 'dinheiro-e-cabeca', 1, 'rascunho'
from public.sources s where s.title = 'Lamentações sobre meu velho roupão' and s.author is not distinct from 'Denis Diderot'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'din-ancoragem', s.id, 'curiosidade', 'Um número aleatório numa roleta mudou o palpite das pessoas sobre a África — é assim que preços “âncora” funcionam', 'Num experimento clássico, uma roleta adulterada parava em 10 ou em 65. Depois, as pessoas estimavam quantos países africanos havia na ONU. Quem viu 10 chutou em média 25%; quem viu 65 chutou 45%. Um número sem relação nenhuma puxou a estimativa.', 'Numa negociação, antes de ouvir o preço do outro lado, decida o seu número com base em pesquisa. E desconfie de “de R$ 999 por R$ 499”: o primeiro número existe para ancorar.', 'Em 1974, Amos Tversky e Daniel Kahneman publicaram na revista Science um artigo sobre atalhos mentais. Um deles é a ancoragem: quando precisamos estimar algo incerto, partimos de um número disponível e ajustamos a partir dele — mas ajustamos pouco.

No experimento, todos sabiam que a roleta era um sorteio. Mesmo assim, o número que ela mostrava influenciou fortemente a resposta. Estudos seguintes encontraram ancoragem em juízes definindo sentenças, corretores avaliando imóveis e consumidores julgando preços.

O varejo usa isso o tempo todo. O preço “original” riscado, o vinho caríssimo no topo do cardápio que faz o segundo mais caro parecer razoável, o plano premium que existe para tornar o intermediário atraente. Ninguém precisa comprar a âncora; ela só precisa estar lá.', 'Numa venda de carro usado, quem anuncia primeiro um valor alto costuma fechar mais caro, mesmo depois de dar “desconto”, do que quem começa pelo preço real.', null, null, 'Science, 185(4157), 1974', 'dinheiro-e-cabeca', 2, 'rascunho'
from public.sources s where s.title = 'Judgment under Uncertainty: Heuristics and Biases' and s.author is not distinct from 'Amos Tversky e Daniel Kahneman'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'din-experiencias-coisas', s.id, 'ideia', 'Uma viagem tende a te deixar mais feliz do que um objeto de mesmo preço — e a alegria dura mais', 'Pesquisas de Leaf Van Boven e Thomas Gilovich mostraram que compras de experiências, como viagens, shows e cursos, trazem mais satisfação duradoura do que compras de objetos. Objetos perdem o brilho; experiências viram histórias e parte de quem somos.', 'Na próxima vez que tiver um dinheiro extra, compare: o que vou lembrar daqui a cinco anos? Considere transformar parte do orçamento de coisas em orçamento de experiências.', 'Em 2003, Van Boven e Gilovich pediram a pessoas que lembrassem de uma compra material e de uma compra de experiência que fizeram para se sentir felizes. As experiências foram avaliadas como mais satisfatórias e mais lembradas com carinho. Pesquisas posteriores repetiram o padrão.

Há três explicações principais. Primeiro, nos acostumamos rapidamente aos objetos: a TV nova vira só a TV em poucas semanas. Segundo, experiências são difíceis de comparar — sua viagem não fica “pior” quando alguém faz uma viagem mais cara, mas seu celular fica obsoleto quando sai o próximo modelo. Terceiro, experiências costumam ser compartilhadas e viram conversa, laços e identidade.

Curiosamente, até experiências ruins melhoram com o tempo na memória. O acampamento com chuva vira a história engraçada da família. O objeto que quebrou vira só prejuízo.', 'Um jantar especial com amigos custa o mesmo que um par de tênis. Anos depois, poucos lembram do tênis; muitos lembram da conversa daquele jantar.', null, null, 'Journal of Personality and Social Psychology, 85(6), 2003', 'dinheiro-e-cabeca', 3, 'rascunho'
from public.sources s where s.title = 'To do or to have? That is the question' and s.author is not distinct from 'Leaf Van Boven e Thomas Gilovich'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'tec-qr-code-go', s.id, 'curiosidade', 'O QR Code foi inspirado num tabuleiro de Go — e continua funcionando mesmo com 30% dele destruído', 'Em 1994, o engenheiro Masahiro Hara, da Denso Wave, precisava rastrear peças de carro mais rápido que códigos de barras. Observando as pedras pretas e brancas do jogo de Go, desenhou uma grade de quadrados que guarda centenas de vezes mais informação.', 'Antes de abrir um link de QR Code em local público, confira o endereço que aparece na tela. Golpistas colam QR Codes falsos sobre os verdadeiros em estacionamentos e restaurantes.', 'O código de barras comum guarda poucos dígitos numa só direção. O QR Code (de “Quick Response”, resposta rápida) usa duas dimensões e pode armazenar milhares de caracteres. Os três quadrados grandes nos cantos são marcadores de posição: permitem que a câmera encontre o código e saiba sua orientação de qualquer ângulo.

O truque mais engenhoso é a correção de erros. O código guarda informação redundante, calculada com um método matemático chamado Reed-Solomon, o mesmo usado em CDs. No nível máximo de correção, até cerca de 30% da área pode estar suja, rasgada ou coberta, e o conteúdo ainda é recuperado. Por isso há QR Codes com logotipos no meio.

A Denso Wave registrou a patente, mas decidiu não cobrar pelo uso. Isso ajudou o código a se espalhar pelo mundo e, décadas depois, a virar o padrão do Pix e dos cardápios digitais.', 'Quando você paga um Pix lendo um QR Code meio amassado na maquininha e funciona de primeira, é a correção de erros fazendo o trabalho.', null, null, 'History of QR Code', 'tecnologia-no-bolso', 1, 'rascunho'
from public.sources s where s.title = 'QRcode.com' and s.author is not distinct from 'Denso Wave'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'tec-bateria-litio', s.id, 'ideia', 'O que mais envelhece a bateria do seu celular não é carregar muito — é o calor', 'Baterias de íons de lítio se desgastam um pouco a cada ciclo de carga, mas temperaturas altas aceleram muito esse processo. A Apple, por exemplo, alerta que usar o aparelho acima de 35 °C pode danificar a bateria de forma permanente.', 'Não deixe o celular no painel do carro ao sol, evite jogos pesados enquanto carrega e tire capas grossas se ele esquentar na carga. Ativar o “carregamento otimizado” também ajuda.', 'Dentro da bateria, íons de lítio viajam entre dois eletrodos: vão para um lado quando você carrega e voltam quando usa. A cada ida e volta, pequenas reações químicas indesejadas consomem um pouco do lítio disponível e formam camadas que atrapalham o fluxo. A capacidade cai devagar.

O calor acelera essas reações. Uma bateria guardada quente e com carga máxima envelhece muito mais rápido do que uma mantida fresca e com carga intermediária. Por isso muitos aparelhos hoje aprendem sua rotina e seguram a carga em 80% durante a noite, completando só perto da hora em que você costuma acordar.

O mito antigo de “descarregar até zero” vem de baterias de níquel, que tinham efeito memória. Nas de lítio, descargas totais frequentes fazem mais mal do que bem. Pequenas recargas ao longo do dia são perfeitamente aceitáveis.', 'Dois celulares iguais, com um ano de uso: o que viveu no bolso e na mesa costuma ter mais capacidade do que o que ficava no carro e carregava debaixo do travesseiro.', null, null, 'Batteries — Maximizing Performance', 'tecnologia-no-bolso', 2, 'rascunho'
from public.sources s where s.title = 'Apple Batteries' and s.author is not distinct from 'Apple'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'tec-wifi-micro-ondas', s.id, 'curiosidade', 'Seu Wi-Fi e seu micro-ondas usam praticamente a mesma frequência — por isso a internet pode cair quando você esquenta o almoço', 'Fornos de micro-ondas trabalham em cerca de 2,45 GHz. A faixa mais comum do Wi-Fi é de 2,4 GHz. A blindagem do forno segura quase toda a radiação, mas o pouco que escapa pode atrapalhar o sinal de aparelhos próximos.', 'Se a conexão piora perto da cozinha, conecte os aparelhos à rede de 5 GHz do roteador (muitas vezes com “5G” no nome) ou afaste o roteador do micro-ondas.', 'As frequências de rádio são divididas por regras internacionais. A faixa de 2,4 GHz foi reservada para usos industriais, científicos e médicos, e por isso ficou livre de licença. Fornos de micro-ondas, que já usavam essa região, ocupavam ali seu espaço. Quando o Wi-Fi e o Bluetooth surgiram, também foram para essa faixa livre.

A porta do micro-ondas tem uma grade metálica com furos menores do que o comprimento da onda, o que bloqueia quase toda a radiação, e a FDA limita rigidamente o vazamento permitido. Mas o forno emite uma potência centenas de vezes maior do que um roteador. Mesmo um vazamento mínimo e seguro para as pessoas pode criar ruído suficiente para atrapalhar o Wi-Fi a poucos metros.

A faixa de 5 GHz é menos congestionada e não divide espaço com o forno. Em troca, atravessa paredes com mais dificuldade.', 'Uma chamada de vídeo que trava sempre por volta do meio-dia, no cômodo ao lado da cozinha, pode não ser culpa da operadora.', null, null, 'Microwave Oven Radiation', 'tecnologia-no-bolso', 3, 'rascunho'
from public.sources s where s.title = 'Radiation-Emitting Products' and s.author is not distinct from 'FDA'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'com-pico-fim', s.id, 'curiosidade', 'As pessoas preferiram repetir a experiência MAIS longa e dolorosa — porque ela terminava um pouco melhor', 'Num experimento, voluntários puseram a mão em água gelada por 60 segundos. Em outra rodada, ficaram 90 segundos: os mesmos 60 e mais 30 numa água um pouco menos fria. Ao escolher qual repetir, a maioria escolheu a mais longa. A memória guarda o pico e o fim, não a duração.', 'Ao atender alguém, dar uma aula ou terminar um encontro, cuide especialmente do último momento. Um fim bom muda a lembrança da experiência inteira.', 'Em 1993, Daniel Kahneman e colegas publicaram o estudo da água gelada. A versão longa tinha objetivamente mais dor — os mesmos 60 segundos ruins, mais 30 segundos desagradáveis. Ainda assim, cerca de dois terços dos participantes preferiram repeti-la.

A explicação é a regra do pico-fim. Quando avaliamos uma experiência passada, a memória não soma cada momento. Ela resume a experiência pela média aproximada entre o momento mais intenso e o momento final. A duração quase não entra na conta, um fenômeno chamado negligência da duração.

Pesquisas com colonoscopias confirmaram o efeito: pacientes cujo exame terminava de forma mais suave lembravam do procedimento como menos ruim e voltavam mais para exames seguintes. Para quem cria experiências — de lojas a festas —, o final vale muito mais do que parece.', 'Um restaurante com espera longa, mas que manda uma sobremesa de cortesia no fim, costuma ser lembrado com mais carinho do que outro rápido, mas com uma conta errada no final.', null, null, 'Psychological Science, 4(6), 1993', 'como-somos-percebidos', 1, 'rascunho'
from public.sources s where s.title = 'When more pain is preferred to less: Adding a better end' and s.author is not distinct from 'Daniel Kahneman, Barbara Fredrickson, Charles Schreiber e Donald Redelmeier'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'com-mera-exposicao', s.id, 'ideia', 'Quanto mais vezes você vê algo, mais tende a gostar dele — mesmo sem perceber que viu', 'O psicólogo Robert Zajonc mostrou palavras inventadas e ideogramas chineses a pessoas que não conheciam a língua. Depois, elas diziam que os símbolos vistos com mais frequência pareciam ter significados mais positivos. Familiaridade gera simpatia.', 'Se quer construir relacionamento com alguém no trabalho, contatos breves e frequentes valem mais que uma reunião longa de vez em quando. Apareça, cumprimente, mantenha presença.', 'Em 1968, Robert Zajonc publicou uma série de estudos sobre o que chamou de efeito de mera exposição. Participantes viam palavras sem sentido ou caracteres estranhos repetidos um número variado de vezes. Quanto mais exposição, mais gostavam deles — sem nenhuma informação nova sobre o que significavam.

Estudos posteriores mostraram que o efeito aparece até quando as imagens são exibidas rápido demais para serem percebidas conscientemente. Uma explicação é a fluência: o que já vimos é processado com mais facilidade pelo cérebro, e essa facilidade é sentida como algo agradável e seguro.

O efeito explica por que músicas “grudam” depois de algumas audições, por que marcas investem em repetição e por que tendemos a escolher amigos entre vizinhos e colegas de sala. Há um limite: exposição demais ou a algo de que você já não gostava pode virar saturação.', 'A primeira vez que você ouve uma música nova de um artista que gosta, ela parece estranha. Na quinta vez, você já está cantando junto.', null, null, 'Journal of Personality and Social Psychology, 9(2), 1968', 'como-somos-percebidos', 2, 'rascunho'
from public.sources s where s.title = 'Attitudinal effects of mere exposure' and s.author is not distinct from 'Robert Zajonc'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'com-efeito-tropeco', s.id, 'ideia', 'Para quem é competente, um pequeno erro pode aumentar a simpatia — derramar o café ajudou', 'Em 1966, voluntários ouviram a gravação de um candidato brilhante num quiz. Em uma versão, no final, ele derrubava café na roupa. Esse candidato foi avaliado como mais simpático do que o mesmo candidato sem o tropeço. Perfeição total afasta.', 'Ao apresentar algo em que você é bom, admita uma dúvida, conte um erro que já cometeu ou ria de um deslize. Isso aproxima, desde que a competência já esteja clara.', 'Elliot Aronson e colegas gravaram um entrevistado respondendo a perguntas difíceis. Em uma versão, ele acertava quase tudo e mostrava ser excepcional. Em outra, tinha desempenho mediano. Em parte das gravações, no fim, ouvia-se o barulho de uma xícara caindo e ele dizendo que tinha derramado café no terno.

O candidato brilhante que derramava o café foi avaliado como o mais atraente de todos. Já o candidato mediano que derramava o café foi avaliado como o menos atraente. O mesmo erro teve efeitos opostos.

A interpretação de Aronson: alguém perfeito parece distante e até ameaçador. Um deslize humaniza, mostra que a pessoa é como nós. Mas o efeito tem uma condição: ele só ajuda quem já demonstrou competência. Para quem ainda não provou nada, o erro confirma a impressão ruim. Esse fenômeno ficou conhecido como pratfall effect, ou efeito tropeço.', 'Um palestrante experiente que diz “eu errei feio nisso no começo da carreira” costuma conquistar a plateia mais do que outro que só lista acertos.', null, null, 'Psychonomic Science, 4(6), 1966', 'como-somos-percebidos', 3, 'rascunho'
from public.sources s where s.title = 'The effect of a pratfall on increasing interpersonal attractiveness' and s.author is not distinct from 'Elliot Aronson, Ben Willerman e Joanne Floyd'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'esto-sofrer-imaginacao', s.id, 'ideia', '“Sofremos mais na imaginação do que na realidade”: Sêneca e a arte de não sofrer por antecipação', 'Numa carta ao amigo Lucílio, Sêneca observa que há mais coisas que nos assustam do que coisas que nos esmagam. A mente ensaia catástrofes que nunca chegam, e sofremos por elas como se fossem reais.', 'Quando uma preocupação girar na cabeça, escreva: “o que exatamente aconteceu até agora?”. Separe o fato do filme que sua mente está projetando sobre ele.', 'Na Carta 13, Sêneca dá ao amigo um conselho que soa moderno. Muitas coisas que tememos, diz ele, nunca acontecem; outras acontecem, mas são menos graves do que imaginamos; e algumas ainda estão longe, e já sofremos por elas agora. O medo antecipado é um sofrimento extra, pago em dobro.

O método dele é investigar. Pergunte se o mal é certo, se é grave, e se está perto. Muitas vezes, só a investigação desfaz metade da angústia. Para o que restar, Sêneca recomenda esperar com serenidade: o futuro tem tantas possibilidades boas quanto ruins.

A terapia cognitivo-comportamental, desenvolvida no século XX, usa um raciocínio parecido. Aaron Beck e Albert Ellis citavam os estoicos como inspiração ao propor que nossas interpretações, e não apenas os eventos, determinam boa parte do sofrimento emocional.', 'Um chefe manda “precisamos conversar amanhã”. Em uma noite, a mente cria demissão, dívida e mudança de cidade. No dia seguinte, era sobre férias.', null, 'Há mais coisas que nos assustam do que coisas que nos esmagam; sofremos mais na imaginação do que na realidade.', 'Cartas a Lucílio, carta 13, §4', 'estoicos-e-a-ansiedade', 1, 'rascunho'
from public.sources s where s.title = 'Cartas a Lucílio' and s.author is not distinct from 'Sêneca'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'esto-opinioes-perturbam', s.id, 'ideia', 'Não são as coisas que nos perturbam, e sim o que pensamos sobre elas', 'Epicteto dá um exemplo: a morte não é terrível em si — se fosse, Sócrates também a teria temido. Terrível é a opinião de que ela é terrível. Entre o fato e a sua reação, existe um julgamento. E esse julgamento pode ser examinado.', 'Quando ficar com raiva de alguém, diga para si: “não foi a pessoa que me irritou, foi o meu julgamento sobre o que ela fez”. Depois, pergunte se há outro julgamento possível.', 'O quinto parágrafo do Manual de Epicteto talvez seja a frase estoica mais influente da história. A ideia é que todo acontecimento chega até nós acompanhado de uma interpretação automática: “isso é injusto”, “isso é horrível”, “isso não podia ter acontecido”. A emoção vem dessa interpretação, não do fato nu.

Epicteto tira daí uma lição de responsabilidade. Quem culpa os outros pela própria perturbação ainda é ignorante; quem culpa a si mesmo está começando a aprender; quem não culpa nem os outros nem a si mesmo já aprendeu. O sábio não se tortura nem acusa: examina o julgamento e o corrige.

Isso não é negar sentimentos. É perceber que o trânsito parado é só trânsito parado. A frase “estou atrasado e vou ser demitido” é que transforma o trânsito em pânico — e ela pode ser verificada.', 'Um amigo não responde a mensagem. Uma interpretação: “ele me ignora”. Outra: “ele está ocupado”. O fato é o mesmo; a noite de quem pensa cada coisa é muito diferente.', 'Qual julgamento automático seu mais tem estragado seus dias ultimamente?', 'O que perturba os homens não são as coisas, mas as opiniões que têm sobre as coisas.', 'Manual (Enchiridion), §5', 'estoicos-e-a-ansiedade', 2, 'rascunho'
from public.sources s where s.title = 'Manual' and s.author is not distinct from 'Epicteto'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'esto-obstaculo-caminho', s.id, 'ideia', '“O que está no caminho se torna o caminho”: como Marco Aurélio transformava obstáculos em matéria-prima', 'Para Marco Aurélio, um obstáculo nunca impede totalmente a ação: ele só a redireciona. Se alguém atrapalha seu plano, abre a chance de praticar paciência, criatividade ou justiça. O impedimento vira material de trabalho.', 'Diante de um imprevisto, pergunte: “que virtude essa situação me permite exercitar?”. Escreva uma resposta concreta antes de reclamar.', 'No livro V das Meditações, Marco Aurélio reflete sobre pessoas que atrapalham seu trabalho. Elas podem impedir certas ações, admite ele, mas não podem impedir sua intenção nem sua disposição. A mente se adapta e converte o obstáculo em outra forma de agir, como o fogo que transforma tudo o que é jogado nele em mais chama.

Isso não é otimismo ingênuo. Marco Aurélio governava um império em guerra, enfrentou uma peste devastadora e perdeu vários filhos. A frase é uma técnica: em vez de gastar energia lamentando o que deveria ter acontecido, perguntar o que pode ser feito agora com o que aconteceu.

O escritor Ryan Holiday popularizou a ideia no livro O obstáculo é o caminho. A versão original, porém, é mais seca e mais exigente: tudo que acontece é oportunidade de praticar virtude — inclusive o que dá errado.', 'Um voo cancelado arruína a agenda. O estoico pergunta: posso usar as horas no aeroporto para ler, ligar para alguém que adio há meses, ou treinar paciência com a atendente?', null, 'O impedimento à ação promove a ação. O que está no caminho torna-se o caminho.', 'Meditações, livro V, 20', 'estoicos-e-a-ansiedade', 3, 'rascunho'
from public.sources s where s.title = 'Meditações' and s.author is not distinct from 'Marco Aurélio'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'fe-frankl-sentido', s.id, 'ideia', 'Um psiquiatra sobreviveu a Auschwitz e concluiu: quem tem um porquê suporta quase qualquer como', 'Viktor Frankl observou nos campos de concentração que os prisioneiros que mantinham um sentido — uma pessoa para reencontrar, uma obra para terminar — resistiam mais. Depois da guerra, transformou isso numa abordagem terapêutica: a logoterapia.', 'Escreva três respostas para “por quem ou pelo quê eu faço o que faço?”. Nos dias difíceis, leia a lista antes de decidir desistir de algo.', 'Frankl era psiquiatra em Viena quando foi deportado, em 1942. Passou por quatro campos, incluindo Auschwitz, e perdeu os pais, o irmão e a esposa. Em 1946 publicou o livro que no Brasil saiu como Em busca de sentido, escrito em poucos dias e vendido depois em milhões de exemplares.

No livro, ele cita a frase de Nietzsche: quem tem um porquê para viver suporta quase qualquer como. Frankl viu que perder a esperança e o sentido muitas vezes precedia o colapso físico. Ele mesmo se mantinha imaginando a esposa e reconstruindo mentalmente um manuscrito confiscado.

Sua conclusão mais famosa: tudo pode ser tirado de uma pessoa, menos a última das liberdades humanas — escolher a atitude diante das circunstâncias. Para Frankl, o sentido não é inventado no vazio; é descoberto no trabalho, no amor e na forma como se enfrenta o sofrimento inevitável.', 'Uma mãe que trabalha em dois empregos cansativos aguenta a rotina não por amar cada tarefa, mas porque cada turno paga a faculdade do filho. O porquê sustenta o como.', 'Se tirassem seu salário e seu status, o que ainda daria sentido aos seus dias?', null, 'Em busca de sentido (1946)', 'sentido-e-gratidao', 1, 'rascunho'
from public.sources s where s.title = 'Em busca de sentido' and s.author is not distinct from 'Viktor Frankl'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'fe-gratidao-estudo', s.id, 'curiosidade', 'Anotar cinco motivos de gratidão por semana mudou o humor — e até a disposição para se exercitar', 'Num estudo de 2003, participantes foram divididos em grupos: um anotava coisas pelas quais era grato, outro anotava aborrecimentos, outro só registrava acontecimentos. Depois de dez semanas, o grupo da gratidão estava mais otimista e relatava se exercitar mais.', 'Uma vez por semana, escreva cinco coisas específicas pelas quais é grato. Específicas: não “minha família”, mas “meu irmão ter me ligado na terça só para conversar”.', 'Robert Emmons e Michael McCullough publicaram uma série de experimentos sobre gratidão. No primeiro, cerca de 200 universitários registraram semanalmente, por dez semanas, cinco coisas: bênçãos no grupo da gratidão, irritações no grupo dos aborrecimentos, ou eventos neutros. O grupo da gratidão avaliou a vida como um todo de forma mais positiva, mostrou mais otimismo sobre a semana seguinte e relatou menos queixas físicas e mais tempo de exercício.

A gratidão aparece em praticamente todas as tradições religiosas — salmos, orações de mesa, a ação de graças. A pesquisa sugere um mecanismo simples: ela treina a atenção. A mente tende a notar ameaças e faltas; registrar o que vai bem corrige esse viés.

O detalhe importa: estudos posteriores indicam que fazer o exercício uma vez por semana pode funcionar melhor do que todo dia, quando vira rotina automática. E quanto mais específica a lembrança, maior o efeito.', 'Anotar “o café da padaria estava quente e o atendente lembrou meu nome” treina mais a atenção do que repetir “sou grato pela saúde” todo dia.', null, null, 'Journal of Personality and Social Psychology, 84(2), 2003', 'sentido-e-gratidao', 2, 'rascunho'
from public.sources s where s.title = 'Counting blessings versus burdens' and s.author is not distinct from 'Robert Emmons e Michael McCullough'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'fe-ora-et-labora', s.id, 'ideia', 'Há 1.500 anos, monges organizaram o dia em blocos de oração, trabalho e leitura — e criaram a primeira agenda produtiva', 'A Regra de São Bento, escrita por volta do ano 530, dividia o dia em horas fixas: rezar, trabalhar com as mãos, ler. “A ociosidade é inimiga da alma”, diz o texto. Sinos marcavam cada mudança, e ninguém precisava decidir o que fazer a seguir.', 'Divida o seu dia em poucos blocos fixos — trabalho focado, pausa, leitura, descanso — e use um alarme para marcar a troca. Menos decisões, mais presença em cada coisa.', 'Bento de Núrsia fundou o mosteiro de Monte Cassino, na Itália, e escreveu uma regra curta para orientar a vida em comunidade. Ela se tornou a base dos mosteiros beneditinos em toda a Europa e é seguida até hoje.

O capítulo 48 trata do trabalho e da leitura. Os monges alternavam o Ofício Divino — orações cantadas em horas certas do dia e da noite — com trabalho manual e leitura espiritual. O ritmo era equilibrado: nem só contemplação, nem só tarefa. Daí o lema associado aos beneditinos, ora et labora, “reza e trabalha”.

Historiadores lembram que os mosteiros ajudaram a difundir a medição precisa do tempo e o uso de sinos e relógios na vida cotidiana europeia. Muito antes dos aplicativos de produtividade, a ideia já estava lá: um ritmo previsível libera a mente para se dedicar inteira ao que está fazendo.', 'Quem estabelece “das 8h às 10h é trabalho profundo, sem celular” descobre o que os monges sabiam: não ter que decidir a cada minuto poupa energia.', null, 'A ociosidade é inimiga da alma; por isso, em determinadas horas, os irmãos devem ocupar-se com o trabalho manual e, em outras, com a leitura divina.', 'Regra de São Bento, cap. 48', 'sentido-e-gratidao', 3, 'rascunho'
from public.sources s where s.title = 'Regra de São Bento' and s.author is not distinct from 'Bento de Núrsia'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'arte-mona-lisa-roubo', s.id, 'curiosidade', 'A Mona Lisa só virou o quadro mais famoso do mundo depois de ser roubada', 'Em agosto de 1911, um funcionário italiano saiu do Louvre com a Mona Lisa escondida debaixo do avental. O quadro sumiu por mais de dois anos. Jornais do mundo todo estamparam seu rosto, e multidões iam ao museu só para olhar o espaço vazio na parede.', 'Ao avaliar algo “famoso”, separe a qualidade da história que se conta sobre ele. Fama muitas vezes vem de um acontecimento, não só do mérito.', 'Antes de 1911, a Mona Lisa era admirada por especialistas, mas não era a obra mais conhecida do Louvre. Vincenzo Peruggia, que tinha trabalhado instalando vitrines no museu, entrou numa segunda-feira, dia em que o Louvre fechava, escondeu-se e levou o quadro. Ninguém percebeu o sumiço até o dia seguinte.

A investigação virou escândalo internacional. O poeta Guillaume Apollinaire chegou a ser preso como suspeito, e Pablo Picasso foi interrogado. Enquanto isso, a imagem da Mona Lisa circulava em jornais, cartões-postais e cartazes.

Em dezembro de 1913, Peruggia tentou vender a obra a um antiquário em Florença, dizendo querer devolvê-la à Itália. Foi preso, e o quadro voltou a Paris em clima de festa nacional. A partir daí, a Mona Lisa deixou de ser só uma obra-prima: virou celebridade. Hoje fica atrás de vidro blindado e é vista por milhões de pessoas por ano.', 'Muitos visitantes do Louvre se surpreendem com o tamanho do quadro: cerca de 77 por 53 centímetros, menor que muitas telas de TV.', null, null, 'O roubo de 1911', 'historias-da-arte', 1, 'rascunho'
from public.sources s where s.title = 'Mona Lisa — Portrait of Lisa Gherardini' and s.author is not distinct from 'Museu do Louvre'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'arte-azul-ultramarino', s.id, 'curiosidade', 'Durante séculos, o azul mais bonito da pintura custou mais que ouro — vinha de uma montanha no Afeganistão', 'O azul ultramarino era feito moendo lápis-lazúli, uma pedra extraída principalmente de minas no Afeganistão. O pigmento era tão caro que contratos de pintura especificavam quanto dele seria usado. Por isso costumava ficar reservado ao manto da Virgem Maria.', 'Na próxima vez que ver uma pintura antiga, procure onde está o azul mais intenso. Muitas vezes, ele indica o que o pintor ou o cliente considerava mais importante.', 'O nome ultramarino vem do latim “além do mar”: a pedra chegava à Europa por rotas comerciais longas, passando pelo Oriente Médio e por Veneza. Extrair o pigmento era trabalhoso. Não bastava moer a pedra, que dava um cinza azulado; era preciso um processo de amassar a pedra moída com cera e resinas e lavar repetidamente para separar o azul puro.

No Renascimento, o ultramarino de melhor qualidade podia custar mais do que o ouro, peso por peso. Clientes ricos exigiam por contrato que o pintor usasse ultramarino legítimo, e não azurita, um azul mais barato que escurece com o tempo. Pintores como Vermeer usaram o pigmento com tanta generosidade que se endividaram.

Em 1826, o químico francês Jean-Baptiste Guimet criou uma versão sintética, quimicamente parecida e muito mais barata, depois de um concurso com prêmio oferecido pelo governo francês. O azul de luxo virou cor do dia a dia.', 'Em A moça com brinco de pérola, de Vermeer, o turbante azul usa ultramarino natural — uma escolha caríssima para um pintor que vivia apertado.', null, null, 'Ultramarine — pigmentos na história da arte', 'historias-da-arte', 2, 'rascunho'
from public.sources s where s.title = 'Pigments through the Ages — Ultramarine' and s.author is not distinct from 'WebExhibits'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'arte-michelangelo-teto', s.id, 'curiosidade', 'Michelangelo pintou o teto da Capela Sistina de pé, com o pescoço torto — e escreveu um poema reclamando', 'Ao contrário da lenda, ele não ficou deitado. Trabalhou em pé num andaime, olhando para cima, entre 1508 e 1512. Num soneto bem-humorado, descreveu a barba apontando para o céu e a tinta pingando no rosto, e disse: “não sou pintor”.', 'Quando estiver num projeto difícil, permita-se reclamar com humor, como Michelangelo — e continue trabalhando. A queixa não precisa ser o fim da obra.', 'Michelangelo se considerava escultor, não pintor. O papa Júlio II, porém, insistiu que ele pintasse o teto da capela, uma superfície de mais de 500 metros quadrados a cerca de 20 metros de altura. Ele mesmo projetou um andaime que se apoiava nas paredes, deixando o chão livre para as cerimônias.

A técnica era o afresco: pintar sobre reboco ainda úmido, que absorve a tinta ao secar. Isso exige rapidez, porque só se pinta a área que será terminada naquele dia. Ele trabalhou durante cerca de quatro anos, com ajudantes no início e praticamente sozinho em grande parte do tempo.

Num soneto enviado a um amigo, Michelangelo se descreveu com o ventre colado ao queixo, a barba virada para o céu, a nuca grudada nas costas e o rosto coberto de tinta. A obra que resultou desse sofrimento inclui A criação de Adão, uma das imagens mais reproduzidas do mundo.', 'Restauradores levaram mais de uma década, entre 1980 e 1994, para limpar séculos de fuligem de velas — e revelaram cores muito mais vivas do que se imaginava.', null, 'Defende, Giovanni, a minha pintura morta e a minha honra, pois não estou em bom lugar, nem sou pintor.', 'Soneto a Giovanni da Pistoia (c. 1509)', 'historias-da-arte', 3, 'rascunho'
from public.sources s where s.title = 'Rime (sonetos)' and s.author is not distinct from 'Michelangelo Buonarroti'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'lin-tupi-portugues', s.id, 'curiosidade', 'Abacaxi, pipoca, capim, jacaré e mingau: você fala tupi todos os dias sem perceber', 'O tupi antigo foi a língua mais falada no litoral do Brasil nos primeiros séculos da colonização. A chamada língua geral era usada por indígenas, portugueses e mestiços. Deixou milhares de palavras no português brasileiro, sobretudo de fauna, flora, comida e lugares.', 'Escolha um nome de lugar perto de você — bairro, rio ou cidade — e procure sua origem. Muitos nomes como Ipanema, Itaquera ou Jabaquara contam como era a paisagem.', 'Quando os portugueses chegaram, encontraram povos de língua tupi em grande parte da costa. Os jesuítas aprenderam a língua, e o padre José de Anchieta publicou uma gramática em 1595. Por cerca de dois séculos, em regiões como São Paulo e a Amazônia, falava-se mais a língua geral de base tupi do que o português no dia a dia.

Em 1758, o Diretório dos Índios, implantado pela política do Marquês de Pombal, impôs o português como língua obrigatória. Mas o vocabulário já tinha se espalhado. Abacaxi vem de “fruta cheirosa”; pipoca, de “estourar a pele”; capim, de “folha fina”; Ipanema, de “água ruim” ou “rio sem peixe”.

A influência aparece até em expressões: “estar de tocaia” ou “ficar jururu”. Na Amazônia, o nheengatu, descendente da língua geral, ainda é falado por milhares de pessoas e é uma das línguas cooficiais do município de São Gabriel da Cachoeira.', 'Itaquera, na zona leste de São Paulo, vem de “pedra dura”; Piracicaba, de “lugar onde o peixe para” — nomes que descrevem o que os primeiros moradores viam.', null, null, 'Verbetes etimológicos e história da língua geral', 'linguas-vivas', 1, 'rascunho'
from public.sources s where s.title = 'Dicionário Houaiss da Língua Portuguesa' and s.author is not distinct from 'Instituto Antônio Houaiss'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'lin-ok-origem', s.id, 'curiosidade', '“OK”, a palavra mais usada do planeta, nasceu de uma piada de jornal em Boston, em 1839', 'Nos anos 1830, jornais americanos brincavam de abreviar frases com erros de propósito. “OK” era “oll korrect”, um jeito errado de escrever “all correct”. A moda passaria — mas uma campanha presidencial salvou a palavra.', 'Desconfie de histórias de origem muito bonitas para palavras. A etimologia real, como no caso de OK, costuma ser mais estranha e mais bem documentada.', 'O linguista Allen Walker Read passou anos vasculhando jornais antigos e, nos anos 1960, desfez dezenas de teorias sobre OK — de que viria do choctaw, do grego, de um biscoito militar. Ele encontrou o primeiro registro conhecido no Boston Morning Post, em março de 1839, dentro da moda das abreviações cômicas, como “KY” para “know yuse” (no use).

A maioria dessas brincadeiras morreu rápido. OK sobreviveu por sorte política. Em 1840, o presidente Martin Van Buren concorria à reeleição e era apelidado de Old Kinderhook, por causa da cidade onde nasceu. Seus apoiadores criaram os “OK Clubs”, e a abreviação ganhou um segundo sentido e se espalhou pelo país.

Depois veio o telégrafo, em que mensagens curtas eram valiosas. OK virou confirmação padrão. Hoje é compreendido em quase todas as línguas e foi uma das primeiras palavras ditas na Lua, nas comunicações da Apollo.', 'Quando você responde “ok” a uma mensagem, está repetindo, sem saber, uma piada de revisão ortográfica de 1839.', null, null, 'OK: The Improbable Story of America''s Greatest Word (2010)', 'linguas-vivas', 2, 'rascunho'
from public.sources s where s.title = 'OK: The Improbable Story of America''s Greatest Word' and s.author is not distinct from 'Allan Metcalf'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'lin-efeito-lingua-estrangeira', s.id, 'curiosidade', 'Você decide de forma mais racional quando pensa numa língua estrangeira', 'Pesquisadores da Universidade de Chicago apresentaram o mesmo dilema a bilíngues, ora na língua materna, ora numa segunda língua. Na língua estrangeira, as pessoas caíram menos em armadilhas de enquadramento e ficaram menos avessas a apostas vantajosas.', 'Diante de uma decisão carregada de emoção, tente descrevê-la por escrito em outra língua que você conhece, mesmo que de forma simples. A distância ajuda a ver os números.', 'Em 2012, Boaz Keysar, Sayuri Hayakawa e Sun Gyu An testaram um problema clássico de Kahneman e Tversky. Uma doença ameaça 600 mil pessoas, e é preciso escolher entre dois tratamentos. Dependendo de como as opções são descritas — vidas “salvas” ou vidas “perdidas” —, as pessoas mudam de escolha, embora os números sejam idênticos. É o efeito de enquadramento.

Quando o problema era apresentado na língua materna, o efeito aparecia forte. Quando era apresentado numa língua estrangeira que os participantes dominavam bem, o efeito praticamente sumia. Em apostas, eles também aceitavam mais ofertas vantajosas, mostrando menos aversão à perda.

A explicação proposta é a distância emocional. A língua materna vem carregada de memórias e associações afetivas; a segunda língua é mais “fria” e deliberada. Isso não torna a pessoa mais inteligente, mas reduz a força de alguns atalhos emocionais.', 'Muitos bilíngues contam que é mais fácil discutir assuntos difíceis, como dinheiro ou conflitos familiares, na segunda língua do que na língua em que cresceram.', null, null, 'Psychological Science, 23(6), 2012', 'linguas-vivas', 3, 'rascunho'
from public.sources s where s.title = 'The foreign-language effect: Thinking in a foreign tongue reduces decision biases' and s.author is not distinct from 'Boaz Keysar, Sayuri Hayakawa e Sun Gyu An'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'mec-asa-aviao', s.id, 'curiosidade', 'A explicação mais comum de por que o avião voa está errada — ou pelo menos incompleta', 'Muita gente aprendeu que o ar por cima da asa “precisa chegar junto” com o ar de baixo e, por isso, corre mais rápido. A NASA chama isso de teoria incorreta. A asa voa porque desvia uma enorme quantidade de ar para baixo — e o ar empurra a asa para cima.', 'Coloque a mão para fora da janela de um carro em movimento, levemente inclinada para cima. A força que empurra sua mão é, em miniatura, a sustentação de uma asa.', 'A explicação dos “tempos iguais” diz que as partículas de ar que se separam na frente da asa precisam se reencontrar atrás. Como o caminho por cima é maior, o ar de cima teria de ir mais rápido, criando menos pressão. O problema: não existe nenhuma lei que obrigue o ar a se reencontrar. Em túneis de vento, o ar de cima chega ao fundo da asa bem antes do de baixo.

O que acontece de fato combina duas descrições corretas. A asa, pela forma e pelo ângulo, desvia o fluxo de ar para baixo. Pela terceira lei de Newton, se a asa empurra ar para baixo, o ar empurra a asa para cima. Ao mesmo tempo, a curvatura do fluxo cria diferenças de pressão — mais baixa em cima, mais alta embaixo —, como descreve o princípio de Bernoulli. São dois lados da mesma física.

Por isso aviões conseguem voar de cabeça para baixo: basta inclinar a asa para continuar empurrando ar na direção certa.', 'Um avião comercial de grande porte, ao decolar, empurra para baixo toneladas de ar por segundo. É esse “vento descendente” que se sente forte perto de helicópteros.', null, null, 'Incorrect Lift Theory', 'fisica-em-movimento', 1, 'rascunho'
from public.sources s where s.title = 'Beginner''s Guide to Aeronautics' and s.author is not distinct from 'NASA Glenn Research Center'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'car-freio-abs', s.id, 'curiosidade', 'Uma roda travada freia pior do que uma roda girando — é por isso que existe o ABS', 'Quando a roda trava e o pneu escorrega, o atrito cai e o carro perde a capacidade de virar. O ABS solta e aperta o freio dezenas de vezes por segundo para manter a roda no limite da aderência, ainda girando.', 'Num carro com ABS, em emergência, pise fundo no freio e mantenha o pé firme, mesmo sentindo o pedal vibrar. A vibração é o sistema funcionando, não um defeito.', 'Entre o pneu e o asfalto existem dois tipos de atrito. O estático, quando a superfície do pneu “agarra” o chão enquanto rola, e o dinâmico, quando ela desliza. Para a maioria dos materiais, o atrito estático é maior do que o dinâmico. Isso significa que uma roda que continua girando, no limite, freia mais do que uma roda travada arrastando.

Há um problema ainda maior: roda travada não esterça. O motorista vira o volante e o carro segue reto. O ABS — sistema antibloqueio — usa sensores em cada roda. Quando detecta que uma delas está prestes a travar, alivia a pressão do freio naquela roda por uma fração de segundo e volta a aplicá-la, num ciclo muito rápido.

No Brasil, o ABS se tornou obrigatório em todos os carros novos a partir de 2014, junto com os airbags frontais. Em pista molhada, a diferença entre frear com e sem ABS pode ser a de desviar ou não de um obstáculo.', 'Antes do ABS, autoescolas ensinavam a “bombear” o pedal: pisar e soltar rapidamente. O sistema faz exatamente isso, mas muito mais rápido e roda por roda.', null, null, 'Capítulo 5 — Atrito estático e cinético', 'fisica-em-movimento', 2, 'rascunho'
from public.sources s where s.title = 'College Physics 2e' and s.author is not distinct from 'OpenStax'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'car-sulcos-pneu', s.id, 'ideia', 'Os sulcos do pneu não são para agarrar o asfalto seco — são canais para expulsar água', 'Pneus de Fórmula 1 para pista seca são lisos. Os sulcos dos pneus de rua existem para escoar a água da chuva. Quando eles ficam rasos, uma lâmina de água se forma sob o pneu, o carro flutua e perde o controle: é a aquaplanagem.', 'Procure o indicador de desgaste (TWI) nos sulcos do seu pneu: um pequeno ressalto no fundo. Se a borracha estiver na altura dele, a profundidade chegou ao limite legal de 1,6 mm. Troque.', 'Em pista seca, quanto mais borracha toca o chão, mais aderência. Por isso pneus de corrida para seco são lisos, os chamados slicks. Na chuva, porém, a água precisa sair de baixo do pneu para que a borracha alcance o asfalto. Os sulcos funcionam como calhas que bombeiam a água para os lados e para trás.

Um pneu de carro de passeio novo costuma ter entre 7 e 8 milímetros de sulco. Com o desgaste, a capacidade de escoar água cai bastante, e a velocidade em que a aquaplanagem começa fica cada vez menor. Na prática, um pneu muito gasto pode aquaplanar em velocidades comuns de estrada.

No Brasil, o Contran fixa 1,6 milímetro como profundidade mínima. Muitos especialistas recomendam trocar antes disso, por volta de 3 milímetros, especialmente em regiões chuvosas. Calibragem correta também ajuda: pneu murcho deforma e não escoa direito.', 'Se o carro parecer “leve” no volante ao passar por uma poça em alta velocidade, é sinal de começo de aquaplanagem: tire o pé do acelerador e não freie bruscamente.', null, null, 'Resolução Contran sobre profundidade mínima dos sulcos', 'fisica-em-movimento', 3, 'rascunho'
from public.sources s where s.title = 'Pneus e segurança' and s.author is not distinct from 'Inmetro'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'sau-cafeina-meia-vida', s.id, 'curiosidade', 'Metade da cafeína do café das quatro da tarde ainda está no seu corpo às nove da noite', 'A cafeína não te dá energia: ela bloqueia o sinal químico de cansaço que o cérebro acumula ao longo do dia. E o corpo demora em média de 4 a 6 horas para eliminar metade dela. O café da tarde pode estar roubando seu sono profundo.', 'Experimente por uma semana um “horário de corte”: nada de café, chá preto, mate ou energético depois das 14h. Repare na qualidade do sono e no cansaço da manhã seguinte.', 'Enquanto você está acordado, o cérebro acumula uma substância chamada adenosina. Quanto mais adenosina, maior a pressão para dormir. A cafeína tem formato parecido e se encaixa nos receptores de adenosina sem ativá-los. A sensação de cansaço some, mas a adenosina continua lá, esperando. Quando o efeito passa, ela atinge os receptores de uma vez — a famosa queda da tarde.

A meia-vida da cafeína varia muito de pessoa para pessoa, por genética, gravidez, uso de anticoncepcionais e tabagismo. Em média, fica entre 4 e 6 horas. Mesmo quem consegue dormir depois de um café noturno costuma ter menos sono profundo, a fase mais reparadora.

A FDA considera que até cerca de 400 miligramas por dia — mais ou menos quatro xícaras de café coado — não costuma causar efeitos perigosos em adultos saudáveis. O horário importa tanto quanto a quantidade.', 'Quem toma um café às 16h e dorme às 23h vai para a cama com algo como metade da dose ainda circulando — um efeito parecido com tomar meia xícara na hora de deitar.', null, null, 'Spilling the Beans: How Much Caffeine is Too Much?', 'corpo-quimica', 1, 'rascunho'
from public.sources s where s.title = 'Consumer Updates' and s.author is not distinct from 'FDA'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'sau-oito-copos', s.id, 'curiosidade', 'A regra dos “oito copos de água por dia” não tem base científica clara — boa parte da sua água vem da comida', 'As Academias Nacionais dos EUA estimam que homens precisam de cerca de 3,7 litros de água por dia e mulheres de 2,7 litros — mas somando tudo: água, outras bebidas e alimentos. Cerca de 20% costuma vir da comida. A sede é, para a maioria das pessoas saudáveis, um bom guia.', 'Use a cor da urina como indicador: amarelo-claro indica boa hidratação. Beba mais em dias quentes, de exercício ou se você é idoso, porque a sede diminui com a idade.', 'A recomendação de oito copos circula há décadas, mas não há estudo que a tenha estabelecido como regra para todos. Em 2004, um painel das Academias Nacionais de Ciências dos EUA revisou as evidências e preferiu falar em ingestão adequada total, incluindo toda a água que entra no corpo.

Frutas, verduras, sopas, leite e até pães contêm água. Melancia e alface são mais de 90% água. Café e chá também contam: o leve efeito diurético da cafeína não anula a hidratação para quem consome regularmente.

O painel concluiu que pessoas saudáveis, na maior parte do tempo, conseguem se manter hidratadas guiadas pela sede e pelo hábito de beber nas refeições. Precisam de atenção especial atletas, trabalhadores em calor intenso, gestantes, lactantes e idosos. Beber água em excesso, em casos raros, também pode ser perigoso.', 'Um prato de arroz, feijão, salada e uma fruta pode fornecer mais de meio litro de água sem que você beba nada.', null, null, 'Dietary Reference Intakes for Water, Potassium, Sodium, Chloride, and Sulfate (2004)', 'corpo-quimica', 2, 'rascunho'
from public.sources s where s.title = 'Dietary Reference Intakes for Water' and s.author is not distinct from 'National Academies of Sciences'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'sau-respiracao-lenta', s.id, 'ideia', 'Expirar devagar é um botão de freio que você carrega no próprio corpo', 'Ao inspirar, o coração acelera levemente; ao expirar, desacelera. Respirar devagar, com expirações longas, favorece o lado do sistema nervoso que acalma. Revisões de estudos associam ritmos de cerca de seis respirações por minuto a mais relaxamento e menos ansiedade.', 'Antes de uma conversa difícil ou na hora de dormir, faça um minuto assim: inspire pelo nariz contando até 4 e solte o ar devagar contando até 6. Repita por cinco ou seis ciclos.', 'O sistema nervoso autônomo tem dois braços. O simpático prepara para lutar ou fugir: acelera o coração e a respiração. O parassimpático, em boa parte pelo nervo vago, faz o oposto: desacelera e ajuda a digerir e descansar. A respiração é uma das poucas funções automáticas que também controlamos de propósito — uma porta de entrada para esse sistema.

A variação natural do batimento a cada respiração se chama arritmia sinusal respiratória. Expirações mais longas reforçam a fase de desaceleração. Uma revisão sistemática de 2018, de Andrea Zaccaro e colegas, reuniu estudos sobre respiração lenta e encontrou associações com mais atividade parassimpática, mais sensação de conforto e relaxamento e menos ansiedade e raiva.

Não é uma cura para transtornos de ansiedade, mas é uma ferramenta imediata, gratuita e sem efeitos colaterais para baixar o volume de um momento tenso.', 'Atiradores e jogadores de basquete costumam soltar o ar devagar antes do disparo ou do lance livre: a mão fica mais firme quando o corpo sai do modo de alerta.', null, null, 'Frontiers in Human Neuroscience, 12, 2018', 'corpo-quimica', 3, 'rascunho'
from public.sources s where s.title = 'How Breath-Control Can Change Your Life: A Systematic Review on Psycho-Physiological Correlates of Slow Breathing' and s.author is not distinct from 'Andrea Zaccaro et al.'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'filo-navio-teseu', s.id, 'pergunta', 'Se trocarem todas as tábuas de um navio, uma por uma, ele ainda é o mesmo navio?', 'Os atenienses conservaram por séculos o navio de Teseu, trocando cada tábua podre por uma nova. Filósofos usavam o caso para discutir identidade. Séculos depois, Hobbes complicou: e se alguém juntasse as tábuas velhas e montasse outro navio? Qual dos dois é o original?', 'Pense em algo que mudou totalmente na sua vida — um time, uma empresa, uma amizade. O que faz com que você ainda chame aquilo pelo mesmo nome? Essa resposta revela o que você considera essencial.', 'Plutarco conta, na Vida de Teseu, que o navio em que o herói voltou de Creta foi preservado pelos atenienses até a época de Demétrio de Falero, por volta de 300 a.C. As tábuas velhas iam sendo retiradas e substituídas, e o navio virou exemplo para filósofos que discutiam coisas que crescem e mudam: uns diziam que continuava o mesmo, outros que não.

No século XVII, Thomas Hobbes acrescentou uma reviravolta. Suponha que alguém guarde todas as tábuas retiradas e, no fim, monte com elas um segundo navio. Agora há dois candidatos: o que manteve a forma e a história contínua, e o que tem todo o material original.

O problema não é só curiosidade de sala de aula. O corpo humano substitui grande parte das suas células ao longo dos anos. Uma banda pode trocar todos os integrantes. Uma empresa troca todos os funcionários. Ainda são os mesmos? A resposta depende de onde você coloca a identidade: na matéria, na forma, na continuidade ou na memória.', 'Quando uma banda famosa sai em turnê sem nenhum integrante original, muitos fãs dizem que não é “a mesma banda”. Outros dizem que é, porque o nome e as músicas continuam. É o navio de Teseu num palco.', 'Você é a mesma pessoa de dez anos atrás? O que exatamente continua igual?', 'O navio era um exemplo para os filósofos na questão das coisas que crescem; uns sustentavam que continuava o mesmo, outros que não era o mesmo.', 'Vida de Teseu, 23', 'quebra-cabecas-filosoficos', 1, 'rascunho'
from public.sources s where s.title = 'Vidas paralelas — Teseu' and s.author is not distinct from 'Plutarco'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'filo-navalha-ockham', s.id, 'ideia', 'Diante de duas explicações, prefira a que precisa de menos suposições — a navalha de Ockham', 'Guilherme de Ockham, frade franciscano do século XIV, defendia que não se deve multiplicar entidades sem necessidade. O princípio ficou conhecido como navalha: corte da explicação tudo o que não for indispensável para explicar os fatos.', 'Quando algo der errado, liste as explicações possíveis e conte quantas suposições cada uma exige. Comece investigando pela mais simples antes de partir para teorias elaboradas.', 'A formulação mais famosa — “as entidades não devem ser multiplicadas além do necessário” — não aparece exatamente assim nos escritos de Ockham. Ela foi consolidada por autores posteriores. Mas a ideia percorre sua obra: se algo pode ser explicado com menos elementos, acrescentar mais é inútil.

Na ciência, a navalha funciona como regra prática, não como lei. Entre duas teorias que explicam os mesmos dados, a mais simples costuma ser mais fácil de testar e menos sujeita a ajustes arbitrários. Copérnico ganhou força em parte porque seu modelo, com o Sol no centro, dispensava muitos ajustes do modelo antigo.

Há um cuidado importante: simples não significa simplista. A navalha diz para não acrescentar suposições sem necessidade, e não que a explicação mais curta é sempre a verdadeira. Às vezes a realidade é complicada. Como teria dito Einstein, as coisas devem ser feitas tão simples quanto possível, mas não mais simples.', 'O computador não liga. Hipótese A: o cabo saiu da tomada. Hipótese B: um vírus raro queimou a placa à noite. Ockham manda verificar o cabo primeiro.', null, null, 'Verbete “William of Ockham”', 'quebra-cabecas-filosoficos', 2, 'rascunho'
from public.sources s where s.title = 'Stanford Encyclopedia of Philosophy' and s.author is not distinct from null
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'filo-galinha-russell', s.id, 'ideia', 'A galinha que foi alimentada todos os dias tinha certeza do futuro — até o dia em que lhe torceram o pescoço', 'Bertrand Russell usou essa imagem para mostrar o problema da indução: o fato de algo ter acontecido muitas vezes não garante que acontecerá de novo. A galinha tinha centenas de provas — e estava errada sobre o que importava.', 'Quando disser “isso sempre funcionou”, pergunte: por que funcionou? Se você não sabe o mecanismo por trás da regularidade, trate sua confiança como provisória.', 'No capítulo sobre indução de Os problemas da filosofia, de 1912, Russell retoma uma dúvida levantada por David Hume no século XVIII. Esperamos que o Sol nasça amanhã porque sempre nasceu. Mas que justificativa lógica temos para passar de “sempre aconteceu” para “vai acontecer”? Nenhuma observação passada, por si só, garante o futuro.

A galinha de Russell resume o risco. Cada dia de comida reforçava a expectativa dela. O dia mais confiante foi justamente o último. Sua experiência não era falsa; era incompleta, porque ela não conhecia a razão pela qual o homem a alimentava.

O ensaísta Nassim Taleb popularizou uma versão com um peru antes do Dia de Ação de Graças para falar de mercados financeiros: anos de estabilidade aumentam a confiança justamente antes de uma quebra. A lição não é desconfiar de tudo, mas lembrar que regularidade sem explicação é uma base frágil.', 'Um investimento que rendeu bem por dez anos seguidos parece seguro. Sem entender de onde vem o rendimento, a sequência pode ser exatamente o que esconde o risco.', null, 'O homem que alimentou a galinha todos os dias de sua vida acaba, por fim, torcendo-lhe o pescoço.', 'Os problemas da filosofia, cap. 6 — Sobre a indução', 'quebra-cabecas-filosoficos', 3, 'rascunho'
from public.sources s where s.title = 'Os problemas da filosofia' and s.author is not distinct from 'Bertrand Russell'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'neg-lei-parkinson', s.id, 'ideia', 'O trabalho se expande até ocupar todo o tempo disponível — a Lei de Parkinson', 'Em 1955, o historiador Cyril Northcote Parkinson notou que a Marinha britânica tinha cada vez menos navios e cada vez mais funcionários administrativos. Sua conclusão irônica virou lei: uma tarefa ocupa exatamente o prazo que você dá a ela.', 'Dê prazos mais curtos — e reais — às suas tarefas. Em vez de “até sexta”, defina “até as 11h de amanhã” e veja quanto da tarefa era, na verdade, enrolação.', 'O ensaio de Parkinson saiu na revista The Economist em tom de humor, mas com números. Entre 1914 e 1928, o número de navios de guerra da Marinha Real caiu cerca de dois terços. No mesmo período, o número de funcionários do Almirantado aumentou quase 80%. Menos coisa para administrar, mais gente administrando.

Parkinson explicou o fenômeno com duas tendências: cada funcionário quer multiplicar subordinados, não rivais; e funcionários criam trabalho uns para os outros. Mas a frase que ficou foi a de abertura: o trabalho se expande de modo a preencher o tempo disponível para sua conclusão.

No dia a dia, a lei aparece quando uma apresentação que poderia ser feita em duas horas consome a semana inteira porque o prazo é sexta. A tarefa vai ganhando revisões, formatações e reuniões. Prazos curtos e explícitos forçam a separar o essencial do enfeite.', 'Quem precisa sair de casa em 15 minutos consegue tomar banho, se vestir e tomar café. No domingo sem pressa, as mesmas coisas levam duas horas.', null, null, 'The Economist, 19 de novembro de 1955', 'leis-das-organizacoes', 1, 'rascunho'
from public.sources s where s.title = 'Parkinson''s Law' and s.author is not distinct from 'Cyril Northcote Parkinson'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'neg-principio-peter', s.id, 'ideia', 'Em toda hierarquia, as pessoas tendem a ser promovidas até chegar ao cargo em que são incompetentes', 'O Princípio de Peter, de 1969, diz que quem vai bem num cargo é promovido, até chegar a um posto em que não vai bem — e ali fica. Pesquisas com dados reais de empresas encontraram sinais disso: os melhores vendedores, promovidos a gerentes, tendiam a ser gerentes piores.', 'Antes de aceitar ou oferecer uma promoção, pergunte: o novo cargo exige as mesmas habilidades do atual? Se não, crie formas de testar essas habilidades antes da mudança.', 'Laurence J. Peter e Raymond Hull escreveram O Princípio de Peter como sátira, mas a lógica é séria. Promoções costumam premiar o desempenho no cargo atual. Só que o cargo seguinte exige outras habilidades. O melhor programador pode não saber liderar programadores. O melhor professor pode não saber dirigir uma escola.

Em 2019, os economistas Alan Benson, Danielle Li e Kelly Shue analisaram dados de mais de 200 empresas americanas. Os vendedores com melhor desempenho tinham mais chance de ser promovidos a gerentes. Mas, uma vez gerentes, suas equipes tendiam a vender menos do que as equipes de gerentes que tinham sido vendedores medianos.

Algumas empresas respondem criando duas trilhas de carreira: uma técnica, em que especialistas sobem de nível e de salário sem precisar gerenciar ninguém, e uma de gestão, para quem quer e sabe liderar.', 'Um ótimo mecânico vira chefe da oficina e passa o dia com planilhas e escalas, insatisfeito, enquanto os carros mais difíceis ficam com mecânicos menos experientes.', null, null, 'The Quarterly Journal of Economics, 134(4), 2019', 'leis-das-organizacoes', 2, 'rascunho'
from public.sources s where s.title = 'Promotions and the Peter Principle' and s.author is not distinct from 'Alan Benson, Danielle Li e Kelly Shue'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'neg-lei-goodhart-ratos', s.id, 'curiosidade', 'Hanói pagava por rabo de rato para acabar com a praga — e as pessoas começaram a criar ratos', 'Em 1902, a administração colonial francesa de Hanói ofereceu uma recompensa por cada rabo de rato entregue. Logo apareceram ratos sem rabo andando pela cidade — vivos, para continuar se reproduzindo. Quando uma medida vira meta, ela deixa de ser uma boa medida.', 'Ao criar uma meta para alguém ou para você, pergunte: qual é o jeito mais preguiçoso de bater esse número sem resolver o problema de verdade? Se existir, ajuste a meta.', 'Hanói tinha acabado de ganhar um sistema moderno de esgoto, que acabou se tornando um paraíso para ratos, em meio ao medo da peste bubônica. Primeiro, o governo contratou caçadores. Depois, para ampliar o esforço, ofereceu um pagamento por rato morto, pedindo apenas o rabo como prova. O historiador Michael Vann documentou o que aconteceu: caçadores cortavam os rabos e soltavam os ratos, e houve relatos de criação de ratos para lucrar com o programa.

O economista Charles Goodhart formulou em 1975 a ideia que leva seu nome, pensando em indicadores de política monetária. A antropóloga Marilyn Strathern resumiu de forma mais popular: quando uma medida se torna uma meta, ela deixa de ser uma boa medida.

Isso acontece em qualquer organização. Metas de número de ligações atendidas geram ligações encerradas às pressas. Metas de linhas de código geram código inchado. O número sobe; o objetivo real fica para trás.', 'Um hospital cobrado pelo tempo de espera no pronto-socorro pode “resolver” o indicador transferindo pacientes para corredores de outra ala, onde o relógio não conta.', null, null, 'French Colonial History, 4, 2003', 'leis-das-organizacoes', 3, 'rascunho'
from public.sources s where s.title = 'Of Rats, Rice, and Race: The Great Hanoi Rat Massacre' and s.author is not distinct from 'Michael G. Vann'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'nat-polvo-tres-coracoes', s.id, 'curiosidade', 'O polvo tem três corações, sangue azul e a maior parte dos seus neurônios nos braços', 'Um polvo tem cerca de 500 milhões de neurônios — algo próximo de um cão —, e aproximadamente dois terços deles ficam nos oito braços. Cada braço consegue tocar, provar e reagir com certa independência do cérebro central.', 'Da próxima vez que pensar em inteligência, lembre do polvo: ela pode ser organizada de jeitos muito diferentes do nosso. Vale para animais — e também para equipes de pessoas.', 'Dois dos três corações do polvo bombeiam sangue pelas brânquias; o terceiro, para o resto do corpo. O sangue é azul porque usa hemocianina, uma molécula com cobre, para transportar oxigênio, em vez da hemoglobina com ferro que deixa o nosso sangue vermelho. A hemocianina funciona melhor em águas frias e com pouco oxigênio.

O sistema nervoso é o mais surpreendente. Com a maior parte dos neurônios espalhada pelos braços, cada braço processa informações localmente: as ventosas sentem textura e sabor, e o braço pode decidir parte dos movimentos sozinho. O cérebro central dá ordens gerais, como “pegue aquele caranguejo”, e os braços resolvem os detalhes.

Polvos abrem potes, escapam de aquários, usam cascas de coco como abrigo portátil e mudam cor e textura da pele em frações de segundo. Fazem tudo isso vivendo, na maioria das espécies, só um ou dois anos.', 'Pesquisadores já observaram braços de polvo recém-separados do corpo ainda reagindo a toques e tentando agarrar comida — a inteligência estava, em parte, no próprio braço.', null, null, 'Octopus — Smithsonian Ocean', 'animais-incriveis', 1, 'rascunho'
from public.sources s where s.title = 'Smithsonian Ocean' and s.author is not distinct from 'Smithsonian Institution'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'nat-tardigrados-espaco', s.id, 'curiosidade', 'Um animal de meio milímetro sobreviveu ao vácuo do espaço — os tardígrados, os “ursos-d''água”', 'Em 2007, cientistas mandaram tardígrados desidratados para a órbita da Terra num satélite e os expuseram ao vácuo do espaço por dez dias. De volta, reidratados, muitos voltaram a se mexer e até a se reproduzir.', 'Observe musgo úmido com uma lupa forte ou microscópio simples: tardígrados vivem em quase todo lugar, inclusive em musgos de muros e calçadas da sua cidade.', 'Os tardígrados têm oito patinhas com garras e se movem devagar, o que lhes rendeu o apelido de ursos-d''água. Medem geralmente menos de um milímetro e vivem em musgos, líquens, solo, rios e oceanos.

O segredo da resistência é um estado chamado criptobiose. Quando o ambiente seca, o tardígrado expulsa quase toda a água do corpo, encolhe numa forma chamada tun e praticamente para o metabolismo. Proteínas especiais protegem suas células e seu DNA. Nesse estado, aguenta temperaturas próximas do zero absoluto, calor acima da fervura por pouco tempo e doses de radiação que matariam um ser humano.

No experimento da missão europeia FOTON-M3, liderado por K. Ingemar Jönsson, os tardígrados que ficaram expostos ao vácuo sobreviveram. Os que receberam também a radiação ultravioleta solar completa tiveram sobrevivência muito menor, mas alguns ainda resistiram. Foi a primeira vez que se mostrou um animal sobrevivendo à exposição direta ao espaço.', 'Um tardígrado seco guardado num pedaço de musgo de museu por anos pode, em alguns casos, voltar à atividade depois de umedecido.', null, null, 'Current Biology, 18(17), 2008', 'animais-incriveis', 2, 'rascunho'
from public.sources s where s.title = 'Tardigrades survive exposure to space in low Earth orbit' and s.author is not distinct from 'K. Ingemar Jönsson et al.'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'nat-corvos-ferramentas', s.id, 'curiosidade', 'Uma corva chamada Betty dobrou um arame em forma de gancho para pescar comida — sem ninguém ensinar', 'Em 2002, pesquisadores de Oxford viram Betty, uma corva da Nova Caledônia, pegar um arame reto, dobrá-lo e usar o gancho para tirar um balde de comida de dentro de um tubo. Na natureza, essa espécie já fabrica ganchos com galhos e folhas.', 'Na próxima vez que vir corvos, gralhas ou pássaros parecidos, observe por alguns minutos como eles resolvem problemas de comida. Animais urbanos são laboratórios de inteligência ao ar livre.', 'Os corvos da Nova Caledônia, uma ilha no Pacífico, são famosos por fabricar ferramentas. Em 1996, o biólogo Gavin Hunt descreveu na revista Nature como eles cortam folhas de pandano em formatos padronizados e moldam galhos em ganchos para tirar larvas de buracos nas árvores. Diferentes populações têm estilos diferentes de ferramentas, o que alguns pesquisadores interpretam como uma forma de tradição.

O caso de Betty ficou famoso porque o material era novo. No laboratório, o colega dela pegou o único gancho disponível. Restou um arame reto. Betty encaixou a ponta numa fresta, dobrou e criou o gancho de que precisava, repetindo o feito em vários testes.

Corvos e gralhas têm cérebros grandes em relação ao corpo e se saem bem em testes de planejamento e memória. Alguns estudos mostram que conseguem reconhecer rostos humanos específicos e lembrar quem os ameaçou.', 'Em algumas cidades, gralhas largam nozes duras na rua para que carros as quebrem, e esperam o sinal fechar para buscar o miolo com segurança.', null, null, 'Science, 297(5583), 2002', 'animais-incriveis', 3, 'rascunho'
from public.sources s where s.title = 'Shaping of Hooks in New Caledonian Crows' and s.author is not distinct from 'Alex Weir, Jackie Chappell e Alex Kacelnik'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'hab-regra-dois-minutos', s.id, 'ideia', 'Se leva menos de dois minutos, faça agora: anotar e voltar depois custa mais do que resolver', 'David Allen, criador do método GTD, propôs uma regra simples para lidar com a caixa de entrada: qualquer ação que possa ser feita em menos de dois minutos deve ser feita na hora em que aparece. Guardar, lembrar e retomar sairia mais caro do que fazer.', 'Hoje, aplique a regra à sua caixa de e-mails ou mensagens: responda na hora tudo que leva menos de dois minutos e arquive. O resto vira tarefa com prazo, não um peso solto na cabeça.', 'No livro A arte de fazer acontecer, de 2001, David Allen descreve um sistema para tirar compromissos da cabeça e colocá-los num lugar confiável. Um dos passos é processar tudo o que chega: e-mails, papéis, ideias, pedidos. Para cada item, a pergunta é: qual é a próxima ação?

Aí entra a regra dos dois minutos. Se a próxima ação é rápida — responder “sim”, assinar um formulário, marcar uma reunião —, o custo de registrá-la, lembrar dela, abrir de novo e reentender o contexto é maior do que o tempo de simplesmente fazê-la. O limite de dois minutos é aproximado; o princípio é comparar o custo de executar com o custo de administrar.

A regra tem um efeito psicológico: dezenas de pequenas pendências abertas ocupam a mente e geram uma sensação constante de atraso. Fechá-las rapidamente libera atenção para o trabalho que exige concentração.', 'A conta de luz chega no aplicativo. Pagar agora leva 40 segundos. Deixar “para depois” gera um lembrete, uma preocupação, e às vezes uma multa.', null, null, 'A arte de fazer acontecer (2001), cap. 6', 'foco-e-tempo', 1, 'rascunho'
from public.sources s where s.title = 'A arte de fazer acontecer (Getting Things Done)' and s.author is not distinct from 'David Allen'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'hab-custo-troca-tarefa', s.id, 'curiosidade', 'Alternar entre tarefas pode consumir até 40% do seu tempo produtivo', 'Fazer duas coisas ao mesmo tempo, para o cérebro, quase sempre é trocar rápido entre elas. E cada troca tem um custo: reorientar a atenção, lembrar onde parou, ativar as regras da outra tarefa. Pesquisadores mediram esse custo em laboratório.', 'Reserve blocos de pelo menos 30 minutos para uma única tarefa importante, com notificações desligadas. Agrupe tarefas pequenas parecidas em outro bloco.', 'Em 2001, Joshua Rubinstein, David Meyer e Jeffrey Evans publicaram experimentos em que participantes alternavam entre tarefas, como resolver contas e classificar formas geométricas. Sempre que trocavam, perdiam tempo. A perda era maior quando as tarefas eram mais complexas ou menos familiares.

Os autores descreveram dois estágios. Primeiro, a mudança de objetivo: decidir fazer outra coisa. Depois, a ativação das regras: desligar as instruções da tarefa anterior e ligar as da nova. Cada troca custa pouco, às vezes frações de segundo, mas o custo se acumula. Segundo a Associação Americana de Psicologia, citando Meyer, esses pequenos bloqueios podem custar até 40% do tempo produtivo de alguém.

Há ainda o resíduo de atenção: parte da mente continua presa à tarefa anterior, especialmente quando ela ficou inacabada. Responder “só uma mensagem” no meio de um texto difícil sai mais caro do que parece.', 'Escrever um relatório parando a cada notificação pode levar a tarde toda. O mesmo relatório, num bloco de 90 minutos sem interrupção, muitas vezes fica pronto antes do almoço.', null, null, 'Journal of Experimental Psychology: Human Perception and Performance, 27(4), 2001', 'foco-e-tempo', 2, 'rascunho'
from public.sources s where s.title = 'Multitasking: Switching costs' and s.author is not distinct from 'American Psychological Association'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'hab-pomodoro', s.id, 'ideia', 'Um timer de cozinha em forma de tomate inspirou um dos métodos de foco mais usados do mundo', 'No fim dos anos 1980, o estudante italiano Francesco Cirillo não conseguia se concentrar. Pegou um timer de cozinha em forma de tomate — pomodoro, em italiano — e se desafiou a estudar só até ele tocar. Nascia a técnica de blocos de 25 minutos com pausas curtas.', 'Escolha uma tarefa que você vem adiando. Ligue um timer de 25 minutos e trabalhe só nela. Quando tocar, faça 5 minutos de pausa longe da tela. Depois de quatro blocos, descanse uns 20 minutos.', 'A técnica Pomodoro tem regras simples. Você escolhe uma tarefa, liga o timer e trabalha até ele tocar, sem trocar de atividade. Se surgir uma ideia ou distração, anota num papel e volta ao trabalho. No fim, faz uma pausa curta. A cada quatro pomodoros, faz uma pausa mais longa.

O método funciona por vários motivos. O prazo curto reduz a sensação de que a tarefa é enorme: qualquer um aguenta 25 minutos. O timer transforma o tempo em algo visível, o que combate a procrastinação. E as pausas programadas evitam a fadiga que leva a pegar o celular “só um pouquinho”.

Cirillo também usava os pomodoros como unidade de medida: estimar quantos blocos uma tarefa vai levar e comparar com o real ajuda a planejar melhor. Muita gente ajusta o tamanho — 50 minutos de trabalho e 10 de pausa, por exemplo. O essencial é o compromisso com um bloco de foco único.', 'Um estudante que diz “vou estudar a tarde toda” costuma render pouco. Com oito pomodoros marcados, ele sabe quanto estudou e quando pode parar sem culpa.', null, null, 'The Pomodoro Technique', 'foco-e-tempo', 3, 'rascunho'
from public.sources s where s.title = 'The Pomodoro Technique' and s.author is not distinct from 'Francesco Cirillo'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'cien-bacterias-corpo', s.id, 'curiosidade', 'Você carrega mais ou menos uma bactéria para cada célula humana — e não dez, como se dizia', 'Por décadas, livros repetiram que havia dez bactérias para cada célula humana no corpo. Em 2016, cientistas refizeram a conta: cerca de 38 trilhões de bactérias para uns 30 trilhões de células humanas. A proporção é próxima de um para um.', 'Cuide da sua flora intestinal com o básico que a ciência apoia: variedade de vegetais, fibras, alimentos fermentados e uso de antibióticos só quando receitados.', 'O número de dez para um veio de uma estimativa grosseira feita nos anos 1970 e foi repetido sem ser verificado. Ron Sender, Shai Fuchs e Ron Milo, do Instituto Weizmann, em Israel, refizeram o cálculo com dados atuais sobre o volume do intestino e a densidade de bactérias em cada trecho dele.

O resultado: algo como 38 trilhões de bactérias, a grande maioria no intestino grosso, para cerca de 30 trilhões de células humanas. Curiosamente, quase 85% das nossas células, em número, são glóbulos vermelhos, pequenos e muito numerosos. Em massa, as bactérias pesam apenas uns 200 gramas.

Os autores brincaram que cada ida ao banheiro pode inverter a proporção por algumas horas, já que uma evacuação elimina uma parte considerável das bactérias intestinais. O dado não diminui a importância delas: a microbiota ajuda a digerir fibras, produz vitaminas e treina o sistema imunológico.', 'O cheiro, a digestão de certos alimentos e até a resposta a alguns medicamentos variam de pessoa para pessoa em parte por causa das bactérias diferentes que cada um carrega.', null, null, 'PLOS Biology, 14(8), 2016', 'do-que-somos-feitos', 1, 'rascunho'
from public.sources s where s.title = 'Revised Estimates for the Number of Human and Bacteria Cells in the Body' and s.author is not distinct from 'Ron Sender, Shai Fuchs e Ron Milo'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'cien-poeira-estrelas', s.id, 'curiosidade', 'O cálcio dos seus ossos e o ferro do seu sangue foram fabricados dentro de estrelas que explodiram', 'Logo depois do Big Bang, o universo tinha quase só hidrogênio e hélio. Carbono, oxigênio, cálcio e ferro foram forjados depois, no interior das estrelas. Quando elas morreram, espalharam esses elementos pelo espaço — e, bilhões de anos depois, eles formaram a Terra e você.', 'Olhe para um objeto de ouro ou para o seu próprio braço e lembre: esses átomos têm bilhões de anos e já estiveram em lugares muito distantes. Às vezes, uma perspectiva cósmica diminui o tamanho dos problemas do dia.', 'As estrelas funcionam como fornalhas nucleares. No núcleo, a pressão e a temperatura são tão altas que núcleos de hidrogênio se fundem em hélio, liberando a energia que nos chega como luz do Sol. Estrelas maiores continuam o processo, fundindo hélio em carbono, carbono em oxigênio e assim por diante, até o ferro.

O ferro é um ponto final: fundi-lo consome energia em vez de liberar. Quando uma estrela muito massiva acumula ferro no núcleo, ela colapsa e explode como supernova. Elementos ainda mais pesados, como o ouro e a platina, se formam em eventos extremos como supernovas e colisões de estrelas de nêutrons, detectadas pela primeira vez em 2017.

O carbono das suas células, o oxigênio que você respira, o cálcio dos ossos e o ferro do sangue passaram por esse ciclo. Como disse o astrônomo Carl Sagan, somos feitos de material estelar.', 'O ouro de uma aliança muito provavelmente surgiu na colisão de duas estrelas de nêutrons, antes de a Terra existir.', null, null, 'Stars — How do stars form and evolve?', 'do-que-somos-feitos', 2, 'rascunho'
from public.sources s where s.title = 'NASA Science — Stars' and s.author is not distinct from 'NASA'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'cien-atomo-vazio', s.id, 'curiosidade', 'Se um átomo fosse do tamanho de um estádio de futebol, o núcleo seria uma ervilha no meio do campo', 'Quase toda a massa de um átomo está no núcleo, que é cerca de 100 mil vezes menor do que o átomo inteiro. O resto é espaço ocupado por uma nuvem de elétrons. Você, a cadeira e o chão são, em volume, quase totalmente vazios.', 'Quando apertar a mão de alguém, lembre que os átomos de vocês não se “tocam”: o que você sente é a repulsão elétrica entre as nuvens de elétrons. Física a cada cumprimento.', 'Em 1909, sob orientação de Ernest Rutherford, os físicos Hans Geiger e Ernest Marsden dispararam partículas alfa contra uma folha finíssima de ouro. A maioria atravessou como se não houvesse nada, mas algumas ricochetearam em ângulos grandes. Rutherford comparou a surpresa a disparar um projétil de artilharia num papel de seda e vê-lo voltar.

A explicação, publicada em 1911: o átomo tem um núcleo minúsculo e denso, com carga positiva, cercado de muito espaço vazio onde ficam os elétrons. O núcleo mede algo da ordem de um centésimo de milésimo do diâmetro do átomo.

Se isso é verdade, por que não atravessamos as paredes? Porque as nuvens de elétrons se repelem com força enorme quando se aproximam, e porque elétrons não podem ocupar o mesmo estado ao mesmo tempo. A solidez que sentimos é efeito de forças, não de matéria compacta.', 'Se fosse possível remover todo o espaço vazio dos átomos de todos os seres humanos, toda a humanidade caberia num volume parecido com o de um cubo de açúcar — extremamente pesado.', null, null, 'Capítulo 2.2 — Evolução da teoria atômica', 'do-que-somos-feitos', 3, 'rascunho'
from public.sources s where s.title = 'Chemistry 2e' and s.author is not distinct from 'OpenStax'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'dia-pao-geladeira', s.id, 'curiosidade', 'Guardar pão na geladeira faz ele envelhecer mais rápido — no freezer, ele quase para no tempo', 'O pão não fica duro só porque seca. O amido, que se desorganizou no forno, volta lentamente a se cristalizar e endurece o miolo. Esse processo é mais rápido em temperaturas de geladeira. No freezer, praticamente para.', 'Para pão que vai durar mais de um dia, fatie e congele. Na hora de comer, leve direto à torradeira ou ao forno: o calor desfaz parte da cristalização e devolve a maciez.', 'Quando a massa assa, os grânulos de amido absorvem água, incham e perdem sua estrutura organizada. É isso que deixa o miolo macio. Ao esfriar, as moléculas de amido começam a se reagrupar em estruturas mais ordenadas e cristalinas, empurrando a água para fora. Os químicos chamam isso de retrogradação.

A retrogradação é mais rápida em temperaturas pouco acima de zero, justamente a faixa da geladeira. O pão refrigerado pode endurecer várias vezes mais rápido do que o pão guardado em temperatura ambiente. No freezer, a água congela e as moléculas quase não se movem, então o processo fica praticamente suspenso.

O lado bom é que a retrogradação é reversível em parte. Aquecer o pão acima de uns 60 °C desfaz os cristais por algum tempo. Por isso o pão amanhecido melhora na chapa — mas endurece de novo, mais rápido, quando esfria.', 'Um pão de forma deixado na geladeira fica seco e farelento em dois dias. O mesmo pão congelado e tostado depois de duas semanas parece quase fresco.', null, null, 'On Food and Cooking, cap. sobre pães', 'ciencia-da-cozinha-2', 1, 'rascunho'
from public.sources s where s.title = 'On Food and Cooking' and s.author is not distinct from 'Harold McGee'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'dia-maca-escurece', s.id, 'curiosidade', 'A maçã cortada escurece porque está se defendendo — e o limão desarma essa defesa', 'Ao cortar a fruta, você rompe células e mistura uma enzima com compostos chamados polifenóis, na presença de oxigênio. A reação gera pigmentos marrons, parecidos com a melanina da nossa pele. Ácido, frio e falta de ar desaceleram tudo.', 'Para servir frutas cortadas sem escurecer, passe um pouco de suco de limão ou deixe-as alguns minutos em água com um pouco de limão. Para guacamole, cubra a superfície com filme encostado na pasta.', 'A enzima responsável é a polifenoloxidase. Na fruta inteira, ela fica separada dos polifenóis dentro das células. Quando a faca, uma batida ou a mordida rompe essas células, os dois se encontram, o oxigênio do ar entra na reação e os polifenóis se transformam em compostos que se unem em pigmentos escuros.

Para a planta, isso parece ser um mecanismo de defesa: os compostos formados ajudam a proteger a área ferida contra microrganismos e insetos. Para nós, é só uma maçã com cara de velha. O sabor muda pouco no começo.

O suco de limão age de duas formas. Sua acidez reduz a atividade da enzima, e a vitamina C reage com os compostos intermediários antes que eles virem pigmento. A refrigeração deixa a enzima mais lenta, e cozinhar a fruta a destrói. Por isso maçã cozida não escurece do mesmo jeito.', 'Batatas cortadas também escurecem pelo mesmo motivo. Cozinheiros as deixam submersas em água fria até a hora de usar, cortando o contato com o oxigênio.', null, null, 'On Food and Cooking, cap. sobre frutas e vegetais', 'ciencia-da-cozinha-2', 2, 'rascunho'
from public.sources s where s.title = 'On Food and Cooking' and s.author is not distinct from 'Harold McGee'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'dia-pipoca-estoura', s.id, 'curiosidade', 'Cada grão de pipoca é uma panela de pressão que explode a cerca de 180 °C', 'O grão de milho-pipoca tem uma casca dura e impermeável e um pouco de água no interior. Quando aquece, essa água vira vapor e a pressão sobe até cerca de nove vezes a pressão atmosférica. A casca cede de uma vez e o amido se expande em espuma.', 'Guarde o milho de pipoca em pote bem fechado. Se ele secar demais, sobram muitos “piruás”. Um truque caseiro é deixar o milho alguns dias num pote fechado com um pouco de umidade.', 'Nem todo milho estoura. O milho-pipoca tem a casca externa, o pericarpo, muito mais resistente e pouco permeável. Isso impede que o vapor escape aos poucos, como aconteceria num grão comum. O ideal é que o grão tenha cerca de 13% a 14% de umidade.

Na panela, conforme a temperatura passa dos 100 °C, a água interna vira vapor, mas não tem por onde sair. O amido do interior se gelatiniza com o calor e a umidade. Por volta de 180 °C, a pressão interna fica tão alta que a casca se rompe de uma vez. O vapor se expande violentamente, o amido gelatinizado infla como espuma e solidifica ao esfriar.

O estalo característico vem da liberação súbita do vapor. Grãos com a casca rachada ou secos demais deixam o vapor escapar aos poucos, não estouram e viram os piruás no fundo da panela.', 'Uma xícara de milho cru pode virar mais de dez xícaras de pipoca, porque cada grão se expande muitas vezes o próprio volume.', null, null, 'Everyday Mysteries — What makes popcorn pop?', 'ciencia-da-cozinha-2', 3, 'rascunho'
from public.sources s where s.title = 'Everyday Mysteries' and s.author is not distinct from 'Biblioteca do Congresso dos EUA'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'hist-tordesilhas', s.id, 'curiosidade', 'Você fala português e não espanhol por causa de uma linha imaginária traçada em 1494', 'Dois anos depois da chegada de Colombo à América, Portugal e Espanha assinaram o Tratado de Tordesilhas. Uma linha a 370 léguas a oeste de Cabo Verde dividiria o mundo: o que fosse descoberto a leste seria português. Um pedaço do que viria a ser o Brasil ficou desse lado.', 'Ao olhar um mapa, pergunte quais fronteiras são naturais e quais foram negociadas numa mesa. Quase sempre, o mapa conta mais sobre acordos do que sobre geografia.', 'Em 1493, o papa Alexandre VI, espanhol de origem, publicou bulas que favoreciam a Espanha, com uma linha a 100 léguas de Cabo Verde. O rei de Portugal, Dom João II, ameaçou ir à guerra e conseguiu renegociar diretamente com os reis espanhóis. O acordo, assinado na cidade de Tordesilhas, empurrou a linha para 370 léguas a oeste.

Na época, ninguém sabia exatamente onde a linha passava, porque não havia como medir longitude com precisão. Historiadores ainda discutem se Portugal já desconfiava da existência de terras na região. Seis anos depois, em 1500, a frota de Pedro Álvares Cabral chegou à costa da Bahia, do lado português.

Nos séculos seguintes, bandeirantes, missionários e criadores de gado avançaram muito além da linha. O Tratado de Madri, de 1750, substituiu Tordesilhas pelo princípio de que a terra pertence a quem efetivamente a ocupa. Foi assim que o Brasil chegou a um território muito maior do que a linha original previa.', 'A linha de Tordesilhas passava aproximadamente por Belém, no norte, e por Laguna, em Santa Catarina, no sul. Cidades como Cuiabá, Manaus e Porto Velho estariam do lado espanhol.', null, null, 'Tratado de Tordesilhas, 7 de junho de 1494', 'brasil-por-tras', 1, 'rascunho'
from public.sources s where s.title = 'Tratado de Tordesilhas' and s.author is not distinct from 'Wikisource'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'hist-revolta-vacina', s.id, 'curiosidade', 'Em 1904, o Rio de Janeiro viveu uma semana de barricadas contra uma vacina obrigatória', 'O médico Oswaldo Cruz convenceu o governo a tornar obrigatória a vacina contra a varíola. Agentes podiam entrar nas casas para vacinar. Boatos, desconfiança e revolta com as reformas urbanas explodiram em novembro: bondes queimados, trincheiras nas ruas e o estado de sítio.', 'Quando uma política certa encontrar resistência, olhe para a forma como foi feita, e não só para o conteúdo. Explicar, ouvir e respeitar as pessoas muda o resultado.', 'No começo do século XX, o Rio era a capital do país e sofria com febre amarela, peste bubônica e varíola. O prefeito Pereira Passos demolia cortiços para abrir avenidas, expulsando milhares de pobres do centro. Oswaldo Cruz, à frente da saúde pública, combatia mosquitos e ratos com brigadas sanitárias que entravam nas casas.

A lei da vacinação obrigatória, de outubro de 1904, foi a gota d''água. Circulavam boatos de que a vacina causava doenças ou que os vacinadores desrespeitariam as mulheres ao aplicá-la nos braços e coxas. Opositores políticos aproveitaram o clima. Entre 10 e 16 de novembro, a cidade viveu confrontos violentos, com dezenas de mortos e centenas de presos.

O governo recuou na obrigatoriedade. Em 1908, uma nova epidemia de varíola matou milhares de pessoas no Rio, e a procura pela vacina aumentou. A ciência estava certa; a forma de implementar, autoritária, alimentou a revolta.', 'Campanhas modernas de vacinação bem-sucedidas, como as do Zé Gotinha, apostaram no contrário: convencimento, simpatia e confiança, em vez de imposição.', null, null, 'A Revolta da Vacina (1984)', 'brasil-por-tras', 2, 'rascunho'
from public.sources s where s.title = 'A Revolta da Vacina: mentes insanas em corpos rebeldes' and s.author is not distinct from 'Nicolau Sevcenko'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'hist-brasilia-constituicao', s.id, 'curiosidade', 'Brasília foi prevista na Constituição de 1891 — e demorou 69 anos para sair do papel', 'A primeira Constituição da República já reservava uma área no Planalto Central para a futura capital. Uma missão demarcou o terreno em 1892. Só nos anos 1950 Juscelino Kubitschek transformou a ideia em obra — inaugurada em abril de 1960, em pouco mais de três anos e meio.', 'Se você tem um projeto antigo parado, pergunte o que faltou: não a ideia, mas um prazo, um responsável e uma decisão. Às vezes é isso que separa 69 anos de 41 meses.', 'A ideia de levar a capital para o interior é ainda mais antiga: aparece em textos do período colonial e de José Bonifácio, que até sugeriu o nome Brasília. O objetivo era ocupar o centro do país, até então pouco povoado, e afastar a sede do governo do litoral.

A Constituição de 1891, no artigo 3º, destinou ao futuro Distrito Federal uma zona de 14.400 quilômetros quadrados no Planalto Central. Em 1892, a Missão Cruls, liderada pelo astrônomo Luís Cruls, demarcou o famoso Quadrilátero Cruls. Depois disso, o assunto foi sendo adiado por décadas.

Juscelino fez da capital a meta-síntese de seu plano de governo. Com projeto urbanístico de Lúcio Costa e arquitetura de Oscar Niemeyer, milhares de trabalhadores, os candangos, ergueram a cidade a partir de 1956. Brasília foi inaugurada em 21 de abril de 1960 e, em 1987, se tornou Patrimônio Mundial da Unesco.', 'Visto de cima, o Plano Piloto de Lúcio Costa lembra um avião ou um pássaro: o Eixo Monumental é o corpo, e as asas Sul e Norte concentram as quadras residenciais.', null, null, 'Constituição de 1891, art. 3º', 'brasil-por-tras', 3, 'rascunho'
from public.sources s where s.title = 'Constituição da República dos Estados Unidos do Brasil (1891)' and s.author is not distinct from 'Planalto — Presidência da República'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'com-efeito-ben-franklin', s.id, 'ideia', 'Quer que alguém goste mais de você? Peça um pequeno favor a essa pessoa', 'Benjamin Franklin conta que conquistou um rival político pedindo emprestado um livro raro da biblioteca dele. O homem emprestou, Franklin devolveu com um bilhete de agradecimento, e os dois viraram amigos. Experimentos posteriores encontraram efeito parecido.', 'Com alguém com quem a relação está fria, peça uma ajuda pequena e genuína: uma indicação, uma opinião, um livro. Agradeça de forma específica depois.', 'Na Autobiografia, Franklin descreve um colega da Assembleia da Pensilvânia que se opunha a ele. Em vez de bajulá-lo, Franklin escreveu pedindo emprestado um livro que sabia ser raro na biblioteca do homem. O livro veio, foi devolvido uma semana depois com um agradecimento caloroso, e na reunião seguinte o rival o tratou com uma cortesia inédita. Franklin tirou uma máxima: quem já te fez uma gentileza estará mais disposto a fazer outra do que alguém que você ajudou.

Em 1969, os psicólogos Jon Jecker e David Landy testaram a ideia. Participantes que, ao final de um experimento, foram convidados a devolver o dinheiro que tinham ganho como favor pessoal ao pesquisador passaram a gostar mais dele do que os que não receberam o pedido.

Uma explicação é a dissonância cognitiva: se ajudei alguém, minha mente tende a concluir que gosto dessa pessoa, para manter a coerência entre o que faço e o que sinto.', 'Um novo funcionário que pede ao colega mais experiente uma dica sobre o sistema costuma criar mais vínculo do que outro que tenta impressionar mostrando que já sabe tudo.', null, 'Aquele que uma vez te fez uma gentileza estará mais pronto a te fazer outra do que aquele a quem tu mesmo obsequiaste.', 'Autobiografia, parte 3', 'influencia-real', 1, 'rascunho'
from public.sources s where s.title = 'Autobiografia' and s.author is not distinct from 'Benjamin Franklin'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'com-mito-mehrabian', s.id, 'curiosidade', '“93% da comunicação não é verbal” é um mito — e o próprio autor do estudo vive desmentindo', 'A regra dos 7% palavras, 38% tom de voz e 55% linguagem corporal vem de estudos de Albert Mehrabian, nos anos 1960. Mas os experimentos testavam só a reação a palavras isoladas que expressavam sentimentos. Mehrabian alerta que os números não valem para a comunicação em geral.', 'Prepare o conteúdo com cuidado — ele importa muito. Use tom e postura para reforçar a mensagem, especialmente quando falar de sentimentos, quando a incoerência entre palavra e tom é percebida rapidamente.', 'Em 1967, Mehrabian e colegas fizeram dois experimentos. Em um, participantes ouviam palavras únicas, como “querido” ou “terrível”, faladas em tons positivos, neutros ou negativos, e julgavam o sentimento do falante. No outro, combinavam tom de voz com fotos de expressões faciais. Quando palavra e tom se contradiziam, o tom e o rosto pesavam mais.

A partir daí, a fórmula 7-38-55 se espalhou por cursos de oratória e vendas como se valesse para qualquer conversa. Se fosse verdade, daria para entender 93% de uma palestra em língua estrangeira só olhando para o palestrante. Mehrabian esclarece em seu site que as equações só se aplicam quando alguém comunica sentimentos e atitudes, e há incoerência entre palavras e sinais não verbais.

A lição verdadeira é mais útil: quando o que você diz e como você diz não combinam, as pessoas acreditam no como. Mas o conteúdo continua sendo a base da comunicação.', 'Alguém diz “tudo bem, não estou chateado” de braços cruzados e voz seca. Aqui o estudo se aplica: o ouvinte acredita no tom. Numa aula de física, porém, o conteúdo é quase tudo.', null, null, 'Silent Messages (1971) e esclarecimentos do autor', 'influencia-real', 2, 'rascunho'
from public.sources s where s.title = 'Silent Messages — A Wealth of Information About Nonverbal Communication' and s.author is not distinct from 'Albert Mehrabian'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'com-historias-estatisticas', s.id, 'ideia', 'Depois de uma série de discursos, 63% lembravam de uma história — e só 5% de uma estatística', 'Num exercício em Stanford, estudantes fizeram discursos curtos de um minuto. Dez minutos depois, os colegas tentavam lembrar o que tinham ouvido. Quase todos usaram números, poucos contaram histórias. Mas as histórias foram as que ficaram na memória.', 'Na próxima apresentação, troque um gráfico por uma história de uma pessoa real. Depois use o número para mostrar que aquela história não é exceção.', 'Os irmãos Chip e Dan Heath descrevem o exercício no livro Ideias que colam. Chip, professor em Stanford, dividia a turma em grupos que defendiam posições sobre um tema de políticas públicas, cada aluno falando por um minuto. Em média, cada discurso tinha cerca de 2,5 estatísticas; só um em cada dez alunos contava uma história.

Depois de uma pausa, ele pedia que todos escrevessem o que lembravam. Resultado: 63% lembravam de alguma história contada, e apenas 5% lembravam de alguma estatística específica. Os oradores mais fluentes nem sempre foram os mais lembrados; os que contaram histórias, sim.

Histórias funcionam porque trazem pessoas, conflito e consequência, e o cérebro simula o que ouve. Números, sozinhos, são abstratos. O ideal é combinar: a história prende e dá sentido; o dado mostra a escala e dá credibilidade.', '“Mil pessoas morrem por mês em acidentes de trânsito na cidade” informa. “O João saiu para comprar pão e não voltou” comove. Juntas, as duas frases convencem.', null, null, 'Ideias que colam (2007), cap. 6', 'influencia-real', 3, 'rascunho'
from public.sources s where s.title = 'Ideias que colam (Made to Stick)' and s.author is not distinct from 'Chip Heath e Dan Heath'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'cien-luz-passado', s.id, 'curiosidade', 'Quando você olha para o céu, está vendo o passado: a luz do Sol tem 8 minutos de idade', 'A luz viaja a quase 300 mil quilômetros por segundo, mas o universo é tão grande que isso ainda leva tempo. A luz do Sol leva cerca de 8 minutos e 20 segundos para chegar. A da estrela mais próxima depois dele, mais de quatro anos.', 'Numa noite limpa, procure as Três Marias, no cinturão de Órion. A luz que chega aos seus olhos saiu dessas estrelas antes de existir a escrita na Terra.', 'A distância média entre a Terra e o Sol é de cerca de 150 milhões de quilômetros. Dividindo pela velocidade da luz, chega-se a pouco mais de oito minutos. Se o Sol se apagasse agora, continuaríamos vendo sua luz e sentindo sua gravidade por esses oito minutos.

A estrela mais próxima depois do Sol, Proxima Centauri, fica a cerca de 4,2 anos-luz. Um ano-luz é a distância que a luz percorre em um ano, quase 9,5 trilhões de quilômetros. Muitas estrelas visíveis a olho nu estão a centenas ou milhares de anos-luz. Vemos cada uma como era quando a luz partiu.

Telescópios funcionam, por isso, como máquinas do tempo. O telescópio espacial James Webb observa galáxias cuja luz saiu há mais de 13 bilhões de anos, quando o universo tinha poucas centenas de milhões de anos. Olhar longe é olhar para trás.', 'Quando um astronauta na Lua falava com a Terra, havia um atraso de mais de um segundo em cada direção: era o tempo da luz, e do rádio, percorrer cerca de 384 mil quilômetros.', null, null, 'What is a light-year?', 'espaco-perto-e-longe', 1, 'rascunho'
from public.sources s where s.title = 'NASA Science' and s.author is not distinct from 'NASA'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'cien-iss-16-nasceres', s.id, 'curiosidade', 'Os astronautas da Estação Espacial veem cerca de 16 nasceres do Sol por dia', 'A Estação Espacial Internacional orbita a cerca de 400 quilômetros de altura, a uns 28 mil quilômetros por hora. Ela dá uma volta completa na Terra a cada 90 minutos aproximadamente. Isso significa um nascer e um pôr do sol a cada volta.', 'Procure no site “Spot the Station”, da NASA, quando a estação vai passar sobre a sua cidade. Ela aparece como um ponto brilhante que cruza o céu em poucos minutos, sem piscar.', 'Para se manter em órbita, a estação precisa ir rápido o bastante para que, enquanto cai em direção à Terra, a curvatura do planeta “fuja” debaixo dela. Na altitude em que está, essa velocidade é de cerca de 7,7 quilômetros por segundo. Assim, ela completa aproximadamente 16 voltas por dia.

Para os astronautas, isso significa alternar entre 45 minutos de luz e 45 de escuridão. Por isso a rotina a bordo segue um horário fixo, o tempo universal coordenado, e não a luz do Sol. Eles usam máscaras e cortinas para dormir, e iluminação controlada para ajudar o relógio biológico.

A flutuação a bordo não acontece porque não há gravidade. A 400 quilômetros, a gravidade ainda é cerca de 90% da que sentimos no chão. Os astronautas flutuam porque estão em queda livre constante, junto com a estação — a mesma sensação de um elevador despencando, só que contínua.', 'Em um dia de trabalho de oito horas na estação, um astronauta passa por cerca de cinco dias e cinco noites do ponto de vista da luz.', null, null, 'International Space Station — Facts and Figures', 'espaco-perto-e-longe', 2, 'rascunho'
from public.sources s where s.title = 'International Space Station' and s.author is not distinct from 'NASA'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'cien-voyager-disco', s.id, 'curiosidade', 'Lançada em 1977, a Voyager 1 está a mais de 24 bilhões de km e ainda conversa com a Terra', 'A sonda passou por Júpiter e Saturno e, em 2012, se tornou o primeiro objeto humano a entrar no espaço interestelar. Hoje, um sinal de rádio dela leva cerca de um dia para chegar até aqui. A bordo, há um disco de ouro com sons e imagens da Terra.', 'Pense em algo que você construiria hoje para durar 50 anos. A Voyager foi projetada para uma missão de cinco e ainda funciona: margem, simplicidade e manutenção cuidadosa fazem coisas durarem.', 'As sondas Voyager 1 e 2 foram lançadas em 1977 para aproveitar um alinhamento raro dos planetas externos. A Voyager 1 enviou imagens históricas de Júpiter e Saturno. Em 1990, a pedido de Carl Sagan, virou a câmera para trás e fotografou a Terra a cerca de 6 bilhões de quilômetros: o famoso Pálido Ponto Azul.

A sonda é alimentada por geradores que transformam em eletricidade o calor do decaimento de plutônio. A potência cai um pouco a cada ano, e os engenheiros vêm desligando instrumentos para economizar energia. Os computadores de bordo têm memória minúscula para os padrões atuais, e a equipe ainda resolve falhas enviando comandos que levam quase um dia para chegar.

Cada Voyager leva um Disco de Ouro com saudações em 55 línguas, músicas de várias culturas, sons da natureza e imagens codificadas, além de instruções gravadas de como tocá-lo. É uma mensagem numa garrafa lançada no oceano cósmico.', 'O disco inclui uma saudação em português: “Paz e felicidade a todos”, gravada entre dezenas de outras línguas.', null, null, 'Voyager — Mission Status e The Golden Record', 'espaco-perto-e-longe', 3, 'rascunho'
from public.sources s where s.title = 'Voyager' and s.author is not distinct from 'NASA Jet Propulsion Laboratory'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'din-custo-afundado', s.id, 'ideia', 'O dinheiro que já foi gasto não volta — então ele não deveria decidir o que você faz agora', 'Num estudo, pessoas compraram por engano duas viagens no mesmo fim de semana: uma de US$ 100, outra de US$ 50, mais divertida. Só podiam ir a uma. A maioria escolheu a mais cara, embora gostasse mais da outra. Isso é a falácia do custo afundado.', 'Diante de um projeto, curso ou investimento que não está dando certo, pergunte: “se eu não tivesse gastado nada até aqui, começaria isso hoje?”. Se a resposta for não, considere parar.', 'Em 1985, Hal Arkes e Catherine Blumer publicaram uma série de experimentos sobre o que chamaram de efeito do custo afundado. No mais famoso, participantes imaginavam ter comprado uma viagem de esqui de US$ 100 para Michigan e outra de US$ 50 para Wisconsin, que achavam que seria mais agradável. As datas coincidiam e nenhuma era reembolsável. Mais da metade escolheu Michigan, a mais cara e menos desejada.

O raciocínio correto olha só para frente: o dinheiro das duas viagens já foi embora de qualquer jeito. Escolher a pior viagem não recupera nada; só acrescenta um fim de semana menos divertido ao prejuízo.

O efeito também é chamado de falácia do Concorde, porque os governos britânico e francês continuaram investindo no avião supersônico mesmo quando ficou claro que ele nunca daria lucro. Governos, empresas e pessoas persistem em erros porque abandonar parece admitir desperdício.', 'Ficar até o fim de um filme ruim no cinema porque “já paguei o ingresso” troca uma hora livre por uma hora entediante. O ingresso já estava perdido.', null, null, 'Organizational Behavior and Human Decision Processes, 35(1), 1985', 'decisoes-de-bolso', 1, 'rascunho'
from public.sources s where s.title = 'The psychology of sunk cost' and s.author is not distinct from 'Hal Arkes e Catherine Blumer'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'din-efeito-chamariz', s.id, 'curiosidade', 'Uma opção que ninguém escolhe pode mudar o que todo mundo escolhe — o efeito chamariz', 'Uma revista oferecia assinatura digital por US$ 59, impressa por US$ 125 e digital + impressa também por US$ 125. Ninguém escolhia só a impressa. Mas, com ela presente, 84% optavam pelo pacote completo. Sem ela, a maioria preferia a digital, mais barata.', 'Quando vir três opções de preço, procure a que parece existir só para fazer outra parecer vantajosa. Depois compare apenas as opções que você realmente consideraria.', 'O economista comportamental Dan Ariely encontrou esse anúncio da revista The Economist e o testou com estudantes do MIT, relatando o caso no livro Previsivelmente irracional. Com as três opções, 16 em cada 100 escolheram a digital, nenhum a impressa sozinha e 84 o pacote completo. Quando a opção impressa foi retirada, 68 escolheram a digital e 32 o pacote.

A opção impressa funcionava como chamariz. Ela era claramente pior do que o pacote completo, de mesmo preço. Essa comparação fácil fazia o pacote parecer um ótimo negócio, e as pessoas deixavam de comparar com a opção digital, mais barata.

O efeito aparece em pipocas de cinema, em que o tamanho médio custa quase o mesmo que o grande, em planos de celular e em cardápios. A opção chamariz não precisa vender nada: ela só precisa estar lá para empurrar a escolha.', 'Pipoca pequena por R$ 18, média por R$ 27 e grande por R$ 29. A média existe principalmente para que a grande pareça uma pechincha.', null, null, 'Previsivelmente irracional (2008), cap. 1', 'decisoes-de-bolso', 2, 'rascunho'
from public.sources s where s.title = 'Previsivelmente irracional' and s.author is not distinct from 'Dan Ariely'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'din-contabilidade-mental', s.id, 'ideia', 'Todo real vale um real — mas a gente trata o dinheiro como se estivesse em potes separados', 'Quem perde um ingresso de R$ 100 hesita em comprar outro; quem perde uma nota de R$ 100 a caminho do show compra o ingresso sem pensar muito. O prejuízo é igual. O economista Richard Thaler chamou isso de contabilidade mental.', 'Use os potes a seu favor: separe automaticamente uma parte do salário para a reserva no dia em que ele cai. Mas, ao decidir uma compra, lembre que dinheiro de bônus ou de restituição vale o mesmo que o do salário.', 'Thaler, que recebeu o Nobel de Economia em 2017, mostrou que as pessoas criam contas mentais para o dinheiro: aluguel, lazer, presente, dinheiro achado. Na teoria econômica, dinheiro é fungível — uma nota pode substituir qualquer outra. Na prática, tratamos cada pote com regras diferentes.

No exemplo clássico, baseado em pesquisas de Kahneman e Tversky, perder o ingresso parece transformar o show em algo que custa R$ 200, porque a perda entra na conta “show”. Perder a nota entra numa conta genérica, e o show continua custando R$ 100.

A contabilidade mental explica por que gastamos sem culpa o dinheiro da restituição do imposto, mantemos dinheiro na poupança enquanto pagamos juros altos no cartão, ou gastamos mais com cartão do que com dinheiro vivo. Ela também pode ajudar: potes bem definidos, como “reserva de emergência”, protegem o dinheiro de ser usado por impulso.', 'Ter R$ 5 mil na poupança rendendo pouco e, ao mesmo tempo, uma dívida de R$ 3 mil no rotativo é contabilidade mental cara: os juros da dívida superam muito o rendimento.', null, null, 'Journal of Behavioral Decision Making, 12(3), 1999', 'decisoes-de-bolso', 3, 'rascunho'
from public.sources s where s.title = 'Mental accounting matters' and s.author is not distinct from 'Richard Thaler'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'sau-luz-manha', s.id, 'ideia', 'A luz da manhã acerta o relógio do seu corpo — e ajuda você a dormir melhor à noite', 'Seu corpo tem um relógio interno de cerca de 24 horas, guiado principalmente pela luz. Luz forte de manhã sinaliza o começo do dia; escuridão à noite libera melatonina. Telas e lâmpadas fortes à noite confundem esse sinal.', 'Nos primeiros 30 minutos depois de acordar, passe alguns minutos ao ar livre ou perto de uma janela clara. À noite, diminua as luzes e o brilho das telas uma hora antes de dormir.', 'No cérebro, um pequeno grupo de neurônios chamado núcleo supraquiasmático funciona como relógio central. Ele recebe sinais de células especiais da retina, muito sensíveis à luz, especialmente aos tons azulados. Com base nesse sinal, ajusta os ritmos circadianos: temperatura do corpo, hormônios, fome e sono.

A luz do dia, mesmo nublado, é muito mais intensa do que a luz de ambientes internos. Recebê-la de manhã ajuda a antecipar o relógio, fazendo o sono chegar mais cedo à noite. À noite, a escuridão permite que a glândula pineal libere melatonina, o hormônio que sinaliza ao corpo que é hora de dormir. Luz forte nesse horário, incluindo telas, atrasa essa liberação.

O Instituto Nacional de Ciências Médicas Gerais dos EUA explica que desalinhamentos desse relógio, como no trabalho em turnos e no jet lag, estão ligados a problemas de sono e de saúde. A regularidade de horários é tão importante quanto a quantidade de sono.', 'Quem toma o café da manhã na varanda e evita o celular na cama costuma notar, depois de alguns dias, que pega no sono com mais facilidade.', null, null, 'Circadian Rhythms — fact sheet', 'relogio-do-corpo', 1, 'rascunho'
from public.sources s where s.title = 'National Institute of General Medical Sciences' and s.author is not distinct from 'NIH'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'sau-cochilo-nasa', s.id, 'curiosidade', 'Um cochilo de cerca de 26 minutos melhorou o desempenho de pilotos em 34%, num estudo da NASA', 'Pesquisadores da NASA estudaram pilotos em voos longos. Os que tiveram uma oportunidade de cochilar em voo — de 40 minutos, com uma média de 26 de sono — mostraram melhor tempo de reação e mais alerta. O cochilo curto evita a sonolência do sono profundo.', 'Se precisar cochilar, faça entre 10 e 25 minutos, de preferência no começo da tarde. Coloque um alarme. Cochilos longos ou perto da noite podem atrapalhar o sono noturno.', 'Em 1995, Mark Rosekind e colegas do centro de pesquisa Ames, da NASA, publicaram um estudo com tripulações em voos transpacíficos. Um grupo podia, em turnos, descansar 40 minutos na cabine durante o cruzeiro; o outro não. Os pilotos que descansaram dormiram em média uns 26 minutos.

Comparados ao grupo sem cochilo, eles tiveram desempenho 34% melhor em testes de tempo de reação e quase o dobro de alerta fisiológico, com menos episódios de microssono no fim do voo. Os resultados ajudaram a criar programas de descanso controlado em companhias aéreas de vários países.

O segredo é o tamanho. Cochilos curtos ficam nas fases leves do sono. Cochilos mais longos podem entrar no sono profundo, e acordar dele dá aquela sensação pesada e confusa chamada inércia do sono. O começo da tarde é ideal porque coincide com uma queda natural do alerta no ritmo circadiano.', 'Um motorista que sente sono na estrada ganha mais segurança parando para cochilar 20 minutos num posto do que tomando outro café e seguindo viagem.', null, null, 'NASA Technical Memorandum 108839 (1995)', 'relogio-do-corpo', 2, 'rascunho'
from public.sources s where s.title = 'Crew Factors in Flight Operations IX: Effects of Planned Cockpit Rest on Crew Performance and Alertness in Long-Haul Operations' and s.author is not distinct from 'Mark Rosekind et al. (NASA)'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'sau-quarto-fresco', s.id, 'ideia', 'Para pegar no sono, seu corpo precisa esfriar — um quarto mais fresco ajuda nisso', 'Ao longo da noite, a temperatura interna do corpo cai um pouco, e essa queda faz parte do sinal de que é hora de dormir. Quartos quentes atrapalham o processo. Especialistas em sono costumam recomendar um ambiente fresco, por volta de 18 a 20 graus.', 'Tente deixar o quarto mais fresco e escuro na hora de dormir. Um banho morno uma ou duas horas antes também ajuda: depois dele, o corpo perde calor pela pele e esfria mais rápido.', 'A temperatura do corpo segue o ritmo circadiano: sobe durante o dia e começa a cair no começo da noite, chegando ao mínimo nas horas antes de acordar. Para isso, o corpo dilata os vasos sanguíneos das mãos e dos pés e libera calor pela pele. É por isso que pés quentes, paradoxalmente, ajudam a dormir: são sinal de que o calor está saindo.

Se o ambiente está quente demais, o corpo tem dificuldade de perder esse calor. O resultado é demorar mais para dormir, acordar mais vezes e ter menos sono profundo. Em ondas de calor, a qualidade do sono cai para muita gente.

O banho morno antes de deitar parece contraditório, mas funciona: ele aquece a pele, os vasos se dilatam e, ao sair, o corpo perde calor rapidamente. Uma revisão de estudos de 2019 associou banhos quentes cerca de uma a duas horas antes de dormir a adormecer mais rápido.', 'Muita gente dorme melhor no inverno ou em noites de chuva — não é só o barulho da chuva, é a temperatura mais favorável.', null, null, 'Best Temperature for Sleep', 'relogio-do-corpo', 3, 'rascunho'
from public.sources s where s.title = 'Sleep Foundation' and s.author is not distinct from 'Sleep Foundation'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'mec-geladeira-calor', s.id, 'curiosidade', 'A geladeira não produz frio: ela tira calor de dentro e joga para fora, por trás', 'Um fluido refrigerante circula num ciclo fechado. Dentro da geladeira, ele evapora e absorve calor dos alimentos. O compressor o comprime e o empurra para a grade traseira, onde ele se condensa e libera esse calor para a cozinha.', 'Deixe alguns centímetros entre a parte de trás da geladeira e a parede, e limpe a poeira da grade de vez em quando. Calor que não escapa faz o motor trabalhar mais e gastar mais energia.', 'O princípio é o mesmo que você sente ao sair da piscina num dia de vento: a água evaporando na pele rouba calor e dá frio. Líquidos absorvem calor ao evaporar e liberam calor ao condensar.

Na geladeira, o refrigerante passa por uma válvula e entra em tubos finos dentro do compartimento, a baixa pressão. Ali evapora e absorve o calor do interior. O vapor vai para o compressor, que aumenta sua pressão e temperatura. Então ele passa pela serpentina de trás, o condensador, onde libera calor para o ar da cozinha e volta a ser líquido. O ciclo recomeça.

Por isso a parte de trás da geladeira fica quente, e por isso deixar a porta aberta para “refrescar a cozinha” não funciona: o calor retirado de um lado volta pelo outro, somado ao calor do motor. O ar-condicionado usa o mesmo ciclo, mas com o condensador do lado de fora da casa.', 'Colocar panela quente direto na geladeira faz o compressor trabalhar muito. Esperar a comida chegar à temperatura ambiente, por pouco tempo, economiza energia.', null, null, 'Capítulo 15 — Termodinâmica: bombas de calor e refrigeradores', 'maquinas-de-casa', 1, 'rascunho'
from public.sources s where s.title = 'College Physics 2e' and s.author is not distinct from 'OpenStax'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'mec-panela-pressao', s.id, 'curiosidade', 'Na panela de pressão, a água ferve a cerca de 120 °C — por isso o feijão fica pronto tão rápido', 'Ao nível do mar, a água ferve a 100 °C. Se a pressão aumenta, ela precisa de mais energia para virar vapor e ferve a uma temperatura maior. A panela de pressão prende o vapor, a pressão interna sobe e a água chega a cerca de 120 °C.', 'Nunca force a abertura da panela antes de a pressão sair. E mantenha a válvula e a borracha limpas: é por elas que a panela controla a pressão com segurança.', 'Ferver é o momento em que a pressão do vapor da água se iguala à pressão do ar que a empurra de cima. Com mais pressão por cima, a água precisa ficar mais quente para chegar a esse ponto. Na panela de pressão doméstica, a pressão interna fica cerca de uma atmosfera acima da externa, quase o dobro.

Com a água a uns 120 °C em vez de 100 °C, as reações que amolecem os alimentos acontecem bem mais rápido. Feijão, grão-de-bico e carnes duras, que levariam horas numa panela comum, ficam prontos numa fração do tempo, economizando gás.

O efeito contrário acontece em lugares altos. Em La Paz, na Bolívia, a mais de 3.600 metros de altitude, a pressão do ar é menor e a água ferve perto de 87 °C. Cozinhar macarrão ou feijão ali sem panela de pressão demora muito mais.', 'Montanhistas no alto do Everest não conseguem fazer um bom chá: a água ferve a cerca de 70 °C, quente demais para a mão, fria demais para extrair bem as folhas.', null, null, 'Capítulo 13 — Mudanças de fase e pressão de vapor', 'maquinas-de-casa', 2, 'rascunho'
from public.sources s where s.title = 'College Physics 2e' and s.author is not distinct from 'OpenStax'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'mec-ar-inverter', s.id, 'ideia', 'O ar-condicionado inverter economiza porque não fica ligando e desligando — ele desacelera', 'Aparelhos convencionais funcionam em tudo ou nada: o compressor liga na potência máxima, esfria o ambiente e desliga, repetindo o ciclo. O inverter ajusta a velocidade do compressor e mantém a temperatura com menos esforço, gastando menos energia.', 'Use o ar entre 23 °C e 25 °C, com portas e janelas fechadas e filtros limpos. Cada grau a menos no termostato aumenta o consumo. No inverter, evite desligar e ligar toda hora em períodos curtos.', 'O compressor é a parte que mais gasta energia num ar-condicionado. No modelo convencional, ele só tem uma velocidade. Quando o ambiente esquenta acima da temperatura escolhida, ele liga a todo vapor; quando esfria abaixo, desliga. Cada partida exige um pico de energia, e a temperatura oscila.

No modelo inverter, um circuito eletrônico varia a frequência da corrente que alimenta o motor do compressor, mudando sua velocidade. No início, ele trabalha forte para esfriar rápido; depois, desacelera e mantém um ritmo baixo, compensando apenas o calor que entra. Funciona como um carro em velocidade de cruzeiro, em vez de acelerar e frear sem parar.

O Procel e o Inmetro classificam a eficiência dos aparelhos em etiquetas de A a E. A economia do inverter em relação a um convencional varia com o uso, mas costuma ser maior para quem deixa o ar ligado por muitas horas seguidas.', 'Quem usa o ar a noite inteira no quarto tende a ver diferença clara na conta de luz ao trocar um aparelho antigo convencional por um inverter de boa classificação.', null, null, 'Selo Procel e etiquetagem de condicionadores de ar', 'maquinas-de-casa', 3, 'rascunho'
from public.sources s where s.title = 'Programa Nacional de Conservação de Energia Elétrica' and s.author is not distinct from 'Procel'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'psi-marshmallow-revisto', s.id, 'curiosidade', 'O famoso “teste do marshmallow” foi refeito — e o autocontrole explicou bem menos do que se pensava', 'Nos anos 1960 e 70, crianças que esperavam para ganhar dois marshmallows em vez de um tiveram, anos depois, melhores resultados escolares. Em 2018, um estudo maior e mais diverso refez a análise: levando em conta renda e ambiente familiar, o efeito encolheu muito.', 'Desconfie de estudos famosos que prometem prever o futuro de alguém com um único teste. Pergunte: quem participou, quantas pessoas, e o resultado foi repetido?', 'Walter Mischel conduziu os experimentos originais em uma creche da Universidade Stanford. As crianças podiam comer um doce imediatamente ou esperar alguns minutos sozinhas e ganhar dois. Estudos de acompanhamento sugeriram que as que esperaram mais tiveram, na adolescência, notas melhores em exames. A história virou símbolo do poder do autocontrole.

O problema: a amostra original era pequena e formada sobretudo por filhos de professores e funcionários da universidade. Em 2018, Tyler Watts, Greg Duncan e Haonan Quan usaram dados de cerca de 900 crianças de origens variadas. A associação entre esperar e o desempenho posterior apareceu, mas cerca de metade menor, e caiu ainda mais quando consideraram renda, escolaridade dos pais e ambiente em casa.

Uma interpretação é que esperar depende de confiar que a promessa será cumprida. Para uma criança acostumada a promessas quebradas ou à escassez, pegar o doce agora pode ser uma escolha racional.', 'Num estudo de 2013, crianças que antes viram um adulto cumprir uma promessa esperaram bem mais pelo segundo doce do que as que viram o adulto não cumprir.', null, null, 'Psychological Science, 29(7), 2018', 'ciencia-que-revisou', 1, 'rascunho'
from public.sources s where s.title = 'Revisiting the Marshmallow Test' and s.author is not distinct from 'Tyler Watts, Greg Duncan e Haonan Quan'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'psi-placebo-aberto', s.id, 'curiosidade', 'Um placebo pode funcionar mesmo quando o paciente sabe que é placebo', 'Em 2010, pesquisadores de Harvard deram a pacientes com síndrome do intestino irritável pílulas avisando claramente: são de açúcar, sem princípio ativo. Ainda assim, esse grupo relatou melhora maior dos sintomas do que o grupo que não recebeu nada.', 'Rituais de cuidado — rotina, atenção, a expectativa de melhorar — têm efeito real sobre como você se sente. Use-os a seu favor, sem substituir tratamentos com eficácia comprovada.', 'O efeito placebo costuma ser explicado pelo engano: o paciente acredita que tomou um remédio e, por isso, sente melhora. O estudo de Ted Kaptchuk e colegas desafiou essa ideia. Os 80 participantes foram divididos em dois grupos. Um recebeu frascos rotulados como placebo, com a explicação de que pílulas sem princípio ativo às vezes produzem melhora por processos mente-corpo. O outro ficou sem tratamento, com o mesmo nível de atenção da equipe.

Após três semanas, o grupo do placebo aberto relatou melhora significativamente maior. Estudos posteriores encontraram efeitos semelhantes em dor lombar crônica e outras condições, sobretudo em sintomas subjetivos, como dor e desconforto.

Os pesquisadores sugerem que o ritual de tomar o comprimido, a relação com a equipe e o condicionamento do corpo à ideia de tratamento contam. O placebo não cura doenças como infecções ou tumores, mas pode aliviar como sentimos os sintomas.', 'Muitas pessoas sentem alívio da dor de cabeça minutos depois de tomar um analgésico, antes que ele tenha tempo de ser absorvido. Parte do alívio vem do próprio gesto de se tratar.', null, null, 'PLOS ONE, 5(12), 2010', 'ciencia-que-revisou', 2, 'rascunho'
from public.sources s where s.title = 'Placebos without Deception: A Randomized Controlled Trial in Irritable Bowel Syndrome' and s.author is not distinct from 'Ted Kaptchuk et al.'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'psi-dunning-kruger', s.id, 'ideia', 'Quem sabe pouco tende a superestimar o quanto sabe — e quem sabe muito tende a se subestimar', 'Em 1999, David Dunning e Justin Kruger testaram estudantes em lógica, gramática e humor. Os que tiveram as piores notas se colocaram, em média, acima da metade da turma. Faltava a eles justamente a habilidade necessária para perceber os próprios erros.', 'Ao aprender algo novo, peça feedback cedo e a pessoas mais experientes. A sensação de “já entendi tudo” no começo é o momento de mais cuidado.', 'No estudo, os participantes do quartil inferior — os 25% com pior desempenho — estimaram estar por volta do percentil 60. Para Dunning e Kruger, o problema é duplo: quem tem pouca habilidade numa área erra e, ao mesmo tempo, não tem o conhecimento necessário para reconhecer que errou. Os melhores, por outro lado, tendiam a subestimar um pouco sua posição, porque imaginavam que o que era fácil para eles também seria para os outros.

O efeito virou meme, frequentemente com um gráfico de “pico da estupidez” que não aparece no artigo original. Há também críticas estatísticas: parte do padrão pode surgir de regressão à média e de todo mundo tender a se colocar acima da média. Estudos posteriores mantêm a ideia central, mas com efeito menor e mais nuances.

A lição útil continua: competência inclui saber avaliar a própria competência. E essa capacidade melhora quando aprendemos mais.', 'Quem acabou de aprender a dirigir costuma se sentir pronto para estradas difíceis. Motoristas experientes, ao contrário, falam mais dos próprios limites.', null, null, 'Journal of Personality and Social Psychology, 77(6), 1999', 'ciencia-que-revisou', 3, 'rascunho'
from public.sources s where s.title = 'Unskilled and unaware of it' and s.author is not distinct from 'Justin Kruger e David Dunning'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'hist-muralha-espaco', s.id, 'curiosidade', 'A Grande Muralha da China não é visível a olho nu do espaço — o primeiro astronauta chinês confirmou', 'A muralha é muito comprida, mas estreita: em geral, tem poucos metros de largura e é da cor do terreno ao redor. Em 2003, Yang Liwei, primeiro astronauta da China, disse não tê-la visto da órbita. Estradas e cidades iluminadas são bem mais fáceis de enxergar.', 'Quando ouvir um “fato” muito repetido, pergunte quem o verificou e como. Mitos sobrevivem justamente porque ninguém precisa checar para repeti-los.', 'A ideia de que a Muralha seria a única obra humana visível da Lua circulava antes mesmo de qualquer viagem espacial. Da Lua, a cerca de 384 mil quilômetros, não se distingue nenhuma construção humana. Da órbita baixa, a uns 400 quilômetros, enxergar a muralha seria como tentar ver um fio de cabelo a mais de três quilômetros de distância.

A largura típica é de cinco a dez metros, e os materiais — terra batida, pedra, tijolo — se confundem com montanhas e desertos ao redor. A declaração de Yang Liwei, após o voo da Shenzhou 5, causou debate na China e levou até a revisões em livros didáticos.

Astronautas já registraram a muralha em fotografias com lentes potentes e em condições ideais de luz. Mas, a olho nu, rodovias largas, aeroportos, represas e as luzes das cidades à noite aparecem com muito mais facilidade.', 'Da Estação Espacial, os astronautas reconhecem com facilidade o Rio de Janeiro e São Paulo à noite, pelas manchas de luz, mas não ruas ou prédios isolados.', null, null, 'Great Wall of China — visibility from space', 'mitos-da-historia', 1, 'rascunho'
from public.sources s where s.title = 'NASA Earth Observatory' and s.author is not distinct from 'NASA'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'hist-vikings-chifres', s.id, 'curiosidade', 'Os vikings não usavam capacetes com chifres — a ideia nasceu num figurino de ópera do século XIX', 'Nenhum capacete com chifres foi encontrado em sítios da Era Viking. O único capacete viking quase completo, achado na Noruega, é arredondado e simples. A imagem popular ganhou força em 1876, com os figurinos da ópera O Anel do Nibelungo, de Wagner.', 'Quando uma imagem do passado parecer “óbvia”, pergunte de onde ela veio. Muitas vezes, ela foi criada por artistas e filmes séculos depois.', 'A Era Viking vai, aproximadamente, do fim do século VIII ao século XI. Os escandinavos dessa época eram navegadores, comerciantes, colonos e guerreiros. Em combate, chifres seriam péssima ideia: pesados, desajeitados e fáceis de agarrar ou acertar.

O capacete de Gjermundbu, descoberto em 1943 na Noruega e datado do século X, é de ferro, arredondado, com uma proteção para os olhos e o nariz. Muitos guerreiros provavelmente nem tinham capacete de metal, caro demais. Capacetes com chifres de fato existiram na Escandinávia, mas da Idade do Bronze, mais de mil anos antes, e provavelmente para rituais.

No século XIX, o romantismo nórdico idealizou o passado viking. O figurinista Carl Emil Doepler vestiu personagens da ópera de Wagner com capacetes de chifres e asas para a estreia em Bayreuth, em 1876. A imagem pegou e foi reforçada por ilustrações, desenhos animados e times esportivos.', 'O time de futebol americano Minnesota Vikings tem um capacete com chifres no uniforme — uma homenagem a Wagner, mais do que aos vikings reais.', null, null, 'Viking helmets — Museu de História Cultural de Oslo', 'mitos-da-historia', 2, 'rascunho'
from public.sources s where s.title = 'Did Vikings really wear horned helmets?' and s.author is not distinct from 'Encyclopaedia Britannica'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'hist-napoleao-altura', s.id, 'curiosidade', 'Napoleão não era baixinho: media cerca de 1,69 m, na média ou um pouco acima para a época', 'Na autópsia, sua altura foi registrada como 5 pés e 2 polegadas — mas em medidas francesas, que eram maiores que as inglesas. Convertida, dá cerca de 1,69 m. A fama de baixinho veio de caricaturas britânicas e do apelido carinhoso “o pequeno cabo”.', 'Ao comparar números de fontes diferentes, confira a unidade. Muitos erros históricos, e muitas notícias erradas, nascem de uma conversão esquecida.', 'A França da época usava o pied du roi, o pé do rei, que media cerca de 32,5 centímetros, enquanto o pé inglês media 30,5. A polegada francesa também era maior. Quando a medida “5 pés e 2 polegadas” circulou na Inglaterra, foi lida como se fosse inglesa, o que dava pouco mais de 1,57 m.

Além disso, Napoleão costumava aparecer cercado pela Guarda Imperial, cujos soldados eram selecionados por serem altos. Ao lado deles, qualquer um pareceria menor. O caricaturista britânico James Gillray o desenhava como um homenzinho birrento, e essa imagem de propaganda de guerra se fixou.

O apelido le petit caporal, o pequeno cabo, era afetivo, dado pelos soldados, e não descrevia sua altura. A expressão “complexo de Napoleão”, para homens baixos que compensariam com agressividade, foi criada no século XX e se baseia em um mito.', 'O mesmo erro de unidade quase destruiu uma sonda da NASA em 1999: a Mars Climate Orbiter se perdeu porque uma equipe usou unidades inglesas e outra, métricas.', null, null, 'Was Napoleon short?', 'mitos-da-historia', 3, 'rascunho'
from public.sources s where s.title = 'Was Napoleon Short?' and s.author is not distinct from 'Encyclopaedia Britannica'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'nat-danca-abelhas', s.id, 'curiosidade', 'As abelhas dançam para dizer onde está a comida — usando o Sol como bússola', 'Ao voltar à colmeia, a abelha que encontrou flores faz uma dança em forma de oito, sacudindo o abdômen na reta central. O ângulo dessa reta em relação à vertical indica a direção da comida em relação ao Sol, e a duração da sacudida indica a distância.', 'Observe flores num jardim por alguns minutos: as abelhas que chegam em sequência à mesma planta provavelmente foram recrutadas pela dança de uma colega.', 'O zoólogo austríaco Karl von Frisch decifrou essa linguagem ao longo de décadas, marcando abelhas com tinta, movendo fontes de água com açúcar e observando colmeias com paredes de vidro. Ele recebeu o Prêmio Nobel de Fisiologia ou Medicina em 1973, junto com Konrad Lorenz e Nikolaas Tinbergen.

No escuro da colmeia, sobre os favos verticais, a abelha converte a direção do Sol em direção da gravidade. Se a reta da dança aponta para cima, a comida está na direção do Sol. Se aponta 60 graus à direita da vertical, a comida está 60 graus à direita do Sol. Quanto mais longa a fase de sacudida, mais longe estão as flores.

Há mais: as abelhas compensam o movimento do Sol ao longo do dia, e as companheiras sentem o cheiro das flores trazido pela dançarina. Para fontes muito próximas, a dança vira um círculo simples, que só diz “é aqui perto”.', 'Uma única abelha que achou um pomar florido pode, em poucas horas, recrutar centenas de colegas para a mesma fonte de néctar.', null, null, 'The Nobel Prize in Physiology or Medicine 1973', 'comunicacao-animal', 1, 'rascunho'
from public.sources s where s.title = 'Karl von Frisch — Nobel Lecture' and s.author is not distinct from 'Nobel Prize'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'nat-golfinhos-nomes', s.id, 'curiosidade', 'Golfinhos têm algo parecido com nomes: assobios próprios aos quais respondem', 'Cada golfinho-nariz-de-garrafa desenvolve um assobio de assinatura, um padrão sonoro único. Em 2013, pesquisadores tocaram no mar gravações desses assobios. Os golfinhos responderam ao som do próprio assobio, e não aos de outros.', 'Chame as pessoas pelo nome com mais frequência. Somos uma das poucas espécies em que o próprio nome chama atenção de forma tão automática, e isso cria conexão.', 'Assobios de assinatura foram descritos ainda nos anos 1960. Filhotes desenvolvem o seu nos primeiros meses de vida, e ele permanece estável por anos. Golfinhos usam esses assobios para manter contato em águas turvas, onde não conseguem se ver, e podem imitar o assobio de outro indivíduo.

Em 2013, Stephanie King e Vincent Janik, da Universidade de St. Andrews, na Escócia, tocaram para golfinhos selvagens três tipos de som: o assobio de assinatura de cada um deles, o assobio de outro golfinho do mesmo grupo e o de um golfinho desconhecido. Os animais responderam com mais frequência quando ouviram o próprio assobio, muitas vezes repetindo-o.

Os pesquisadores interpretam isso como um rótulo vocal: um sinal aprendido que identifica um indivíduo e que outros podem copiar para chamá-lo. É uma das poucas evidências, fora da espécie humana, de algo funcionalmente parecido com um nome.', 'Golfinhos que viveram juntos foram capazes de reconhecer o assobio de antigos companheiros mesmo depois de 20 anos separados, segundo um estudo de 2013.', null, null, 'PNAS, 110(32), 2013', 'comunicacao-animal', 2, 'rascunho'
from public.sources s where s.title = 'Bottlenose dolphins can use learned vocal labels to address each other' and s.author is not distinct from 'Stephanie King e Vincent Janik'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'nat-elefantes-infrassom', s.id, 'curiosidade', 'Elefantes conversam com sons graves demais para o ouvido humano — e alcançam quilômetros', 'Grande parte da comunicação dos elefantes acontece em infrassom, abaixo de 20 hertz. Esses roncos graves viajam longe pelo ar e até pelo chão, permitindo que grupos separados por quilômetros coordenem movimentos e encontrem parceiros.', 'Lembre que comunicação não é só o que se ouve: no trabalho e em casa, boa parte da mensagem pode estar em canais que você não está prestando atenção.', 'Em 1984, a bióloga Katy Payne visitava elefantes num zoológico em Portland, nos Estados Unidos, quando sentiu uma vibração no ar, parecida com a do órgão de uma igreja. Suspeitou de sons graves demais para ouvir. Com equipamento de gravação adequado, confirmou: os elefantes emitiam chamados em infrassom.

Sons graves perdem menos energia ao viajar e contornam obstáculos com facilidade. Em condições favoráveis, como no começo da noite, os chamados dos elefantes podem alcançar alguns quilômetros. Pesquisas posteriores indicam que eles também percebem vibrações pelo solo, com receptores sensíveis nas patas e na tromba.

Os chamados variam: há sons de contato, de alerta, de reunião e sons que fêmeas emitem quando estão férteis. Isso ajuda a explicar como manadas separadas mudam de direção ao mesmo tempo ou se reencontram depois de dias afastadas.', 'Pesquisadores já observaram elefantes que, de repente, param e ficam imóveis com as orelhas abertas — atentos a um chamado que nenhum humano por perto conseguia ouvir.', null, null, 'Behavioral Ecology and Sociobiology, 18(4), 1986', 'comunicacao-animal', 3, 'rascunho'
from public.sources s where s.title = 'Infrasonic calls of the Asian elephant' and s.author is not distinct from 'Katharine Payne, William Langbauer e Elizabeth Thomas'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'tec-teste-turing', s.id, 'ideia', 'Em 1950, Alan Turing trocou a pergunta “máquinas pensam?” por outra que dava para testar', 'Turing achava que “pensar” era vago demais para discutir. Propôs um jogo: uma pessoa conversa por escrito com outra pessoa e com uma máquina, sem saber quem é quem. Se não conseguir distinguir a máquina, temos razão para dizer que ela pensa?', 'Quando uma discussão empacar em definições, tente o truque de Turing: troque a pergunta abstrata por um teste concreto que os dois lados aceitariam.', 'No artigo “Computing Machinery and Intelligence”, publicado na revista Mind, Turing chama o teste de jogo da imitação. Em vez de definir inteligência, ele propõe um critério de comportamento: se as respostas da máquina são indistinguíveis das de um ser humano, recusar-lhe a palavra “pensar” passa a parecer arbitrário.

O artigo também antecipa objeções: a teológica, a de que máquinas não têm consciência, a de que só fazem o que foram programadas para fazer. Turing responde a cada uma e previu que, por volta do ano 2000, máquinas jogariam tão bem que um interrogador médio teria no máximo 70% de chance de identificá-las após cinco minutos.

Com os grandes modelos de linguagem, sistemas passaram a conversar de forma convincente. Isso reacendeu o debate que Turing antecipou: imitar bem a conversa humana é o mesmo que pensar, ou o teste mede outra coisa?', 'Hoje, sites usam o inverso do teste de Turing: os captchas pedem que você prove que é humano, identificando semáforos ou letras distorcidas.', null, null, 'Mind, 59(236), 1950', 'historia-da-computacao', 1, 'rascunho'
from public.sources s where s.title = 'Computing Machinery and Intelligence' and s.author is not distinct from 'Alan Turing'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'tec-lei-moore', s.id, 'curiosidade', 'Em 1965, Gordon Moore previu que os chips dobrariam de capacidade a intervalos regulares — e acertou por décadas', 'O cofundador da Intel observou que o número de componentes num chip vinha dobrando a cada ano e previu que isso continuaria. Em 1975, ajustou para cerca de dois anos. A previsão virou meta da indústria e ajuda a explicar por que seu celular é mais potente que supercomputadores antigos.', 'Quando planejar algo ligado à tecnologia, lembre que o que é caro e lento hoje pode ser barato e rápido em poucos anos. Pergunte: o que vai ser possível quando isso custar dez vezes menos?', 'Num artigo para a revista Electronics, Moore analisou poucos pontos de dados e traçou uma linha de crescimento exponencial. Ele escreveu que a complexidade dos circuitos com menor custo por componente vinha aumentando a uma taxa de cerca de duas vezes por ano. Não era uma lei da física, mas uma observação econômica e técnica.

A indústria de semicondutores transformou a previsão em cronograma. Fabricantes planejavam os próximos processos de produção para manter o ritmo, encolhendo transistores para tamanhos de poucos nanômetros. Chips com bilhões de transistores tornaram-se comuns.

Nos últimos anos, encolher transistores ficou cada vez mais difícil e caro, esbarrando em limites físicos. O ritmo desacelerou, e o avanço passou a vir também de outras frentes: chips especializados, empilhamento de camadas e arquiteturas paralelas, como as usadas em inteligência artificial.', 'O computador que guiou a Apollo 11 até a Lua, em 1969, tinha uma fração minúscula da memória e da capacidade de processamento de um celular básico de hoje.', null, null, 'Electronics, 38(8), 1965', 'historia-da-computacao', 2, 'rascunho'
from public.sources s where s.title = 'Cramming more components onto integrated circuits' and s.author is not distinct from 'Gordon Moore'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'tec-primeiro-bug', s.id, 'curiosidade', 'Em 1947, uma mariposa foi achada dentro de um computador e colada no caderno: “primeiro caso real de bug encontrado”', 'Operadores do computador Harvard Mark II acharam uma mariposa presa num relé, causando falhas. Colaram o inseto no diário de bordo com a anotação irônica. A palavra bug para defeitos técnicos já existia, mas a história, ligada à equipe de Grace Hopper, popularizou o termo na computação.', 'Mantenha um registro simples dos problemas que você resolve no trabalho: o que aconteceu, a causa e a solução. Daqui a meses, esse diário vai te poupar horas.', 'Thomas Edison já usava “bug” no século XIX para falar de pequenos defeitos em invenções. Mas a anotação de 9 de setembro de 1947 ficou famosa. O Mark II era um computador eletromecânico enorme, cheio de relés que abriam e fechavam. Uma mariposa ficou presa entre os contatos do relé 70 do painel F. A equipe registrou: “First actual case of bug being found”.

Grace Hopper, matemática e oficial da Marinha americana, trabalhava no projeto e contou a história muitas vezes, ajudando a torná-la lendária. Ela foi uma das pioneiras da programação: liderou o desenvolvimento de um dos primeiros compiladores e influenciou a criação da linguagem COBOL, usada até hoje em bancos.

A página do diário com a mariposa colada está guardada no Museu Nacional de História Americana, do Smithsonian, em Washington. A palavra “debugar”, tirar os bugs, vem daí.', 'Quando um aplicativo de banco trava e a empresa diz que está corrigindo um bug, ela usa a mesma palavra que a equipe do Mark II escreveu ao lado do inseto.', null, null, 'Log Book With Computer Bug, 1947', 'historia-da-computacao', 3, 'rascunho'
from public.sources s where s.title = 'Log Book With Computer Bug' and s.author is not distinct from 'Smithsonian National Museum of American History'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'arte-arrepio-musica', s.id, 'curiosidade', 'O arrepio que você sente com uma música é dopamina — a mesma do prazer com comida', 'Num estudo de 2011, pessoas ouviram músicas que lhes davam arrepios enquanto seus cérebros eram escaneados. No momento do arrepio, houve liberação de dopamina no sistema de recompensa. E mais: a dopamina começava a subir antes, na antecipação do trecho favorito.', 'Monte uma playlist curta com as músicas que te arrepiam. Use-a em momentos de cansaço ou antes de uma tarefa difícil: é uma fonte de motivação natural e gratuita.', 'Valorie Salimpoor e colegas, na Universidade McGill, no Canadá, recrutaram pessoas que sentiam calafrios ao ouvir música. Cada participante trouxe suas próprias faixas favoritas, de clássicas a rock e jazz. Os pesquisadores usaram dois tipos de exame de imagem do cérebro.

Os resultados mostraram liberação de dopamina no estriado, região ligada à recompensa, durante as músicas favoritas. Havia uma divisão interessante: na antecipação do momento de pico, a atividade era maior no núcleo caudado; no próprio momento do arrepio, no núcleo accumbens. O cérebro recompensa tanto a expectativa quanto a chegada.

Isso ajuda a explicar por que a música é tão poderosa, apesar de não ser necessária para a sobrevivência como comida ou abrigo. Compositores brincam com expectativas — atrasando uma resolução, preparando um refrão —, e o cérebro responde com prazer químico real.', 'O momento em que a bateria volta depois de uma pausa num show costuma arrancar gritos da plateia: é a antecipação sendo recompensada.', null, null, 'Nature Neuroscience, 14(2), 2011', 'musica-e-cerebro', 1, 'rascunho'
from public.sources s where s.title = 'Anatomically distinct dopamine release during anticipation and experience of peak emotion to music' and s.author is not distinct from 'Valorie Salimpoor et al.'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'arte-musica-chiclete', s.id, 'curiosidade', 'Músicas-chiclete costumam ter ritmo rápido, melodia simples e algum salto inesperado', 'Pesquisadores pediram a 3 mil pessoas que dissessem quais músicas ficavam grudadas na cabeça. As campeãs tinham traços em comum: andamento mais rápido, contornos melódicos comuns e, ao mesmo tempo, algum intervalo ou repetição incomum que as destacava.', 'Para se livrar de uma música grudada, tente ouvi-la inteira até o fim, ou masque chiclete: estudos sugerem que mastigar atrapalha a “voz interna” que repete o refrão.', 'O nome técnico é imagem musical involuntária, ou earworm, “verme de ouvido”. Quase todo mundo já teve um. Em 2016, Kelly Jakubowski e colegas compararam as músicas mais citadas como grudentas com músicas de popularidade parecida que não eram citadas.

As grudentas tinham andamento mais rápido e um contorno melódico comum na música pop ocidental, como subir e depois descer. Mas também tinham algo distintivo: intervalos incomuns ou repetições inesperadas. Ser familiar o bastante para cantar e diferente o bastante para lembrar parece ser a receita.

Outros estudos mostram que earworms aparecem mais em momentos de pouca exigência mental, como andar ou tomar banho, e quando a pessoa ouviu a música recentemente ou repetidas vezes. Na maioria das vezes, eles são inofensivos e desaparecem sozinhos.', 'Um refrão que todo mundo canta junto depois de ouvir duas vezes na rádio, mas que tem uma virada estranha na melodia, é o candidato perfeito a ficar na cabeça por dias.', null, null, 'Psychology of Aesthetics, Creativity, and the Arts, 11(2), 2017', 'musica-e-cerebro', 2, 'rascunho'
from public.sources s where s.title = 'Dissecting an earworm: Melodic features and song popularity predict involuntary musical imagery' and s.author is not distinct from 'Kelly Jakubowski et al.'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'arte-efeito-mozart', s.id, 'curiosidade', 'Ouvir Mozart não deixa bebês mais inteligentes — o “efeito Mozart” foi superestimado', 'Em 1993, um estudo mostrou que universitários que ouviram dez minutos de uma sonata de Mozart foram um pouco melhor num teste de raciocínio espacial logo depois. O efeito durava minutos. A mídia transformou isso em “Mozart deixa bebês mais inteligentes”, e o governador de um estado americano chegou a distribuir CDs para recém-nascidos.', 'Ouça música pelo prazer e pelo humor que ela traz. Se quer desenvolver habilidades, aprender a tocar um instrumento envolve muito mais o cérebro do que apenas ouvir.', 'O estudo original, de Frances Rauscher, Gordon Shaw e Katherine Ky, foi publicado na revista Nature com apenas 36 estudantes. Eles mostraram uma melhora pequena e temporária em tarefas espaciais, como imaginar como um papel dobrado e recortado ficaria aberto. Os próprios autores nunca falaram em bebês nem em inteligência geral.

Depois disso, vários estudos tentaram repetir o resultado com sucesso variável. Uma meta-análise de 2010, de Jakob Pietschnig e colegas, reuniu cerca de 40 estudos com mais de 3 mil participantes e concluiu que não há evidência de um efeito específico de Mozart sobre a capacidade espacial.

Uma explicação para os resultados positivos é o despertar: ouvir algo agradável e animado melhora o humor e a atenção por alguns minutos, o que ajuda em testes. Pesquisas mostraram efeitos semelhantes com outras músicas e até com histórias de que o participante gostava.', 'Em 1998, o governador da Geórgia, nos EUA, propôs distribuir CDs de música clássica a todos os recém-nascidos do estado — baseado numa leitura exagerada de um estudo com universitários.', null, null, 'Intelligence, 38(3), 2010', 'musica-e-cerebro', 3, 'rascunho'
from public.sources s where s.title = 'Mozart effect–Shmozart effect: A meta-analysis' and s.author is not distinct from 'Jakob Pietschnig, Martin Voracek e Anton Formann'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'lin-voce-vossa-merce', s.id, 'curiosidade', '“Você” já foi “Vossa Mercê” — e está virando “cê” bem na sua frente', 'No português antigo, “Vossa Mercê” era um tratamento de respeito para pessoas de posição. Com o uso, encurtou para “vosmecê”, depois “vossemecê”, “você” e, na fala de hoje, “cê”. É a mudança linguística acontecendo em tempo real.', 'Preste atenção em como você e as pessoas ao seu redor falam “você” numa conversa rápida. Quase todo mundo diz “cê” sem perceber — e isso não é erro: é a língua mudando.', 'Mercê significa graça, favor. Dirigir-se a alguém como Vossa Mercê era reconhecer sua posição, como hoje se diz Vossa Excelência. Do século XV em diante, o tratamento se espalhou e foi perdendo prestígio à medida que ficava comum.

Palavras muito usadas tendem a encurtar, porque a fala busca economia de esforço. As formas intermediárias aparecem em textos antigos e em registros regionais: vosmecê, vossemecê, vosmicê. “Você” se fixou como tratamento informal no Brasil, ocupando boa parte do espaço do “tu” em muitas regiões.

O processo continua: “cê” já é a forma predominante em muitas conversas rápidas, embora quase nunca apareça na escrita formal. Algo parecido aconteceu com “a gente”, que vem de “a gente” no sentido de “as pessoas” e hoje funciona como “nós” na fala de milhões de brasileiros.', 'Em Portugal, “você” pode soar distante ou até indelicado em certas situações, enquanto no Brasil é o jeito mais comum de falar com qualquer pessoa.', null, null, 'Verbete “você” — etimologia', 'palavras-com-historia', 1, 'rascunho'
from public.sources s where s.title = 'Dicionário Priberam da Língua Portuguesa' and s.author is not distinct from null
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'lin-cair-ficha', s.id, 'curiosidade', '“Caiu a ficha” vem dos orelhões: a ligação só completava quando a ficha caía', 'Durante décadas, telefones públicos no Brasil funcionavam com fichas metálicas. Você colocava a ficha, discava, e ela só caía dentro do aparelho quando a chamada era atendida. A demora para a ficha cair virou metáfora para a demora em entender algo.', 'Repare em quantas expressões do dia a dia vêm de tecnologias que já sumiram: “desligar” uma conversa, “rodar” um filme, “virar o disco”. A língua guarda o museu das coisas.', 'Os orelhões, projetados pela arquiteta Chu Ming Silveira e instalados a partir de 1972, se espalharam pelas cidades brasileiras. Por muito tempo, funcionaram com fichas telefônicas, compradas em bancas e padarias. Cada ficha dava direito a alguns minutos de ligação local.

O mecanismo tinha um detalhe: a ficha ficava presa até a outra pessoa atender. Quando a ligação se completava, ouvia-se o clique da ficha caindo. Se ninguém atendia, a ficha voltava. Daí a expressão: quando alguém finalmente entende uma coisa, “a ficha caiu”, a conexão foi feita.

A partir dos anos 1990, os cartões telefônicos substituíram as fichas, e depois os celulares tornaram os orelhões quase obsoletos. A expressão, porém, continua viva, usada inclusive por pessoas que nunca viram uma ficha telefônica.', 'Jovens que nunca usaram uma ficha dizem “demorou pra cair a ficha” naturalmente — assim como dizemos “discar” num celular que não tem disco.', null, null, 'O orelhão de Chu Ming Silveira', 'palavras-com-historia', 2, 'rascunho'
from public.sources s where s.title = 'Orelhão: projeto e história do telefone público brasileiro' and s.author is not distinct from 'Chu Ming Silveira'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'lin-salario-sal', s.id, 'curiosidade', '“Salário” vem de “sal” — mas a história de que soldados romanos eram pagos em sal é duvidosa', 'A palavra vem do latim salarium, ligada a sal. Muita gente repete que legionários recebiam o pagamento em sal. Historiadores dizem que não há prova disso: o mais provável é que salarium fosse uma quantia para comprar sal, ou que o nome tenha outra origem ligada ao sal.', 'Quando uma etimologia parecer boa demais, procure se ela tem fonte antiga ou se é uma explicação criada depois. Histórias fáceis de contar se espalham mais do que histórias verdadeiras.', 'O sal era valioso na Antiguidade: conservava alimentos, era essencial para pessoas e animais e movimentava rotas comerciais, como a Via Salaria, uma estrada que levava a Roma. A relação entre sal e riqueza é antiga e real.

O problema está no detalhe. O texto mais citado é de Plínio, o Velho, que menciona o sal e o termo salarium, mas não afirma claramente que soldados eram pagos em sal. Historiadores como Peter Gainsford argumentam que não há evidência de pagamento em sal propriamente dito. Hipóteses mais prováveis: uma ajuda de custo em dinheiro para comprar sal, ou um nome ligado à via ou aos guardas das rotas de sal.

A etimologia certa continua sendo a ligação com sal. O que está em dúvida é a cena dos legionários recebendo punhados de sal no fim do mês, uma imagem que provavelmente nasceu para explicar a palavra.', 'A expressão inglesa “worth his salt”, valer o próprio sal, é usada para alguém que merece o que ganha — uma metáfora que também reforça o mito.', null, null, 'Salt and salary: were Roman soldiers paid in salt?', 'palavras-com-historia', 3, 'rascunho'
from public.sources s where s.title = 'Salt and salary: were Roman soldiers paid in salt?' and s.author is not distinct from 'Peter Gainsford'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'filo-epicuro-prazer', s.id, 'ideia', 'Epicuro, o filósofo do prazer, vivia de pão, água e amigos — e explicou por quê', '“Epicurista” virou sinônimo de banquete, mas Epicuro defendia o contrário. Para ele, o prazer mais alto é a ausência de dor no corpo e de perturbação na alma. Um pedaço de queijo, uma boa conversa e poucos desejos bastavam.', 'Classifique seus desejos como Epicuro: naturais e necessários (comida, abrigo, amizade), naturais mas não necessários (comida sofisticada), e nem naturais nem necessários (fama, luxo). Satisfaça o primeiro grupo e desconfie do último.', 'Epicuro fundou em Atenas, por volta de 306 a.C., uma escola chamada O Jardim, que aceitava mulheres e escravos, algo raro na época. Na Carta a Meneceu, ele explica sua ética: o prazer é o começo e o fim da vida feliz, mas não qualquer prazer. Muitos prazeres trazem mais dor depois, e muitas dores trazem um bem maior.

Por isso, o sábio calcula. Banquetes e luxo geram dependência e medo de perder. Desejos simples são fáceis de satisfazer e difíceis de serem tirados. Quem se acostuma ao pouco aproveita mais o muito quando ele aparece, e não teme a falta.

Epicuro também atacava os medos que, segundo ele, mais perturbam: o medo dos deuses e o medo da morte. “A morte não é nada para nós”, escreveu: enquanto existimos, ela não está; quando ela chega, já não existimos. Seu ideal era a ataraxia, a tranquilidade da mente.', 'Alguém que aprende a gostar de um café simples em casa não sofre quando não pode ir à cafeteria cara — e aproveita ainda mais quando vai.', null, 'Quando dizemos que o prazer é o fim, não nos referimos aos prazeres dos devassos, mas a não sentir dor no corpo nem perturbação na alma.', 'Carta a Meneceu, 131', 'filosofos-da-vida-simples', 1, 'rascunho'
from public.sources s where s.title = 'Carta a Meneceu (em Vidas dos filósofos ilustres, livro X)' and s.author is not distinct from 'Epicuro'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'filo-diogenes-sol', s.id, 'curiosidade', 'Alexandre, o Grande, ofereceu qualquer coisa a Diógenes. Ele pediu: “saia da frente do meu sol”', 'Diógenes de Sinope vivia num grande jarro de barro em Corinto e não possuía quase nada. Quando o homem mais poderoso do mundo foi visitá-lo e perguntou o que ele queria, Diógenes, deitado tomando sol, só pediu que Alexandre se afastasse um pouco.', 'Faça uma lista de três coisas de que você acha que precisa. Para cada uma, pergunte: eu realmente precisaria disso se ninguém mais visse que eu tenho?', 'Diógenes foi o mais famoso dos cínicos, filósofos que defendiam viver de acordo com a natureza e rejeitavam convenções, riqueza e status. O nome vem do grego para cão, porque viviam ao ar livre e sem vergonha das necessidades do corpo. Conta-se que ele jogou fora sua tigela ao ver uma criança bebendo água com as mãos.

O encontro com Alexandre aparece em Plutarco e em Diógenes Laércio. Alexandre, impressionado, teria dito: “Se eu não fosse Alexandre, gostaria de ser Diógenes”. A cena virou símbolo de uma liberdade que poder nenhum pode comprar: a de quem não precisa de nada que o outro tenha para oferecer.

Diógenes também é lembrado por andar com uma lamparina acesa em pleno dia dizendo procurar um homem — no sentido de um ser humano honesto. Seu estilo provocador influenciou os estoicos, que adotaram a ideia de que a felicidade não depende de bens externos.', 'Quem não depende da aprovação de um chefe ou de um grupo consegue dizer “não” com tranquilidade — uma pequena versão do “saia da frente do meu sol”.', null, 'Afasta-te um pouco do meu sol.', 'Vida de Alexandre, 14', 'filosofos-da-vida-simples', 2, 'rascunho'
from public.sources s where s.title = 'Vidas paralelas — Alexandre' and s.author is not distinct from 'Plutarco'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'filo-montaigne-morrer', s.id, 'ideia', 'Montaigne escreveu que filosofar é aprender a morrer — e que isso é justamente o que liberta para viver', 'No século XVI, Michel de Montaigne se retirou para uma torre e inventou um gênero: o ensaio, uma tentativa de pensar por escrito. Num dos textos, defende que se acostumar com a ideia da morte tira dela o poder de nos paralisar.', 'Uma vez por semana, pergunte-se: se esta fosse minha última semana, o que eu deixaria de adiar? Escolha uma coisa da resposta e faça nos próximos dias.', 'Montaigne perdeu o melhor amigo, Étienne de La Boétie, o pai, um irmão e vários filhos ainda bebês. Ele próprio quase morreu ao cair de um cavalo. Aos 38 anos, deixou a vida pública e começou a escrever os Ensaios, nos quais fala de tudo: amizade, canibais, educação, polegares, preguiça e, sobretudo, de si mesmo.

No ensaio cujo título retoma Cícero, “Que filosofar é aprender a morrer”, ele argumenta que não sabemos onde a morte nos espera, então devemos esperá-la em toda parte. Não para viver com medo, mas porque pensar nela com frequência a torna familiar. Quem aprendeu a morrer, escreve, desaprendeu a servir: nenhum medo mais o domina.

Com os anos, Montaigne suavizou o tom e passou a recomendar menos preparação ansiosa e mais aproveitamento da vida comum. Mas manteve a ideia central: lembrar que o tempo é limitado é o melhor antídoto contra desperdiçá-lo.', 'Pessoas que passaram por um grande susto de saúde muitas vezes contam que, depois disso, ficaram mais leves, menos preocupadas com bobagens e mais focadas no que importa.', null, 'A premeditação da morte é premeditação da liberdade. Quem aprendeu a morrer desaprendeu a servir.', 'Ensaios, livro I, cap. 20', 'filosofos-da-vida-simples', 3, 'rascunho'
from public.sources s where s.title = 'Ensaios' and s.author is not distinct from 'Michel de Montaigne'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'cien-jenner-vacina', s.id, 'curiosidade', 'A palavra “vacina” vem de vaca: a primeira foi feita com feridas de uma doença bovina', 'Em 1796, o médico inglês Edward Jenner notou que ordenhadoras que pegavam a varíola bovina, uma doença leve, pareciam protegidas da varíola humana, que matava milhões. Ele inoculou o material das feridas de uma ordenhadora num menino de 8 anos — e depois mostrou que ele resistia à varíola.', 'Confira sua carteira de vacinação e a da sua família no aplicativo do SUS ou no posto de saúde. Reforços de adulto, como o da antitetânica, costumam ser esquecidos.', 'A varíola foi uma das doenças mais mortais da história. Antes de Jenner, já se praticava a variolação: expor pessoas saudáveis a material de doentes com casos leves, na esperança de uma infecção branda. Funcionava, mas às vezes matava e podia iniciar surtos.

Jenner ouviu do povo do campo que ordenhadoras que pegavam a varíola bovina não pegavam a humana. Em maio de 1796, retirou material das lesões da mão de Sarah Nelmes e o aplicou em James Phipps, filho de seu jardineiro. Semanas depois, expôs o menino à varíola humana, e ele não adoeceu. Experimentos assim hoje seriam inaceitáveis, mas o resultado mudou a medicina.

Jenner chamou o método de vacinação, do latim vacca. Décadas depois, Louis Pasteur estendeu o termo a todas as imunizações, em homenagem a ele. Em 1980, a Organização Mundial da Saúde declarou a varíola erradicada do planeta.', 'A vacina BCG, contra formas graves de tuberculose, deixa uma pequena cicatriz no braço da maioria dos brasileiros — herdeira direta da técnica de Jenner de introduzir o agente pela pele.', null, null, 'An Inquiry into the Causes and Effects of the Variolae Vaccinae (1798)', 'vitorias-da-medicina', 1, 'rascunho'
from public.sources s where s.title = 'An Inquiry into the Causes and Effects of the Variolae Vaccinae' and s.author is not distinct from 'Edward Jenner'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'cien-erradicacao-variola', s.id, 'curiosidade', 'A humanidade já eliminou uma doença da face da Terra: a varíola, que matou centenas de milhões', 'Só no século XX, a varíola matou cerca de 300 milhões de pessoas. Em 1967, a OMS lançou uma campanha intensificada para erradicá-la. O último caso natural foi registrado na Somália, em 1977. Em 1980, o mundo foi declarado livre da doença.', 'Quando um problema parecer grande demais, lembre da estratégia da varíola: em vez de tratar todos, encontrar cada foco e cercá-lo. Focar no ponto certo vale mais do que esforço espalhado.', 'A varíola tinha características que tornavam a erradicação possível: só infectava humanos, não havia portadores sem sintomas, as lesões eram fáceis de reconhecer e uma vacina eficaz e estável existia. Mesmo assim, vacinar toda a população de países pobres e populosos parecia inviável.

A campanha adotou a estratégia de vigilância e contenção. Equipes procuravam ativamente cada caso, isolavam o doente e vacinavam todas as pessoas ao redor, formando um anel de proteção. Isso interrompia a transmissão com muito menos doses do que a vacinação em massa. O Brasil eliminou a doença em 1971.

O último caso natural foi o de Ali Maow Maalin, cozinheiro de hospital na Somália, em 1977. Ele sobreviveu e depois trabalhou como vacinador contra a poliomielite. Em 8 de maio de 1980, a Assembleia Mundial da Saúde declarou a varíola erradicada — até hoje, a única doença humana eliminada do planeta.', 'A estratégia de vacinação em anel foi usada de novo em 2015, na Guiné, para testar uma vacina contra o ebola, com sucesso.', null, null, 'Smallpox — WHO fact sheet e declaração de 1980', 'vitorias-da-medicina', 2, 'rascunho'
from public.sources s where s.title = 'Smallpox' and s.author is not distinct from 'Organização Mundial da Saúde'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'cien-insulina-patente', s.id, 'curiosidade', 'Os descobridores da insulina venderam a patente por um dólar — para que ninguém lucrasse com a vida dos diabéticos', 'Antes de 1922, diabetes tipo 1 era uma sentença de morte, tratada com dietas de fome. Em Toronto, Frederick Banting, Charles Best, James Collip e John Macleod isolaram a insulina. Um menino de 14 anos, Leonard Thompson, foi o primeiro paciente a receber o tratamento com sucesso.', 'Quando criar algo útil, pense em quem fica de fora se o acesso for caro. Às vezes, abrir mão de lucro amplia muito o impacto do que você fez.', 'Médicos já sabiam que o pâncreas tinha relação com o diabetes, mas ninguém conseguia isolar a substância responsável. Em 1921, o jovem cirurgião Frederick Banting e o estudante Charles Best começaram experimentos com cães no laboratório de John Macleod, na Universidade de Toronto. O bioquímico James Collip ajudou a purificar o extrato.

Em janeiro de 1922, Leonard Thompson, quase morrendo no Hospital Geral de Toronto, recebeu as injeções. Depois de um primeiro extrato impuro, uma versão purificada por Collip fez sua glicemia cair e ele se recuperar. Notícias de crianças à beira da morte voltando à vida correram o mundo.

Banting, Best e Collip venderam os direitos da patente à Universidade de Toronto por um dólar canadense cada um. Banting e Macleod receberam o Nobel de Medicina de 1923 e dividiram o prêmio com Best e Collip, que tinham ficado de fora da indicação.', 'Hoje, insulinas e outros tratamentos para diabetes são distribuídos pelo SUS. Um século depois, a ideia de acesso amplo continua no centro do debate sobre remédios.', null, null, 'The Discovery and Early Development of Insulin', 'vitorias-da-medicina', 3, 'rascunho'
from public.sources s where s.title = 'The Discovery and Early Development of Insulin' and s.author is not distinct from 'University of Toronto Libraries'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'neg-kodak-camera-digital', s.id, 'ideia', 'A Kodak inventou a câmera digital em 1975 — e faliu em 2012 por causa dela', 'O engenheiro Steve Sasson montou na Kodak a primeira câmera digital: pesava uns 4 quilos e levava 23 segundos para gravar uma imagem em preto e branco numa fita cassete. A empresa, que lucrava com filme, não apostou de verdade na invenção.', 'Pergunte: qual mudança no meu setor eu estou ignorando porque ela ameaça o que hoje me dá dinheiro? É exatamente essa que merece atenção.', 'Sasson apresentou o protótipo a executivos da Kodak. A imagem tinha 0,01 megapixel e aparecia numa televisão. A reação, segundo ele contou depois, foi de interesse, mas também de desconforto: por que alguém veria fotos numa tela? E, sobretudo, como a Kodak, que ganhava com filme, papel e revelação, lucraria com isso?

A empresa até registrou patentes, fez câmeras digitais e chegou a liderar vendas no início dos anos 2000. Mas tratou o digital como ameaça a conter, não como o novo centro do negócio. Quando os celulares com câmera se espalharam, a fotografia deixou de passar pela impressão em papel.

A Kodak pediu recuperação judicial em 2012. O caso é estudado como exemplo do dilema do inovador, descrito por Clayton Christensen: empresas líderes muitas vezes enxergam a tecnologia nova, mas ela parece pior e menos lucrativa no começo — até ser tarde demais.', 'Locadoras de vídeo tiveram a chance de investir em streaming e entrega pela internet. A maior delas, Blockbuster, chegou a recusar comprar a Netflix, então uma pequena empresa de DVDs pelo correio.', null, null, 'Kodak''s first digital moment', 'licoes-de-empresas', 1, 'rascunho'
from public.sources s where s.title = 'Kodak''s First Digital Moment' and s.author is not distinct from 'The New York Times (Lens)'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'neg-toyota-andon', s.id, 'ideia', 'Na Toyota, qualquer operário pode parar a linha de produção inteira ao ver um defeito', 'O sistema andon dá a cada trabalhador uma corda ou botão para sinalizar problemas. Se não for resolvido rápido, a linha para. Parece caro, mas evita algo muito pior: espalhar o mesmo defeito em milhares de carros.', 'No seu trabalho ou casa, crie um “andon”: um jeito simples e sem punição para qualquer pessoa dizer “tem algo errado aqui” antes de o problema crescer.', 'O Sistema Toyota de Produção, desenvolvido por Taiichi Ohno e outros a partir dos anos 1950, tem dois pilares: o just in time, produzir só o necessário no momento necessário, e o jidoka, autonomação, ou automação com toque humano. O jidoka nasceu nos teares de Sakichi Toyoda, fundador da família, que paravam sozinhos quando um fio arrebentava.

Na fábrica de carros, a ideia virou o andon. Ao puxar a corda, o operário acende uma luz e chama o líder da equipe. Se o problema é resolvido dentro do tempo daquele posto, a linha segue. Se não, para. Todos veem onde está o problema e ajudam a resolvê-lo, e depois se investiga a causa raiz para que não se repita.

O ponto mais difícil não é técnico, é cultural. O sistema só funciona se as pessoas não tiverem medo de puxar a corda. Na Toyota, parar a linha por um defeito é tratado como contribuição, não como falha.', 'Hospitais adaptaram a ideia: qualquer profissional, inclusive enfermeiros e técnicos, pode interromper uma cirurgia se notar um risco à segurança do paciente.', null, null, 'Toyota Production System — Jidoka', 'licoes-de-empresas', 2, 'rascunho'
from public.sources s where s.title = 'Toyota Production System' and s.author is not distinct from 'Toyota Motor Corporation'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'neg-velcro-carrapicho', s.id, 'curiosidade', 'O velcro nasceu de um passeio com o cachorro: carrapichos grudados no pelo deram a ideia', 'Em 1941, o engenheiro suíço George de Mestral voltou de uma caminhada nos Alpes com o cão e a roupa cheios de carrapichos. No microscópio, viu centenas de ganchinhos que se prendiam em laços. Levou anos para reproduzir isso em tecido e patenteou o velcro em 1955.', 'Quando estiver travado num problema, pergunte: como a natureza resolve isso? Animais e plantas já testaram soluções por milhões de anos.', 'De Mestral não foi o primeiro a se irritar com carrapichos, mas foi o primeiro a examiná-los com curiosidade de engenheiro. Ele percebeu que o fruto da bardana tem espinhos terminados em gancho, que se prendem a qualquer coisa com laçadas, como pelos e fios de lã.

Transformar a observação em produto foi difícil. Ele precisava de duas faixas de tecido: uma com ganchos firmes e outra com laços macios. Depois de testar algodão sem sucesso, encontrou no náilon, então um material novo, a resistência necessária. O nome velcro junta as palavras francesas velours, veludo, e crochet, gancho.

O caso é um exemplo clássico de biomimética, a inovação inspirada na natureza. Outros exemplos: o nariz do trem-bala japonês Shinkansen, redesenhado inspirado no bico do martim-pescador para reduzir o estrondo ao sair de túneis, e superfícies que repelem água inspiradas na folha de lótus.', 'A NASA usou velcro nas missões Apollo para prender objetos nas paredes da nave e dentro dos trajes — uma invenção nascida de um passeio com um cachorro foi parar na Lua.', null, null, 'History of Velcro', 'licoes-de-empresas', 3, 'rascunho'
from public.sources s where s.title = 'The story of Velcro' and s.author is not distinct from 'Velcro Companies'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'nat-zebras-listras', s.id, 'curiosidade', 'As listras da zebra parecem servir para confundir moscas que picam', 'Num experimento de 2019, pesquisadores vestiram cavalos com capas listradas e compararam com cavalos de capa lisa. As mutucas se aproximavam, mas tinham dificuldade de pousar nas listras: erravam a aproximação e batiam ou passavam direto.', 'Ao se perguntar “para que serve isso?” sobre algo na natureza, desconfie da primeira resposta bonita. A explicação das zebras levou mais de um século e exigiu experimentos.', 'Desde Darwin e Alfred Russel Wallace, biólogos discutem por que zebras têm listras. As hipóteses incluíam camuflagem, confusão de predadores como leões, regulação de temperatura e reconhecimento entre indivíduos. Muitas não resistiram a testes.

Tim Caro e colegas reuniram evidências de que as listras reduzem as picadas de moscas, como as mutucas, que transmitem doenças graves aos equinos na África. Em 2019, numa fazenda no Reino Unido, filmaram moscas ao redor de zebras e cavalos. As moscas circulavam as zebras tanto quanto os cavalos, mas pousavam muito menos nelas. Ao se aproximar, não desaceleravam direito.

Quando os cavalos usaram capas listradas, receberam bem menos pousos no corpo coberto do que com capas pretas ou brancas, enquanto a cabeça, sem listras, era atacada igualmente. A hipótese é que as listras atrapalham a percepção de movimento das moscas na hora do pouso.', 'Em pesquisas no Japão, vacas pintadas com listras como as de zebra receberam bem menos picadas de moscas do que vacas sem pintura.', null, null, 'PLOS ONE, 14(2), 2019', 'cores-dos-animais', 1, 'rascunho'
from public.sources s where s.title = 'Benefits of zebra stripes: Behaviour of tabanid flies around zebras and horses' and s.author is not distinct from 'Tim Caro et al.'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'nat-flamingos-rosa', s.id, 'curiosidade', 'Flamingos nascem cinzentos: ficam rosa por causa do que comem', 'O rosa dos flamingos vem de pigmentos chamados carotenoides, presentes nas algas e nos pequenos crustáceos de que se alimentam. O corpo deles processa esses pigmentos e os deposita nas penas. Em cativeiro, sem a dieta certa, eles desbotam.', 'Lembre do flamingo quando pensar em hábitos: você também vai ficando com a “cor” daquilo que consome todos os dias — comida, informação e companhia.', 'Filhotes de flamingo nascem com penugem cinza ou branca. À medida que comem, acumulam carotenoides como a cantaxantina e o betacaroteno. O fígado converte parte desses pigmentos, e eles são incorporados às penas novas, à pele e até à gema dos ovos.

Flamingos filtram a comida com o bico de cabeça para baixo, em lagos salgados e rasos, ricos em algas e em artêmias, pequenos crustáceos que também acumulam esses pigmentos. Quanto mais carotenoides na dieta, mais intensa a cor. Espécies e populações diferentes têm tons diferentes, do rosa-claro ao vermelho forte.

A cor não é só enfeite. Flamingos mais coloridos tendem a ser mais atraentes para parceiros, provavelmente porque a cor intensa sinaliza boa alimentação e saúde. Zoológicos acrescentam carotenoides à ração para que as aves não fiquem pálidas.', 'Os salmões de criação recebem carotenoides na ração pelo mesmo motivo: sem eles, a carne ficaria acinzentada, em vez do tom alaranjado que associamos ao peixe.', null, null, 'Why are flamingos pink?', 'cores-dos-animais', 2, 'rascunho'
from public.sources s where s.title = 'San Diego Zoo Wildlife Alliance — Flamingo' and s.author is not distinct from 'San Diego Zoo'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'nat-camaleao-cristais', s.id, 'curiosidade', 'O camaleão não muda de cor com pigmentos: ele reorganiza minúsculos cristais na pele', 'Em 2015, pesquisadores da Universidade de Genebra descobriram que camaleões-pantera têm uma camada de células com nanocristais. Quando o animal relaxa ou estica a pele, o espaço entre os cristais muda, e a cor refletida passa do verde ao amarelo e ao laranja.', 'Observe a cor de uma bolha de sabão ou de uma mancha de óleo no asfalto molhado: ela muda com o ângulo, assim como a pele do camaleão, porque a cor vem da estrutura e não de tinta.', 'Por muito tempo se pensou que camaleões mudavam de cor espalhando ou concentrando pigmentos em suas células, como fazem os polvos. Jérémie Teyssier, Michel Milinkovitch e colegas mostraram que, nos camaleões-pantera, o principal mecanismo é outro: as chamadas cores estruturais.

Sob a pele, há células chamadas iridóforos, cheias de nanocristais de guanina organizados em rede. A luz que bate nessa rede é refletida de forma seletiva, dependendo do espaçamento entre os cristais. Com os cristais próximos, a pele reflete azul, que combinado com o pigmento amarelo da camada de cima resulta em verde. Quando o camaleão se excita, a rede se afasta e reflete tons mais longos: amarelo, laranja, vermelho.

Ao contrário do mito, camaleões mudam de cor menos para se camuflar e mais para se comunicar — exibir-se a rivais ou parceiros — e para regular a temperatura.', 'As cores das asas de muitas borboletas-azuis, como a morfo, também são estruturais: se você molhar a asa com álcool, o azul some por um tempo, porque o líquido altera a reflexão.', null, null, 'Nature Communications, 6, 2015', 'cores-dos-animais', 3, 'rascunho'
from public.sources s where s.title = 'Photonic crystals cause active colour change in chameleons' and s.author is not distinct from 'Jérémie Teyssier et al.'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'tec-senha-longa', s.id, 'ideia', 'Uma senha longa e fácil de lembrar é mais segura do que uma curta cheia de símbolos', '“P@ssw0rd!” parece forte, mas é uma variação previsível que programas de ataque testam primeiro. Quatro palavras aleatórias, como “caneca girafa trovão lápis”, são muito mais difíceis de adivinhar. O instituto americano de padrões, o NIST, passou a recomendar comprimento em vez de complexidade forçada.', 'Troque as senhas das contas mais importantes (e-mail e banco) por frases longas e diferentes entre si, e use um gerenciador de senhas para guardar as demais.', 'Programas de quebra de senha não testam combinações ao acaso. Eles começam por senhas vazadas em outros sites, palavras de dicionário e substituições comuns, como trocar “a” por “@” e “o” por “0”. Por isso, uma senha curta com símbolos previsíveis cai rápido.

O que torna uma senha difícil é o número de possibilidades que o atacante precisa testar. Cada caractere a mais multiplica essas possibilidades. Uma frase com quatro ou cinco palavras escolhidas ao acaso tem comprimento grande e é fácil de lembrar.

As diretrizes de identidade digital do NIST recomendam permitir senhas longas, verificar se a senha já apareceu em vazamentos e não obrigar trocas periódicas sem motivo. Trocas forçadas levam as pessoas a fazer mudanças mínimas e previsíveis, como “Senha2024” para “Senha2025”. O maior risco, porém, continua sendo repetir a mesma senha em vários sites.', 'Se o cadastro de uma loja online vazar e você usa a mesma senha no e-mail, o invasor testa essa senha no seu e-mail em minutos. A senha forte de nada adianta se for repetida.', null, null, 'NIST Special Publication 800-63B — Digital Identity Guidelines', 'seguranca-digital', 1, 'rascunho'
from public.sources s where s.title = 'Digital Identity Guidelines: Authentication and Lifecycle Management' and s.author is not distinct from 'NIST'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'tec-dois-fatores', s.id, 'curiosidade', 'Um simples código por SMS bloqueou 100% dos ataques automatizados de robôs a contas, num estudo do Google', 'Em 2019, o Google analisou centenas de milhares de tentativas de invasão. Contas com verificação em duas etapas, mesmo a mais simples por SMS, resistiram a todos os ataques de robôs, a 96% dos golpes de phishing em massa e a 76% dos ataques direcionados.', 'Ative a verificação em duas etapas no e-mail, no WhatsApp, nas redes sociais e no banco. Prefira um aplicativo autenticador ou uma chave física ao SMS, quando houver opção.', 'A verificação em duas etapas exige, além da senha, uma segunda prova de identidade: um código enviado por SMS, gerado num aplicativo ou uma confirmação no celular. Assim, mesmo que alguém descubra sua senha, ainda precisa de algo que só você tem.

No estudo, feito pelo Google com pesquisadores da Universidade de Nova York e da Universidade da Califórnia em San Diego, a proteção variou conforme o tipo de ataque. Ataques automatizados, que testam senhas vazadas em massa, foram completamente barrados. Golpes direcionados, em que criminosos se dedicam a uma vítima específica, às vezes conseguem enganar a pessoa para obter o código.

Aplicativos autenticadores e chaves de segurança físicas são mais seguros do que o SMS, que pode ser desviado com golpes de clonagem do chip. Mas qualquer segundo fator já coloca sua conta muito acima da média.', 'Muitos golpes de clonagem de WhatsApp no Brasil funcionam pedindo à vítima “o código de seis dígitos que chegou por SMS”. Com a verificação em duas etapas do próprio aplicativo ativada, o golpista precisa ainda de um PIN que só você sabe.', null, null, 'Google Security Blog, maio de 2019', 'seguranca-digital', 2, 'rascunho'
from public.sources s where s.title = 'New research: How effective is basic account hygiene at preventing hijacking' and s.author is not distinct from 'Google Security Blog'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'tec-engenharia-social', s.id, 'ideia', 'A maioria dos golpes digitais não invade sistemas: invade emoções — pressa, medo e vontade de ajudar', '“Seu filho sofreu um acidente”, “sua conta será bloqueada em 1 hora”, “você ganhou um prêmio”. Golpistas criam urgência para que você aja antes de pensar. Esse conjunto de técnicas se chama engenharia social, e explora a confiança, não a tecnologia.', 'Adote uma regra fixa: diante de qualquer pedido urgente de dinheiro, senha ou código, desligue e confirme por outro canal — ligue para o número oficial do banco ou para a pessoa no número que você já tem.', 'A Cartilha de Segurança para Internet, do CERT.br, órgão brasileiro de tratamento de incidentes, descreve a engenharia social como a técnica de persuasão usada para levar alguém a executar ações ou revelar informações. O ataque mais comum não precisa quebrar nenhuma senha: a própria vítima entrega o acesso.

Os golpes seguem padrões. Criam urgência, para impedir a reflexão. Usam autoridade, fingindo ser banco, empresa ou órgão público. Exploram o afeto, se passando por um parente em apuros. E oferecem algo bom demais, como prêmios ou descontos absurdos.

A melhor defesa não é tecnológica, é um hábito: desacelerar. Bancos não pedem senha por telefone nem mandam “técnicos” buscar cartões. Antes de clicar num link recebido, conferir o endereço. Antes de transferir, confirmar a história por outro meio. Quem combina essas regras com a família, especialmente com parentes mais velhos, reduz muito o risco.', 'No golpe do “falso parente”, alguém manda mensagem de um número novo dizendo “troquei de celular” e logo pede um Pix urgente. Uma ligação de voz para o número antigo desmonta o golpe em segundos.', null, null, 'Cartilha de Segurança para Internet — Golpes', 'seguranca-digital', 3, 'rascunho'
from public.sources s where s.title = 'Cartilha de Segurança para Internet' and s.author is not distinct from 'CERT.br'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'hab-recomeco', s.id, 'ideia', 'Segundas-feiras, aniversários e começo de mês funcionam como “botões de recomeço” para a mente', 'Pesquisadores notaram que buscas no Google pela palavra “dieta” e idas à academia sobem logo depois de datas que marcam um começo: ano-novo, início da semana, aniversário. Eles chamaram isso de efeito do recomeço.', 'Escolha uma data-marco próxima — o próximo dia 1º, uma segunda-feira ou seu aniversário — para começar uma mudança. Escreva antes o que vai ser diferente nesse novo capítulo.', 'Em 2014, Hengchen Dai, Katherine Milkman e Jason Riis analisaram dados de buscas na internet, frequência numa academia universitária e compromissos assumidos num site de metas. Em todos, o interesse por mudar de comportamento aumentava depois de marcos temporais: início de semana, de mês e de ano, feriados e aniversários.

A explicação proposta é a contabilidade mental do tempo. Esses marcos dividem a vida em capítulos. Ao começar um novo, as falhas anteriores parecem pertencer a um “eu antigo”, e fica mais fácil se ver como alguém capaz de mudar. Os marcos também interrompem a rotina e nos fazem olhar a vida de longe.

O efeito pode ser usado de propósito. Empresas e programas de saúde enviam lembretes em datas de recomeço, e as pessoas podem criar seus próprios marcos: uma mudança de casa, de emprego ou até de estação.', 'Academias lotam na primeira semana de janeiro e esvaziam em fevereiro. Quem usa o marco para planejar hábitos pequenos e específicos, e não só a motivação, tem mais chance de continuar.', null, null, 'Management Science, 60(10), 2014', 'truques-para-mudar', 1, 'rascunho'
from public.sources s where s.title = 'The Fresh Start Effect: Temporal Landmarks Motivate Aspirational Behavior' and s.author is not distinct from 'Hengchen Dai, Katherine Milkman e Jason Riis'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'hab-tentacao-agrupada', s.id, 'ideia', 'Junte algo que você adora com algo que você deveria fazer — e só se permita o prazer durante a tarefa', 'Num estudo, pessoas receberam audiolivros viciantes que só podiam ouvir na academia. Esse grupo foi bem mais à academia do que o grupo de comparação. A técnica se chama agrupamento de tentações: usar um prazer como recompensa imediata para uma obrigação.', 'Escolha uma série, podcast ou playlist que você adora e reserve para um momento específico: lavar a louça, caminhar, arrumar a casa. Só ouça durante essa atividade.', 'Katherine Milkman, professora da Wharton, conta que tinha dificuldade de ir à academia e de parar de maratonar romances policiais. Teve a ideia de juntar as duas coisas e depois testou com colegas. No experimento, publicado em 2014, participantes que tinham audiolivros guardados num iPod que só podiam usar na academia aumentaram de forma significativa as idas ao treino no começo do estudo.

O problema de muitas boas ações é que o benefício vem depois, enquanto o esforço é imediato. O agrupamento cria uma recompensa imediata. Ao mesmo tempo, diminui a culpa do prazer, que passa a vir acompanhado de algo útil.

O efeito diminuiu ao longo das semanas, especialmente depois de um feriado que interrompeu a rotina. Mas, no fim do estudo, muitos participantes disseram que pagariam para ter acesso a um sistema assim, sinal de que a estratégia parece útil para quem a experimenta.', 'Alguém que só toma seu café especial preferido enquanto responde e-mails chatos passa a ter um motivo concreto para começar essa tarefa.', null, null, 'Management Science, 60(2), 2014', 'truques-para-mudar', 2, 'rascunho'
from public.sources s where s.title = 'Holding the Hunger Games Hostage at the Gym: An Evaluation of Temptation Bundling' and s.author is not distinct from 'Katherine Milkman, Julia Minson e Kevin Volpp'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'hab-poupar-amanha', s.id, 'curiosidade', 'Um plano que pedia para poupar só nos aumentos futuros levou trabalhadores de 3,5% a 13,6% de poupança', 'É difícil cortar gastos hoje. O programa “Poupe Mais Amanhã”, criado por Richard Thaler e Shlomo Benartzi, pedia algo mais fácil: comprometer-se a destinar parte de cada aumento salarial futuro à aposentadoria. Em poucos anos, a taxa de poupança dos participantes quase quadruplicou.', 'Combine com você mesmo hoje: no próximo aumento ou renda extra, metade vai automaticamente para a poupança ou reserva. Configure isso assim que o dinheiro entrar.', 'Thaler e Benartzi juntaram três obstáculos conhecidos da economia comportamental. As pessoas preferem o presente ao futuro, então se comprometem mais facilmente com sacrifícios que acontecerão depois. Têm aversão à perda, então odeiam ver o salário líquido diminuir. E têm inércia: uma vez inscritas num plano, raramente saem.

O programa unia as três coisas. Os funcionários se comprometiam antes a aumentar a contribuição para a aposentadoria a cada aumento salarial. Assim, o salário líquido nunca caía, e a poupança crescia sozinha. A inércia fazia o resto: quase ninguém desistia.

Na primeira empresa a adotar o plano, a taxa média de poupança dos participantes subiu de cerca de 3,5% para 13,6% do salário em pouco mais de três anos. A ideia influenciou leis e planos de previdência em vários países e foi um dos trabalhos citados no Nobel de Thaler, em 2017.', 'Quem recebe um aumento de R$ 400 e decide que R$ 200 vão direto para um investimento automático não sente falta, porque nunca se acostumou a gastar aquele dinheiro.', null, null, 'Journal of Political Economy, 112(S1), 2004', 'truques-para-mudar', 3, 'rascunho'
from public.sources s where s.title = 'Save More Tomorrow: Using Behavioral Economics to Increase Employee Saving' and s.author is not distinct from 'Richard Thaler e Shlomo Benartzi'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'car-etanol-70', s.id, 'ideia', 'Etanol só compensa se custar até cerca de 70% do preço da gasolina — a conta tem a ver com energia', 'Um litro de etanol carrega menos energia que um litro de gasolina. Por isso, o carro flex roda menos quilômetros com ele. A regra prática é dividir o preço do etanol pelo da gasolina: abaixo de 0,7, o etanol tende a valer mais a pena.', 'Anote por duas semanas o consumo real do seu carro com cada combustível (km rodados ÷ litros). Com esses números, calcule a proporção exata para o seu motor em vez de usar só os 70%.', 'O que move o carro é a energia liberada na combustão. O etanol tem bem menos energia por litro do que a gasolina vendida no Brasil, que já contém uma parte de etanol anidro misturado. Na prática, a maioria dos carros flex percorre com etanol algo em torno de 70% da distância que faria com a mesma quantidade de gasolina.

Daí a regra: se o litro do etanol custar menos de 70% do litro da gasolina, você paga menos por quilômetro rodado. Exemplo: gasolina a R$ 6,00 e etanol a R$ 4,00 dá 0,67 — vale o etanol. Etanol a R$ 4,50 dá 0,75 — vale a gasolina.

O número exato varia por modelo. Motores mais modernos, com taxa de compressão alta e injeção direta, aproveitam melhor o etanol, e alguns chegam perto de 73% ou 75%. Por isso o Inmetro, no Programa Brasileiro de Etiquetagem Veicular, divulga o consumo de cada modelo com os dois combustíveis.', 'Um carro que faz 12 km/l com gasolina costuma fazer cerca de 8,4 km/l com etanol. Com gasolina a R$ 6,20, o etanol só compensa abaixo de uns R$ 4,34.', null, null, 'Programa Brasileiro de Etiquetagem Veicular', 'carro-e-bolso', 1, 'rascunho'
from public.sources s where s.title = 'Programa Brasileiro de Etiquetagem Veicular' and s.author is not distinct from 'Inmetro'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'car-cidade-consumo', s.id, 'curiosidade', 'Seu carro gasta mais na cidade porque cada freada joga fora a energia que você pagou para acelerar', 'Acelerar um carro de uma tonelada até 60 km/h exige muita energia. Na estrada, você mantém essa velocidade com pouco esforço. Na cidade, a cada semáforo, os freios transformam essa energia em calor — e o motor precisa gastar combustível de novo para recuperá-la.', 'No trânsito, olhe longe: se o sinal à frente está fechado, tire o pé do acelerador cedo e deixe o carro rolar. Menos freada brusca significa menos combustível desperdiçado.', 'A energia de movimento, a energia cinética, cresce com o quadrado da velocidade. Um carro a 60 km/h tem quatro vezes mais energia do que a 30 km/h. Para frear, os carros a combustão transformam essa energia em calor nas pastilhas e discos de freio. Ela é simplesmente perdida.

Na estrada, depois de atingir a velocidade, o motor só precisa vencer a resistência do ar e o atrito dos pneus. Na cidade, o ciclo de acelerar e frear se repete dezenas de vezes por percurso. Somam-se a isso o tempo parado com o motor ligado e o motor operando fora de sua faixa mais eficiente.

É por isso que híbridos e elétricos brilham no trânsito urbano: recuperam parte da energia nas frenagens. E por isso o sistema start-stop, que desliga o motor em paradas, existe. Num carro comum, o maior ganho vem do jeito de dirigir: antecipar, manter distância e acelerar com suavidade.', 'Muitos carros populares fazem cerca de 30% a mais de quilômetros por litro na estrada do que na cidade, segundo as tabelas oficiais de consumo.', null, null, 'Capítulo 7 — Trabalho, energia e energia cinética', 'carro-e-bolso', 2, 'rascunho'
from public.sources s where s.title = 'College Physics 2e' and s.author is not distinct from 'OpenStax'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'car-turbo', s.id, 'curiosidade', 'O turbo usa o vento quente do escapamento para soprar mais ar dentro do motor', 'Os gases que saem do motor ainda têm muita energia. O turbocompressor coloca uma pequena turbina no caminho deles. Essa turbina gira um compressor do outro lado do eixo, que empurra mais ar para os cilindros. Mais ar permite queimar mais combustível — e gerar mais força com um motor menor.', 'Em carros turbo, depois de uma viagem em alta velocidade ou subida forte, rode os últimos minutos com calma antes de desligar. Isso ajuda a turbina, que gira muito rápido e fica quente, a esfriar com óleo circulando.', 'A potência de um motor depende de quanto combustível ele consegue queimar por ciclo, e isso depende de quanto ar entra nos cilindros. Um motor comum aspira o ar na pressão atmosférica. O turbo o comprime, colocando mais oxigênio no mesmo volume.

A turbina, do lado do escapamento, é movida pelos gases quentes que seriam desperdiçados. Ela pode girar a mais de 100 mil rotações por minuto. Como o ar comprimido esquenta, muitos carros têm um intercooler, um radiador que resfria o ar antes de entrar no motor, deixando-o mais denso.

Por isso surgiram tantos motores pequenos com turbo, como os 1.0 turbo: entregam força parecida com a de motores maiores, mas consomem menos em uso tranquilo, quando o turbo trabalha pouco. A contrapartida é o chamado turbo lag, um pequeno atraso na resposta até a turbina ganhar rotação.', 'Um motor 1.0 turbo moderno pode entregar mais de 120 cavalos, força comparável à de motores aspirados 1.6 ou maiores de alguns anos atrás.', null, null, 'Turbocharging — How it works', 'carro-e-bolso', 3, 'rascunho'
from public.sources s where s.title = 'Fuel Economy — Advanced Technologies' and s.author is not distinct from 'Departamento de Energia dos EUA'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'psi-asch-linhas', s.id, 'curiosidade', 'Diante de um grupo dizendo algo obviamente errado, três em cada quatro pessoas concordaram ao menos uma vez', 'Nos anos 1950, Solomon Asch mostrava uma linha e pedia que o participante dissesse qual de outras três tinha o mesmo tamanho. A resposta era óbvia. Mas os outros na sala eram atores que, de propósito, escolhiam a errada. Cerca de 75% dos participantes seguiram o grupo pelo menos uma vez.', 'Em reuniões, fale sua opinião antes de ouvir a do chefe ou da maioria — ou peça que todos escrevam antes de discutir. Isso protege o grupo do efeito Asch.', 'Cada participante real sentava entre sete ou oito pessoas que pareciam voluntários, mas trabalhavam com Asch. Nas rodadas críticas, todos davam a mesma resposta errada antes dele. Sozinhas, as pessoas praticamente não erravam essa tarefa. No grupo, cerca de um terço das respostas nas rodadas críticas acompanhou o erro da maioria, e três quartos dos participantes se conformaram pelo menos uma vez.

Nas entrevistas, alguns disseram ter duvidado da própria visão. Outros sabiam que o grupo estava errado, mas não quiseram destoar. Asch também descobriu algo animador: bastava um único aliado na sala, alguém que desse a resposta correta, para a conformidade cair drasticamente.

O experimento mostra o peso da pressão social em decisões simples. Em decisões complexas e ambíguas — investimentos, política, contratações —, o efeito pode ser ainda mais forte, porque não há uma linha para conferir.', 'Numa reunião em que os três primeiros a falar apoiam um plano, quem tinha dúvidas tende a ficar quieto. Um só colega que expõe a dúvida em voz alta já libera os outros.', null, null, 'Scientific American, 193(5), 1955', 'pressao-do-grupo', 1, 'rascunho'
from public.sources s where s.title = 'Opinions and Social Pressure' and s.author is not distinct from 'Solomon Asch'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'psi-efeito-espectador', s.id, 'ideia', 'Quanto mais gente vê uma emergência, menor a chance de cada um ajudar — o efeito espectador', 'Num experimento de 1968, participantes ouviam pelo interfone alguém tendo uma convulsão. Quando achavam que eram os únicos ouvindo, 85% foram ajudar antes do fim da crise. Quando achavam que outras quatro pessoas também ouviam, só 31% foram.', 'Se precisar de ajuda numa multidão, aponte para uma pessoa específica: “você, de camisa azul, ligue para o 192”. E, se você for o espectador, aja como se fosse o único ali.', 'John Darley e Bibb Latané começaram a pesquisa depois do assassinato de Kitty Genovese em Nova York, em 1964, quando jornais noticiaram que dezenas de vizinhos teriam ouvido e não feito nada. Investigações posteriores mostraram que esse relato estava exagerado, mas a pergunta que ele inspirou rendeu experimentos importantes.

Os pesquisadores identificaram dois mecanismos. A difusão de responsabilidade: com várias pessoas presentes, cada uma sente que outra vai agir. E a ignorância pluralística: numa situação ambígua, todos olham para os outros em busca de pistas; como ninguém reage, cada um conclui que não deve ser grave.

Estudos com câmeras de segurança em situações reais trouxeram nuance: em conflitos públicos, na maioria das vezes alguém intervém. Mas a lição prática continua: a responsabilidade dividida tende a virar responsabilidade de ninguém, e é preciso nomear quem deve agir.', 'Num grupo de mensagens de família, quando alguém pede “alguém pode buscar a vó?”, a mensagem fica sem resposta. Quando pede “João, você pode buscar a vó?”, resolve em minutos.', null, null, 'Journal of Personality and Social Psychology, 8(4), 1968', 'pressao-do-grupo', 2, 'rascunho'
from public.sources s where s.title = 'Bystander intervention in emergencies: Diffusion of responsibility' and s.author is not distinct from 'John Darley e Bibb Latané'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'psi-pigmaliao', s.id, 'ideia', 'Professores que esperavam mais de certos alunos viram esses alunos avançarem mais — o efeito Pigmalião', 'Em 1965, pesquisadores disseram a professores de uma escola americana que alguns alunos tinham potencial para “desabrochar” intelectualmente. Os nomes foram sorteados. No fim do ano, parte desses alunos teve ganhos maiores em testes do que os colegas. As expectativas criaram parte do resultado.', 'Escolha alguém da sua equipe ou família de quem você espera pouco. Durante um mês, trate essa pessoa como alguém capaz: dê tarefas desafiadoras, explique com paciência e elogie o progresso.', 'Robert Rosenthal e Lenore Jacobson aplicaram um teste de inteligência numa escola de ensino fundamental, apresentado aos professores como um teste capaz de prever quem teria um salto de desenvolvimento. Em seguida, entregaram listas com cerca de 20% dos alunos, escolhidos ao acaso. Oito meses depois, esses alunos, principalmente nas primeiras séries, mostraram ganhos maiores de QI do que os demais.

O estudo, publicado no livro Pigmalião na sala de aula, de 1968, foi muito criticado por problemas de método, e réplicas encontraram efeitos menores e mais variáveis. Ainda assim, a ideia central foi apoiada por muitas pesquisas: expectativas de professores e chefes influenciam o comportamento deles — quanta atenção dão, quanto tempo esperam por uma resposta, que tarefas oferecem.

O nome vem do mito de Pigmalião, escultor que se apaixonou pela estátua que criou e a viu ganhar vida. O efeito oposto, quando expectativas baixas pioram o desempenho, é chamado de efeito Golem.', 'Um gerente que acredita que um novo funcionário é promissor tende a dar mais feedback e oportunidades — e o funcionário cresce. O que parecia previsão era, em parte, causa.', null, null, 'Pygmalion in the Classroom (1968)', 'pressao-do-grupo', 3, 'rascunho'
from public.sources s where s.title = 'Pygmalion in the classroom' and s.author is not distinct from 'Robert Rosenthal e Lenore Jacobson'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'nat-rios-voadores', s.id, 'curiosidade', 'A Amazônia funciona como uma bomba d''água: lança no ar mais vapor do que o rio Amazonas despeja no mar', 'Cada árvore grande da floresta pode transpirar centenas de litros de água por dia. Somada, a Amazônia libera cerca de 20 bilhões de toneladas de vapor diariamente. Esse vapor forma os “rios voadores”, correntes de umidade que levam chuva para o Centro-Oeste e o Sudeste do Brasil.', 'Lembre dessa ligação quando falar de desmatamento: o que acontece na floresta afeta a água que chega às represas e às lavouras de outras regiões do país.', 'As árvores puxam água do solo pelas raízes e a liberam pelas folhas, num processo chamado transpiração. Na Amazônia, com milhões de quilômetros quadrados de floresta, isso produz uma quantidade imensa de vapor. O cientista Antonio Donato Nobre, em relatório de 2014, estimou que a floresta lança na atmosfera cerca de 20 bilhões de toneladas de água por dia, mais do que os cerca de 17 bilhões que o rio Amazonas despeja no Atlântico.

Os ventos que vêm do oceano trazem umidade para o continente. A floresta recicla essa água várias vezes, chovendo e evaporando de novo. Barrados pela Cordilheira dos Andes, os fluxos de umidade se desviam para o sul, alimentando chuvas no Centro-Oeste, no Sudeste e em países vizinhos.

Cientistas alertam que desmatamento acima de certo limite pode enfraquecer esse sistema, com risco de partes da floresta se transformarem em vegetação mais seca e de redução de chuvas longe dali.', 'Parte da água que enche os reservatórios que abastecem São Paulo e gera energia nas hidrelétricas do Sudeste começou como vapor saído de folhas na Amazônia.', null, null, 'O futuro climático da Amazônia (2014)', 'brasil-natural', 1, 'rascunho'
from public.sources s where s.title = 'O futuro climático da Amazônia' and s.author is not distinct from 'Antonio Donato Nobre'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'nat-encontro-aguas', s.id, 'curiosidade', 'Perto de Manaus, dois rios correm lado a lado por quilômetros sem se misturar', 'No Encontro das Águas, o rio Negro, escuro e quente, encontra o Solimões, barrento e mais frio. As águas seguem juntas, como duas faixas de cores diferentes, por vários quilômetros antes de se misturarem e formarem o Amazonas.', 'Quando um grupo de pessoas muito diferentes se junta — numa empresa, numa família —, não espere mistura imediata. Como os rios, a integração leva distância e turbulência.', 'O rio Negro nasce em áreas de solos arenosos e florestas alagadas. Sua água carrega pouco sedimento e muito material orgânico dissolvido, o que lhe dá a cor de chá escuro e a deixa mais ácida. O Solimões vem dos Andes, carregando grande quantidade de sedimentos, o que o torna barrento.

Além da cor, os rios diferem em temperatura, velocidade e densidade. O Negro é mais quente e mais lento; o Solimões, mais frio, mais rápido e mais denso por causa dos sedimentos. Essas diferenças dificultam a mistura, e as duas águas correm lado a lado por uma longa extensão, com uma fronteira visível de longe.

Aos poucos, a turbulência e as curvas do rio misturam as águas. O resultado é o rio Amazonas, o maior do mundo em volume. O encontro virou um dos cartões-postais do Amazonas e foi tombado como patrimônio pelo Iphan.', 'Turistas que fazem o passeio de barco podem colocar a mão na água e sentir a diferença de temperatura entre um lado e o outro da linha.', null, null, 'Encontro das Águas dos rios Negro e Solimões — tombamento', 'brasil-natural', 2, 'rascunho'
from public.sources s where s.title = 'Instituto do Patrimônio Histórico e Artístico Nacional' and s.author is not distinct from 'Iphan'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'nat-pantanal-pulso', s.id, 'curiosidade', 'O Pantanal respira com as cheias: na época das águas, boa parte dele vira um imenso lago', 'O Pantanal é uma das maiores áreas úmidas contínuas do planeta. Todo ano, as chuvas fazem os rios transbordarem lentamente sobre a planície, e a água leva meses para escoar. Esse “pulso de inundação” é o motor de toda a vida da região.', 'Ao planejar uma visita ao Pantanal, escolha pela experiência: a época seca concentra animais perto das poucas águas e facilita ver bichos; a cheia mostra a paisagem alagada e as aves em reprodução.', 'A planície pantaneira, entre Mato Grosso, Mato Grosso do Sul, Bolívia e Paraguai, é muito plana. A declividade é tão pequena que a água das chuvas do planalto ao redor desce devagar, transborda dos rios e se espalha. Algumas áreas ficam alagadas por meses; outras, só em anos de cheia forte.

Esse ritmo de cheia e seca organiza tudo. Na cheia, peixes se espalham pelos campos alagados para se reproduzir e se alimentar. Na seca, as águas recuam para lagoas e rios, concentrando peixes que alimentam jacarés, aves e onças. Os nutrientes trazidos pela água fertilizam os campos, que depois alimentam o gado criado ali há séculos.

O Pantanal é reconhecido pela Unesco como Patrimônio Natural da Humanidade e Reserva da Biosfera. Nos últimos anos, secas severas e grandes incêndios mostraram como o sistema depende de um pulso de água saudável.', 'O tuiuiú, ave símbolo do Pantanal, constrói seus ninhos enormes no alto das árvores e cria os filhotes na época em que a água baixa e os peixes ficam fáceis de pegar.', null, null, 'Pantanal Conservation Area — Patrimônio Mundial', 'brasil-natural', 3, 'rascunho'
from public.sources s where s.title = 'Pantanal Conservation Area' and s.author is not distinct from 'Unesco World Heritage Centre'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'arte-machado-defunto', s.id, 'curiosidade', 'Machado de Assis escreveu um romance narrado por um morto — e o dedicou ao verme que roeu seu cadáver', 'Em 1881, Memórias póstumas de Brás Cubas abriu com um narrador que já morreu e, por isso, pode falar sem medo do que pensam dele. O livro, irônico e fragmentado, é considerado o marco do realismo no Brasil e uma obra muito à frente do seu tempo.', 'Leia os primeiros cinco capítulos de Memórias póstumas — são curtos e estão em domínio público. Repare em como Brás Cubas conversa com o leitor e zomba de si mesmo.', 'Machado de Assis nasceu em 1839, no Morro do Livramento, no Rio de Janeiro, neto de escravizados alforriados. Foi tipógrafo, revisor, jornalista e funcionário público, aprendeu línguas por conta própria e se tornou o maior escritor brasileiro do século XIX. Fundou a Academia Brasileira de Letras em 1897 e foi seu primeiro presidente.

Brás Cubas se apresenta como um “defunto autor”, não um autor defunto: começou a escrever depois de morto. Isso lhe dá liberdade total para revelar vaidades, interesses e hipocrisias da elite do Rio. O livro tem capítulos minúsculos, um capítulo inteiro feito de pontos, conversas diretas com o leitor e muito humor amargo.

O último capítulo traz uma das conclusões mais famosas da literatura brasileira: o saldo da vida de Brás Cubas é não ter tido filhos e não ter transmitido a nenhuma criatura o legado da nossa miséria. A crítica internacional, de Susan Sontag a Harold Bloom, colocou Machado entre os grandes da literatura mundial.', 'Escritores como Woody Allen já citaram Memórias póstumas como um de seus livros favoritos, surpresos por um brasileiro do século XIX parecer tão moderno.', null, 'Ao verme que primeiro roeu as frias carnes do meu cadáver dedico como saudosa lembrança estas memórias póstumas.', 'Memórias póstumas de Brás Cubas (1881), dedicatória', 'livros-que-ficaram', 1, 'rascunho'
from public.sources s where s.title = 'Memórias póstumas de Brás Cubas' and s.author is not distinct from 'Machado de Assis'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'arte-quixote-moinhos', s.id, 'ideia', 'Dom Quixote atacou moinhos achando que eram gigantes — e criou a expressão para quem luta contra inimigos imaginários', 'Em 1605, Miguel de Cervantes publicou a história de um fidalgo que leu tantos romances de cavalaria que decidiu virar cavaleiro. Ao ver moinhos de vento, jura que são gigantes e parte para o ataque. O livro é considerado por muitos o primeiro romance moderno.', 'Antes de entrar numa briga — no trabalho, em casa ou na internet —, pergunte: isso é um gigante de verdade ou um moinho que estou imaginando?', 'Dom Quixote de la Mancha nasceu como paródia dos livros de cavalaria, muito populares na Espanha. Alonso Quijano, um fidalgo pobre, enlouquece de tanto ler sobre heróis e sai pelo mundo com um cavalo magro, Rocinante, e um vizinho camponês, Sancho Pança, como escudeiro.

No capítulo 8 da primeira parte, Quixote vê 30 ou 40 moinhos no campo e anuncia a Sancho que são gigantes. Sancho avisa que são moinhos; Quixote ataca, a lança se prende numa das pás e ele é arremessado ao chão. Mesmo assim, conclui que um feiticeiro transformou os gigantes em moinhos para lhe roubar a glória.

O livro vai muito além da piada. Explora a fronteira entre realidade e imaginação, a dignidade de quem sonha e o choque entre ideais e mundo. A dupla Quixote e Sancho, o idealista e o prático, virou modelo para inúmeras histórias. E “lutar contra moinhos de vento” entrou em muitas línguas.', 'Alguém que passa meses brigando contra uma regra que, na prática, nunca o prejudicou está lutando contra moinhos de vento.', null, '— Aquilo que ali se vê, respondeu Sancho, não são gigantes, mas moinhos de vento.', 'Dom Quixote, parte I, cap. 8', 'livros-que-ficaram', 2, 'rascunho'
from public.sources s where s.title = 'Dom Quixote de la Mancha' and s.author is not distinct from 'Miguel de Cervantes'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'arte-23-abril', s.id, 'curiosidade', 'Cervantes e Shakespeare “morreram no mesmo dia” — mas não ao mesmo tempo', 'Os dois maiores escritores de suas línguas morreram em 23 de abril de 1616, e por isso a data virou o Dia Mundial do Livro, da Unesco. Só que a Espanha já usava o calendário gregoriano e a Inglaterra ainda o juliano. Na verdade, Shakespeare morreu dez dias depois de Cervantes.', 'Quando duas datas históricas parecerem coincidir perfeitamente, confira o calendário e o fuso. Coincidências bonitas às vezes escondem diferenças de convenção.', 'Em 1582, o papa Gregório XIII reformou o calendário para corrigir um atraso acumulado em relação às estações. Países católicos, como a Espanha, adotaram a mudança imediatamente, pulando dez dias. A Inglaterra, protestante, só fez a troca em 1752.

Assim, a data de 23 de abril de 1616 marca dias diferentes. Cervantes morreu em Madri em 22 de abril e foi registrado como sepultado no dia 23, no calendário gregoriano. Shakespeare morreu em Stratford-upon-Avon em 23 de abril pelo calendário juliano, que corresponderia a 3 de maio no gregoriano.

Em 1995, a Unesco escolheu 23 de abril como Dia Mundial do Livro e do Direito de Autor, homenageando os dois e também o escritor peruano Inca Garcilaso de la Vega, morto na mesma data. Na Catalunha, a data já era celebrada como Dia de São Jorge, com a tradição de presentear livros e rosas.', 'A Revolução Russa de Outubro aconteceu, pelo calendário que usamos hoje, em novembro de 1917 — a Rússia ainda usava o calendário juliano.', null, null, 'World Book and Copyright Day', 'livros-que-ficaram', 3, 'rascunho'
from public.sources s where s.title = 'World Book and Copyright Day' and s.author is not distinct from 'Unesco'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'din-selic', s.id, 'ideia', 'A Selic é o “preço do dinheiro” no Brasil — quando ela sobe, crédito fica caro e a inflação tende a cair', 'A Selic é a taxa básica de juros, definida a cada 45 dias pelo Comitê de Política Monetária do Banco Central. Ela serve de referência para empréstimos, financiamentos e investimentos. É o principal instrumento do BC para controlar a inflação.', 'Quando ouvir que a Selic subiu, revise seus planos: é hora de evitar novas dívidas e de olhar investimentos de renda fixa. Quando cai, financiamentos ficam mais baratos e a renda fixa rende menos.', 'O nome vem de Sistema Especial de Liquidação e de Custódia, onde são negociados títulos públicos. Na prática, a Selic é a taxa que remunera empréstimos de curtíssimo prazo entre bancos, garantidos por títulos do governo. Todas as outras taxas da economia partem dela e somam riscos e custos.

O mecanismo contra a inflação funciona assim: com juros altos, financiar um carro ou pegar empréstimo fica caro, e guardar dinheiro fica mais atraente. As pessoas e empresas gastam e investem menos, a demanda cai, e os preços sobem mais devagar. O efeito colateral é desacelerar a economia e o emprego.

Por isso as decisões do Copom são tão acompanhadas. Elas afetam a parcela da casa própria, o rendimento do Tesouro Direto e do CDB, o custo da dívida pública e até o câmbio. Desde 1999, o Brasil segue o regime de metas de inflação, e a Selic é a ferramenta para tentar cumpri-las.', 'Um CDB que rende 100% do CDI acompanha de perto a Selic: com Selic a 10% ao ano, rende perto disso, antes do imposto; com Selic a 5%, a metade.', null, null, 'Taxa Selic — o que é e como funciona', 'economia-do-dia', 1, 'rascunho'
from public.sources s where s.title = 'Taxa Selic' and s.author is not distinct from 'Banco Central do Brasil'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'din-plano-real-urv', s.id, 'curiosidade', 'Antes do Real, o Brasil usou por quatro meses uma moeda que não existia em papel: a URV', 'Em 1993, a inflação brasileira passou de 2.000% no ano. Preços mudavam todo dia. Em 1994, o governo criou a Unidade Real de Valor, uma unidade de conta estável em que preços e salários passaram a ser expressos. Quando todos já pensavam em URV, ela virou o Real.', 'Converse com alguém que viveu os anos 1980 e início dos 90 sobre como era fazer compras com inflação alta. A história ajuda a entender por que o controle da inflação é levado tão a sério.', 'Planos anteriores, como o Cruzado, tinham congelado preços por decreto. Funcionaram por alguns meses e depois a inflação voltou mais forte, porque as causas continuavam lá. A equipe do Plano Real, que tinha economistas como Pérsio Arida, André Lara Resende e Gustavo Franco, tentou outro caminho.

A partir de março de 1994, toda a economia passou a ter dois preços: em cruzeiros reais, a moeda que se desvalorizava, e em URV, que valia sempre aproximadamente um dólar. Salários, aluguéis e contratos foram convertidos em URV. Aos poucos, as pessoas se acostumaram a pensar em valores estáveis, quebrando a memória inflacionária que fazia todo mundo reajustar preços pelo mês anterior.

Em 1º de julho de 1994, a URV virou o Real, na proporção de uma URV para 2.750 cruzeiros reais. A inflação despencou nos anos seguintes. A transição gradual é estudada até hoje como uma solução criativa para a hiperinflação.', 'Supermercados chegavam a ter funcionários com etiquetadoras remarcando preços várias vezes por semana. Quem recebia o salário corria para fazer a compra do mês no mesmo dia.', null, null, 'Plano Real — 1994', 'economia-do-dia', 2, 'rascunho'
from public.sources s where s.title = 'Real — a moeda brasileira' and s.author is not distinct from 'Banco Central do Brasil'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'din-rotativo-cartao', s.id, 'ideia', 'O rotativo do cartão está entre os créditos mais caros do país — pague a fatura inteira ou troque a dívida', 'Quando você paga só parte da fatura, o restante entra no crédito rotativo. Por anos, os juros dessa modalidade passaram de 400% ao ano no Brasil, segundo o Banco Central. Uma lei de 2023 passou a limitar os juros e encargos totais ao valor da própria dívida.', 'Se não conseguir pagar a fatura inteira, procure o banco antes do vencimento e negocie um parcelamento ou um empréstimo pessoal ou consignado mais barato para quitar o cartão.', 'O cartão de crédito é cômodo, mas o rotativo é um empréstimo automático, sem análise, e por isso caro. Juros de 400% ao ano significam, aproximadamente, uma dívida que cresce mais de 12% ao mês. Em poucos meses, ela pode dobrar.

Em 2017, uma regra do Conselho Monetário Nacional passou a limitar o rotativo a 30 dias: depois disso, o saldo precisa ser parcelado com juros menores. Ainda assim, a dívida continuava crescendo muito. Em 2023, a Lei 14.690, do programa Desenrola, determinou que, a partir de 2024, juros e encargos do rotativo e do parcelamento da fatura não podem ultrapassar 100% do valor original da dívida.

Mesmo com o teto, a recomendação continua: tratar o cartão como meio de pagamento, não como crédito. Pagar a fatura integral evita juros. Quando isso não é possível, trocar uma dívida cara por uma mais barata é um dos melhores investimentos que alguém pode fazer.', 'Uma fatura de R$ 1.000 que fica no rotativo pode, com o teto da lei, chegar a até R$ 2.000 com juros. Um empréstimo consignado para quitá-la custaria uma fração disso.', null, null, 'Lei nº 14.690/2023 e estatísticas de juros do Banco Central', 'economia-do-dia', 3, 'rascunho'
from public.sources s where s.title = 'Lei nº 14.690, de 3 de outubro de 2023' and s.author is not distinct from 'Planalto — Presidência da República'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'fe-salmo-lamento', s.id, 'ideia', '“Até quando, Senhor?”: a Bíblia tem orações de reclamação, e elas ensinam a lidar com a dor', 'Muitos salmos não são de louvor, mas de lamento. O Salmo 13 começa com uma queixa direta: até quando Deus vai esquecer o salmista? Essas orações mostram que a fé, em várias tradições, não exige fingir que está tudo bem.', 'Num momento difícil, escreva como o Salmo 13: primeiro a queixa honesta, depois o pedido, e por fim aquilo em que você ainda confia. Nomear a dor costuma diminuir seu peso.', 'O livro dos Salmos reúne 150 poemas e cantos da tradição hebraica, usados até hoje por judeus e cristãos. Estudiosos estimam que cerca de um terço deles são lamentos, individuais ou coletivos. O padrão se repete: uma queixa franca, um pedido de ajuda e, muitas vezes, uma virada final de confiança.

O Salmo 13 é curto e exemplar. Começa com quatro “até quando” seguidos. Depois pede que Deus responda e ilumine os olhos do salmista. Termina dizendo que ele confia e vai cantar. A dor não desaparece em seis versículos; mas é dita, e não escondida.

Psicólogos que estudam a escrita expressiva, como James Pennebaker, encontraram algo parecido: escrever sobre experiências difíceis, com franqueza, por alguns dias, se associou em vários estudos a melhoras no bem-estar. A tradição dos lamentos intuiu isso há milênios.', 'Muitas pessoas em luto contam que encontraram consolo justamente nos salmos de lamento, porque eles dizem em voz alta o que elas sentiam e não tinham coragem de dizer.', null, 'Até quando, Senhor, vais me esquecer? Para sempre? Até quando vais esconder de mim o teu rosto?', 'Salmo 13,1', 'praticas-de-silencio', 1, 'rascunho'
from public.sources s where s.title = 'Bíblia — Salmos' and s.author is not distinct from null
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'fe-shabat-descanso', s.id, 'ideia', 'Um dia inteiro sem trabalhar, toda semana: o Shabat é uma das tecnologias de descanso mais antigas do mundo', 'No judaísmo, do pôr do sol de sexta ao de sábado, o trabalho para. O mandamento aparece nos Dez Mandamentos. O rabino Abraham Joshua Heschel descreveu o Shabat como um santuário construído no tempo, e não no espaço.', 'Escolha um período fixo da semana — algumas horas ou um dia — sem trabalho, compras e e-mails. Use para família, natureza, leitura ou oração. Proteja esse tempo como protegeria um compromisso.', 'O mandamento do descanso aparece no Êxodo e no Deuteronômio. Na primeira versão, a justificativa é que Deus descansou no sétimo dia da criação. Na segunda, é a memória da escravidão no Egito: quem foi escravo sabe o valor de ter um dia em que ninguém manda em você — e o descanso vale também para servos, estrangeiros e animais.

No livro O Shabat, de 1951, Heschel argumenta que a civilização técnica nos ensinou a conquistar o espaço e acumular coisas, mas esquecemos de santificar o tempo. O Shabat seria uma catedral no tempo: um dia para ser, e não para produzir.

O cristianismo transformou o dia do descanso em domingo, e muitos países adotaram o fim de semana. Pesquisas sobre trabalho mostram que pausas reais, sem checar mensagens, ajudam na recuperação e previnem o esgotamento. A ideia antiga de parar por completo ganhou um interesse novo na era do celular.', 'Famílias que adotam um “dia sem telas” por semana costumam relatar conversas mais longas e refeições mais tranquilas, mesmo sem nenhuma motivação religiosa.', null, 'Lembra-te do dia de sábado, para o consagrar. Trabalharás durante seis dias e neles farás todo o teu trabalho.', 'Êxodo 20,8–9', 'praticas-de-silencio', 2, 'rascunho'
from public.sources s where s.title = 'Bíblia — Êxodo' and s.author is not distinct from null
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'fe-meditacao-evidencia', s.id, 'curiosidade', 'Oito semanas de meditação tiveram efeito moderado sobre ansiedade e dor — parecido com outros tratamentos', 'Uma grande revisão de estudos, publicada em 2014 por pesquisadores da Universidade Johns Hopkins, analisou programas de meditação. Encontrou evidência moderada de melhora em ansiedade, depressão e dor. Não é milagre, mas também não é placebo vazio.', 'Experimente 10 minutos por dia durante duas semanas: sente, preste atenção na respiração e, quando a mente divagar, volte sem se julgar. Divagar e voltar é o exercício, não o fracasso.', 'Práticas de meditação existem há milênios em tradições como o budismo, o hinduísmo e o cristianismo contemplativo. Em 1979, Jon Kabat-Zinn criou na Universidade de Massachusetts um programa laico de oito semanas, a Redução de Estresse Baseada em Mindfulness, que ajudou a levar a meditação para hospitais e pesquisas.

Madhav Goyal e colegas revisaram 47 estudos com mais de 3.500 participantes, publicados na JAMA Internal Medicine. Programas de meditação mindfulness mostraram evidência moderada de melhora em ansiedade, depressão e dor, com efeitos de tamanho semelhante aos observados com antidepressivos em pacientes da atenção primária. Para outros desfechos, como sono, peso e atenção, a evidência foi baixa ou insuficiente.

Os autores alertam que meditação é uma habilidade treinada e que os efeitos vêm com prática regular. Também não substitui tratamento para condições graves, mas pode ser um complemento útil.', 'Alguém que sente o coração disparar antes de reuniões pode, com algumas semanas de prática, perceber a ansiedade começando e voltar a atenção à respiração antes que ela cresça.', null, null, 'JAMA Internal Medicine, 174(3), 2014', 'praticas-de-silencio', 3, 'rascunho'
from public.sources s where s.title = 'Meditation Programs for Psychological Stress and Well-being: A Systematic Review and Meta-analysis' and s.author is not distinct from 'Madhav Goyal et al.'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'mat-paradoxo-aniversario', s.id, 'curiosidade', 'Numa sala com só 23 pessoas, a chance de duas fazerem aniversário no mesmo dia passa de 50%', 'Parece pouco: o ano tem 365 dias. Mas a pergunta não é se alguém faz aniversário no seu dia, e sim se qualquer par coincide. Com 23 pessoas há 253 pares possíveis. Com 70 pessoas, a chance já passa de 99,9%.', 'Quando estimar riscos — senhas repetidas, erros em sistemas, coincidências “impossíveis” —, conte as combinações possíveis, não só os casos individuais. Elas crescem muito mais rápido do que a intuição espera.', 'Nossa intuição pensa em comparações com nós mesmos: qual a chance de alguém nascer no meu dia? Com 23 pessoas, isso é baixo, cerca de 6%. Mas o paradoxo pergunta por qualquer coincidência entre quaisquer duas pessoas. O número de pares cresce de forma quadrática: com 23 pessoas, são 23 × 22 ÷ 2 = 253 pares, cada um com uma pequena chance de coincidir.

O cálculo mais fácil é pelo contrário: a chance de ninguém coincidir. A segunda pessoa precisa evitar 1 dia em 365, a terceira, 2 dias, e assim por diante. Multiplicando essas chances, com 23 pessoas a probabilidade de todos terem datas diferentes cai para cerca de 49,3%. Logo, a de haver ao menos uma coincidência fica em torno de 50,7%.

A mesma matemática aparece em segurança digital. O chamado ataque do aniversário explora o fato de que encontrar duas mensagens com o mesmo resumo criptográfico é muito mais fácil do que encontrar uma que coincida com um resumo específico.', 'Num time de futebol, os 22 jogadores titulares mais o árbitro formam 23 pessoas. Em cerca de metade das partidas, dois deles fazem aniversário no mesmo dia.', null, null, 'Capítulo 3 — Probabilidade (problema do aniversário)', 'matematica-que-engana', 1, 'rascunho'
from public.sources s where s.title = 'Introduction to Probability' and s.author is not distinct from 'Charles Grinstead e J. Laurie Snell'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'mat-monty-hall', s.id, 'pergunta', 'Três portas, um carro, duas cabras: trocar de porta dobra sua chance — e quase mil doutores disseram que não', 'Você escolhe uma porta. O apresentador, que sabe onde está o carro, abre outra porta com uma cabra e oferece a troca. Ficar dá 1/3 de chance de ganhar. Trocar dá 2/3. Quando Marilyn vos Savant publicou isso em 1990, recebeu milhares de cartas dizendo que ela estava errada.', 'Quando receber uma informação nova, pergunte: quem a escolheu, e com que regra? Informação filtrada por alguém que sabe mais do que você muda as probabilidades.', 'O problema leva o nome de Monty Hall, apresentador do programa de TV americano Let''s Make a Deal. Foi formulado pelo estatístico Steve Selvin em 1975, mas ficou famoso quando a colunista Marilyn vos Savant o respondeu na revista Parade. Muitos leitores, inclusive professores de matemática, insistiram que depois de aberta uma porta a chance seria 50% para cada uma das duas restantes.

O segredo está no apresentador. Ele nunca abre a porta do carro nem a sua. Na sua primeira escolha, você acerta 1 vez em 3 — e nesses casos trocar faz perder. Mas em 2 de cada 3 vezes você escolheu uma cabra; o apresentador é obrigado a abrir a outra cabra, e a porta que sobra tem o carro. Trocar ganha nessas 2 vezes.

Fica mais intuitivo com 100 portas: você escolhe uma, o apresentador abre 98 vazias e deixa uma fechada. Você ficaria com a sua?', 'Conta-se que o grande matemático Paul Erdős só aceitou a resposta depois de ver uma simulação de computador repetindo o jogo muitas vezes.', 'Se o apresentador abrisse uma porta ao acaso e, por sorte, ela tivesse uma cabra, trocar ainda dobraria sua chance? Por quê?', null, 'The American Statistician, 29(1), 1975', 'matematica-que-engana', 2, 'rascunho'
from public.sources s where s.title = 'A Problem in Probability (letter to the editor)' and s.author is not distinct from 'Steve Selvin'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'mat-lei-benford', s.id, 'curiosidade', 'Em muitos números da vida real, cerca de 30% começam com o algarismo 1 — e isso ajuda a pegar fraudes', 'Contas de luz, populações de cidades, preços de ações: em muitos conjuntos de dados, o primeiro dígito não se distribui por igual. O 1 aparece no começo cerca de 30% das vezes, e o 9 só uns 5%. É a lei de Benford, usada por auditores para encontrar números inventados.', 'Ao inventar números “aleatórios”, as pessoas espalham os dígitos por igual. Se um relatório tem dados que deveriam seguir Benford e não seguem, isso merece uma segunda olhada — não é prova, mas é sinal.', 'Em 1881, o astrônomo Simon Newcomb notou que as primeiras páginas dos livros de tabelas de logaritmos, com números que começam por 1, estavam mais gastas do que as últimas. Em 1938, o físico Frank Benford testou a ideia em mais de 20 mil números de fontes diferentes — áreas de rios, constantes físicas, endereços — e encontrou o mesmo padrão.

A distribuição aparece em dados que se espalham por várias ordens de grandeza e crescem de forma proporcional. Para um valor ir de 1.000 a 2.000, precisa dobrar; de 9.000 a 10.000, basta crescer 11%. Por isso os números passam mais “tempo” começando com 1.

Nos anos 1990, o contador Mark Nigrini popularizou o uso da lei em auditoria. Despesas e declarações inventadas costumam ter dígitos distribuídos de forma uniforme demais. A lei não vale para tudo: números com limites estreitos, como alturas de adultos, ou atribuídos, como telefones, não a seguem.', 'Se você listar a população de todos os municípios brasileiros, verá que bem mais cidades têm populações começando com 1 (1.200, 15.000, 180.000) do que com 9.', null, null, 'Proceedings of the American Philosophical Society, 78(4), 1938', 'matematica-que-engana', 3, 'rascunho'
from public.sources s where s.title = 'The Law of Anomalous Numbers' and s.author is not distinct from 'Frank Benford'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'avi-gimli-planador', s.id, 'curiosidade', 'Um Boeing 767 ficou sem combustível a 12 km de altura — e pousou planando numa antiga base aérea', 'Em 1983, o voo 143 da Air Canada decolou com cerca de metade do combustível necessário: o cálculo foi feito em libras quando deveria ser em quilos. Os dois motores pararam. O comandante, que também era piloto de planador, levou o jato até uma pista desativada em Gimli, no Canadá. Ninguém morreu.', 'Em qualquer conta importante — dose de remédio, receita, orçamento —, escreva a unidade ao lado de cada número. Muitos erros graves nascem da mistura de unidades, não da matemática.', 'O Canadá estava migrando para o sistema métrico, e o 767 era um dos primeiros aviões da frota a usar quilos. Com o indicador de combustível com defeito, a equipe mediu os tanques com uma vareta e converteu volume em massa usando o fator de libras por litro, não de quilos por litro. O avião recebeu menos da metade do combustível que os pilotos pensavam.

Em 23 de julho de 1983, a cerca de 41 mil pés, os motores pararam um após o outro, e a maioria dos instrumentos se apagou. Uma pequena turbina de emergência, que desce do avião e gira com o vento, manteve os comandos básicos. O comandante Robert Pearson planou o jato, e o copiloto Maurice Quintal, que tinha servido na base de Gimli, sugeriu a pista.

A pista tinha virado área de corridas de carros, e havia gente no local. Para perder altura, Pearson usou uma manobra de planador, a glissada. O trem do nariz cedeu no pouso, e houve só ferimentos leves na evacuação.', 'Em 1999, a sonda Mars Climate Orbiter, da NASA, foi perdida em Marte porque uma equipe usou unidades americanas e outra, métricas — o mesmo tipo de erro, sem a sorte de Gimli.', null, null, 'Air Canada Flight 143, 23 de julho de 1983', 'avioes-por-dentro', 1, 'rascunho'
from public.sources s where s.title = 'Freefall: From 41,000 Feet to Zero' and s.author is not distinct from 'William Hoffer e Marilyn Mona Hoffer'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'avi-janelas-redondas', s.id, 'curiosidade', 'Janelas de avião são arredondadas porque cantos retos ajudaram a derrubar os primeiros jatos de passageiros', 'O de Havilland Comet, primeiro jato comercial do mundo, entrou em serviço em 1952. Em 1954, dois deles se despedaçaram em pleno voo. A investigação mostrou trincas de fadiga do metal nascendo em cantos de aberturas da fuselagem, onde o esforço se concentrava.', 'Em qualquer projeto, procure os “cantos”: os pontos onde a carga se concentra. Em pessoas e equipes também — quem recebe todas as tarefas urgentes é onde a trinca começa.', 'A cada voo, a cabine de um avião é pressurizada e despressurizada, como um balão que infla e esvazia. Esse ciclo repetido cansa o metal, um fenômeno chamado fadiga. Em lugares com cantos vivos, a tensão se concentra muito mais do que no resto da chapa, e pequenas trincas começam ali.

Depois dos acidentes, os britânicos fizeram um teste inédito: colocaram uma fuselagem inteira de Comet num tanque de água e a pressurizaram milhares de vezes, simulando voos. Ela se rompeu, com a falha partindo de um canto de abertura. Os engenheiros também concluíram que a estrutura fora calculada com margens insuficientes para a fadiga.

As lições mudaram a aviação: aberturas com cantos arredondados, que distribuem a tensão, testes de fadiga em escala real e estruturas projetadas para que uma trinca não leve à falha total. O Comet voltou a voar redesenhado, mas os jatos americanos já tinham tomado o mercado.', 'Se você rasgar uma folha de papel com um pequeno corte em V, ela se rasga fácil a partir da ponta. Com um furo redondo no fim do corte, fica bem mais difícil — o mesmo princípio das janelas.', null, null, 'Engineering Failure Analysis, 4(2), 1997', 'avioes-por-dentro', 2, 'rascunho'
from public.sources s where s.title = 'Fatigue failure of the de Havilland Comet I' and s.author is not distinct from 'P. A. Withey'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'avi-altitude-cruzeiro', s.id, 'ideia', 'Aviões voam a 10 ou 12 km de altura porque lá o ar é ralo: menos resistência, menos combustível', 'A cerca de 11 mil metros, o ar tem só algo como um quarto da densidade do nível do mar. O avião enfrenta muito menos resistência do ar e pode voar mais rápido gastando menos. Ainda há ar suficiente para as asas sustentarem o avião e para os motores funcionarem.', 'Quando ouvir o piloto anunciar a “altitude de cruzeiro”, lembre: a subida gasta muito combustível, e é lá em cima que o avião economiza. Por isso voos muito curtos são os menos eficientes por quilômetro.', 'A resistência do ar cresce com a densidade dele e com o quadrado da velocidade. Ao subir, a densidade cai rapidamente: na altitude típica de cruzeiro, a resistência para a mesma velocidade fica bem menor. Os motores a jato também funcionam com mais eficiência no ar frio, que nessas altitudes chega a cerca de 50 graus negativos.

Há limites. Com ar demais rarefeito, as asas precisariam de velocidade muito maior para gerar sustentação, e os motores perderiam empuxo. Cada avião tem uma faixa ideal, que muda com o peso: no começo do voo, cheio de combustível, ele voa mais baixo; à medida que queima combustível e fica mais leve, pode subir em degraus.

Voar alto tem outras vantagens: a maior parte das nuvens e das tempestades fica abaixo, e há mais tempo para reagir em emergências. O preço é a necessidade de pressurizar a cabine, já que nessa altitude uma pessoa perderia a consciência em poucos segundos ou minutos sem oxigênio.', 'A cabine é pressurizada como se você estivesse a cerca de 2.000 metros de altitude, parecido com a pressão de uma cidade de montanha. Por isso os ouvidos estalam e as garrafas de plástico amassam na descida.', null, null, 'Earth Atmosphere Model', 'avioes-por-dentro', 3, 'rascunho'
from public.sources s where s.title = 'Earth Atmosphere Model' and s.author is not distinct from 'NASA Glenn Research Center'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'arte-monet-catarata', s.id, 'curiosidade', 'As últimas pinturas de Monet ficaram avermelhadas porque ele estava ficando cego de catarata', 'A partir de 1912, Claude Monet foi diagnosticado com catarata nos dois olhos. O cristalino amarelado filtrava os azuis e embaçava tudo. Suas pinturas da ponte japonesa em Giverny ficaram cheias de marrons, vermelhos e amarelos. Depois de operar um olho em 1923, ele se chocou com algumas das cores que tinha usado.', 'Faça exames de vista regularmente, especialmente depois dos 50. A catarata se instala devagar, e muita gente só percebe quanto perdeu de cor e nitidez depois da cirurgia.', 'O cristalino é a lente natural do olho. Com a idade, ele pode ficar opaco e amarelado — a catarata. Uma lente amarelada absorve a luz azul e violeta, então o mundo aparece mais quente, escuro e borrado. Para um pintor que vivia de observar a luz, isso foi devastador.

O oftalmologista Michael Marmor, da Universidade Stanford, fez simulações de como Monet enxergaria suas próprias telas com a catarata. Nas pinturas da fase de maior perda, o pintor pode ter tido dificuldade de distinguir os tons que escolhia, guiando-se pelos rótulos dos tubos e pela memória. Monet escreveu a amigos que as cores já não tinham a mesma intensidade para ele.

Aos 82 anos, operou o olho direito. A cirurgia da época retirava o cristalino, e por um tempo ele viu tudo azulado. Com óculos ajustados, voltou a pintar e retocou algumas telas. Até hoje, historiadores discutem o quanto daquela fase era doença e quanto era escolha artística.', 'Pacientes de catarata frequentemente se surpreendem depois da cirurgia: o branco das paredes, que parecia amarelado, volta a ser branco, e os azuis do céu ficam intensos.', null, null, 'Archives of Ophthalmology, 124(12), 2006', 'olhos-dos-pintores', 1, 'rascunho'
from public.sources s where s.title = 'Ophthalmology and Art: Simulation of Monet''s Cataracts and Degas'' Retinal Disease' and s.author is not distinct from 'Michael Marmor'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'arte-degas-retina', s.id, 'curiosidade', 'Degas foi perdendo a visão central por décadas — e suas bailarinas foram ficando cada vez mais soltas', 'Edgar Degas, famoso pelas bailarinas, teve problemas de visão desde cerca dos 36 anos, provavelmente uma doença da retina. Com o tempo, suas obras passaram a ter traços mais grossos, menos detalhe e cores mais fortes. Ele trocou a pintura a óleo pelo pastel e pela escultura.', 'Quando uma limitação aparecer — física, de tempo ou de dinheiro —, pergunte como mudar o método em vez de parar. Degas trocou de técnica e criou uma fase inteira nova.', 'Degas se queixava da visão desde o início dos anos 1870, quando serviu na Guerra Franco-Prussiana. Tinha sensibilidade à luz forte e dificuldade crescente com detalhes. Pela descrição dos sintomas, oftalmologistas modernos suspeitam de uma doença progressiva da retina que afetava a área central da visão.

Na mesma pesquisa em que simulou a catarata de Monet, Michael Marmor mostrou como Degas veria suas próprias obras tardias. Com a visão borrada, as pinceladas largas e os contornos simplificados das pinturas do fim da vida provavelmente pareciam a ele bem mais suaves e acabados do que parecem para nós.

O pastel e a modelagem em cera eram técnicas mais adequadas a quem enxergava mal de perto: permitiam trabalhar com as mãos, com gestos amplos, sem depender de detalhes finos. A famosa escultura A pequena bailarina de 14 anos é dessa época. Degas parou de trabalhar por volta de 1912, quase cego.', 'Comparar uma bailarina de Degas de 1874, cheia de detalhes, com uma de 1899, feita em blocos de cor, é ver em duas telas a mistura de evolução artística e perda de visão.', null, null, 'Archives of Ophthalmology, 124(12), 2006', 'olhos-dos-pintores', 2, 'rascunho'
from public.sources s where s.title = 'Ophthalmology and Art: Simulation of Monet''s Cataracts and Degas'' Retinal Disease' and s.author is not distinct from 'Michael Marmor'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'arte-el-greco-astigmatismo', s.id, 'ideia', 'Diziam que El Greco pintava figuras alongadas por ter astigmatismo — um argumento simples derruba a teoria', 'As figuras de El Greco são longas e esticadas. Em 1913, um oftalmologista sugeriu que era defeito de visão. Mas, se o pintor visse tudo esticado, veria também a tela esticada — e copiaria as proporções normais. A distorção se anularia. O alongamento era escolha de estilo.', 'Diante de uma explicação curiosa, teste se ela não se anula sozinha. Muitas teorias populares falham num raciocínio de um minuto.', 'Doménikos Theotokópoulos, o El Greco, nasceu em Creta em 1541 e trabalhou em Veneza, Roma e Toledo. Suas figuras de santos e nobres, alongadas e com cores intensas, destoam da pintura espanhola da época. A explicação médica, proposta pelo oftalmologista Germán Beritens, ficou popular: astigmatismo faria o pintor ver tudo mais comprido.

O psicólogo Stuart Anstis mostrou o erro em 2002. Um pintor compara o que vê do modelo com o que vê na tela. Se os olhos alongam ambos do mesmo jeito, ele ajusta a pintura até as duas imagens parecerem iguais — ou seja, pinta as proporções reais. Anstis fez o teste com voluntários usando lentes que distorcem a visão: depois de um tempo, eles desenhavam formas normais.

Historiadores da arte apontam que El Greco veio da tradição bizantina dos ícones e do maneirismo italiano, estilos que já alongavam figuras para criar efeito espiritual. Algumas de suas figuras, aliás, são alongadas em direções diferentes na mesma tela.', 'O mesmo argumento vale para quem usa óculos de grau errado: ao copiar um desenho, a pessoa erra a nitidez, mas não as proporções, porque vê original e cópia com a mesma distorção.', null, null, 'Leonardo, 35(2), 2002', 'olhos-dos-pintores', 3, 'rascunho'
from public.sources s where s.title = 'Was El Greco Astigmatic?' and s.author is not distinct from 'Stuart Anstis'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'sau-passos-dia', s.id, 'ideia', 'Não precisa chegar a 10 mil passos: para quem tem mais de 60 anos, o benefício se estabiliza entre 6 e 8 mil', 'Uma análise de 15 estudos com cerca de 47 mil adultos relacionou mais passos por dia a menor risco de morte. Mas o benefício parou de crescer por volta de 6 mil a 8 mil passos nos mais velhos, e 8 mil a 10 mil nos mais jovens. A meta redonda de 10 mil nasceu de uma campanha de marketing japonesa.', 'Descubra sua média atual de passos no celular. Em vez de pular para 10 mil, some mil passos por dia a cada semana — uma volta no quarteirão após o almoço já faz isso.', 'A meta de 10 mil passos ficou famosa no Japão nos anos 1960, com um pedômetro chamado manpo-kei, que significa “medidor de 10 mil passos”. O número era fácil de lembrar, mas não vinha de estudos.

Amanda Paluch e colegas reuniram dados de 15 estudos que acompanharam pessoas por anos. Os adultos no grupo de mais passos tiveram um risco de morte bem menor do que os do grupo de menos passos. O ganho foi grande nos primeiros milhares de passos e foi se achatando depois.

Para adultos com 60 anos ou mais, a curva se estabilizou entre 6 mil e 8 mil passos diários; para os mais jovens, entre 8 mil e 10 mil. A velocidade dos passos, nessa análise, pesou menos do que a quantidade. Estudos assim mostram associação, não prova de causa, mas a mensagem é animadora: quem anda pouco ganha muito com um pouco mais.', 'Uma pessoa sedentária que passa de 3 mil para 6 mil passos por dia, com caminhadas de 15 minutos de manhã e à tarde, provavelmente obtém mais benefício do que alguém que vai de 10 mil para 13 mil.', null, null, 'The Lancet Public Health, 7(3), 2022', 'exercicio-remedio', 1, 'rascunho'
from public.sources s where s.title = 'Daily steps and all-cause mortality: a meta-analysis of 15 international cohorts' and s.author is not distinct from 'Amanda Paluch et al.'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'sau-forca-preensao', s.id, 'curiosidade', 'A força do seu aperto de mão previu o risco de morte melhor do que a pressão arterial, num estudo com 140 mil pessoas', 'O estudo PURE mediu a força de preensão de adultos em 17 países e os acompanhou por cerca de quatro anos. Cada 5 quilos a menos de força se associou a um risco de morte 16% maior. A força da mão funciona como um termômetro da musculatura e da saúde geral.', 'Inclua exercícios de força duas vezes por semana: agachamentos na cadeira, flexões na parede, carregar sacolas. Pendurar-se numa barra ou apertar uma bolinha também treina a pegada.', 'Darryl Leong e colegas mediram, com um aparelho chamado dinamômetro, a força com que quase 140 mil adultos, de 35 a 70 anos, apertavam uma alça. Os países incluíam desde nações ricas até de renda baixa, entre eles o Brasil.

Ao longo do acompanhamento, força menor esteve ligada a mais mortes por todas as causas, por doenças cardiovasculares e a mais infartos e derrames. Como preditor de morte, a força de preensão se saiu melhor do que a pressão arterial sistólica. Os autores destacam que é um teste simples, barato e rápido.

A força da mão em si provavelmente não é a causa. Ela reflete a massa e a qualidade dos músculos do corpo todo, que tendem a diminuir com a idade, o sedentarismo e as doenças. Músculos fortes ajudam a controlar o açúcar no sangue, proteger contra quedas e manter a independência na velhice. A boa notícia é que força pode ser treinada em qualquer idade.', 'Pessoas de 80 ou 90 anos que começam treino de força supervisionado ganham força de forma mensurável em poucas semanas, segundo vários estudos — e passam a levantar da cadeira com mais facilidade.', null, null, 'The Lancet, 386(9990), 2015', 'exercicio-remedio', 2, 'rascunho'
from public.sources s where s.title = 'Prognostic value of grip strength: findings from the Prospective Urban Rural Epidemiology (PURE) study' and s.author is not distinct from 'Darryl Leong et al.'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'sau-exercicio-depressao', s.id, 'ideia', 'Caminhar, correr, fazer ioga ou musculação reduziu sintomas de depressão com efeito comparável a terapia', 'Uma grande revisão de 2024, com 218 estudos e mais de 14 mil participantes, comparou tipos de exercício no tratamento da depressão. Caminhada ou corrida, ioga e treino de força tiveram efeitos moderados. Quanto mais intensa a atividade, maior tendia a ser o benefício.', 'Se estiver para baixo, combine com alguém uma caminhada em horário fixo, três vezes por semana. Companhia e compromisso ajudam a sair de casa quando a vontade falta — e isso não substitui buscar um profissional.', 'Michael Noetel e colegas fizeram uma meta-análise em rede, um tipo de estudo que compara vários tratamentos ao mesmo tempo, mesmo quando eles não foram testados lado a lado. Os resultados foram publicados no BMJ.

Caminhada ou corrida, ioga e treino de força se destacaram, com efeitos que os autores consideraram comparáveis aos da psicoterapia e, em alguns casos, ao uso de antidepressivos — embora a confiança em parte das evidências fosse baixa, porque muitos estudos eram pequenos. Ioga e treino de força pareceram ser mais bem aceitos, com menos desistências.

Os mecanismos prováveis incluem mudanças em substâncias cerebrais, melhora do sono, sensação de conquista e contato social. Os autores sugerem que o exercício seja considerado uma opção central no tratamento, junto com terapia e remédios. Ninguém deve parar um tratamento por conta própria, mas mexer o corpo é uma das ferramentas mais acessíveis que existem.', 'Grupos de corrida e caminhada em parques, comuns em muitas cidades, unem três fatores do estudo: atividade física, rotina e convivência.', null, null, 'BMJ, 384, 2024', 'exercicio-remedio', 3, 'rascunho'
from public.sources s where s.title = 'Effect of exercise for depression: systematic review and network meta-analysis of randomised controlled trials' and s.author is not distinct from 'Michael Noetel et al.'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'esto-stockdale', s.id, 'ideia', 'Preso e torturado por mais de sete anos, um piloto sobreviveu com as lições de Epicteto — e sem otimismo ingênuo', 'James Stockdale, piloto da Marinha americana, foi abatido no Vietnã em 1965. Tinha estudado Epicteto na universidade. Na prisão, separou o que estava e o que não estava sob seu controle. E notou que os prisioneiros otimistas demais, que esperavam sair “até o Natal”, eram os que se abatiam.', 'Diante de uma crise longa, faça duas listas: os fatos duros que você precisa encarar e as razões concretas para acreditar que vai passar por isso. Mantenha as duas ao mesmo tempo.', 'Ao saltar de paraquedas do avião atingido, Stockdale disse a si mesmo que estava deixando o mundo da tecnologia e entrando no mundo de Epicteto. Passou mais de sete anos como prisioneiro em Hanói, quatro deles em isolamento, sendo torturado várias vezes. Era o oficial de mais alta patente entre os presos e organizou regras de resistência para o grupo.

Em palestras e no ensaio Coragem sob fogo, ele descreveu como o estoicismo o ajudou: a dignidade, a vontade e o julgamento eram dele; o corpo, a liberdade e a reputação não. Pensar assim impedia que os captores controlassem o que realmente importava.

Anos depois, o escritor Jim Collins o entrevistou e cunhou o termo paradoxo de Stockdale. Os otimistas que marcavam datas de libertação se decepcionavam repetidamente e morriam de desânimo. Stockdale manteve a certeza de que sairia, mas sem nunca negar a brutalidade de sua situação.', 'Quem enfrenta um tratamento longo de saúde pode adotar a mesma atitude: aceitar que serão meses difíceis e, ao mesmo tempo, confiar que vai atravessá-los, em vez de apostar numa cura rápida.', null, null, 'Courage Under Fire: Testing Epictetus''s Doctrines in a Laboratory of Human Behavior (1993)', 'estoicos-sob-pressao', 1, 'rascunho'
from public.sources s where s.title = 'Courage Under Fire: Testing Epictetus''s Doctrines in a Laboratory of Human Behavior' and s.author is not distinct from 'James Stockdale'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'esto-terapia-cognitiva', s.id, 'ideia', 'A terapia mais estudada da psicologia moderna admite ter uma raiz de quase 2 mil anos: os estoicos', 'Albert Ellis, que criou a terapia racional-emotiva nos anos 1950, citava Epicteto como inspiração. Aaron Beck, pai da terapia cognitiva, escreveu que as origens filosóficas de sua abordagem remontam aos estoicos. A ideia central é a mesma: o que nos perturba é a interpretação que fazemos dos fatos.', 'Quando sentir uma emoção forte, escreva três colunas: o que aconteceu, o que eu pensei sobre isso, o que eu senti. Depois pergunte se existe outra interpretação possível para o mesmo fato.', 'No Manual, Epicteto afirma que as pessoas não se perturbam com as coisas, mas com as opiniões sobre as coisas. A morte não é terrível, diz ele; terrível é a opinião de que a morte é terrível. Mudar o julgamento muda a emoção.

Ellis, psicólogo americano, se frustrou com a psicanálise e criou uma terapia mais direta, em que o paciente identifica crenças rígidas — “eu preciso ser aprovado por todos” — e as questiona. Ele dizia que Epicteto tinha expressado o princípio melhor do que ninguém. Beck desenvolveu algo parecido ao estudar pessoas com depressão, que tinham pensamentos automáticos negativos sobre si, o mundo e o futuro.

A terapia cognitivo-comportamental, herdeira das duas, tem forte evidência para depressão, ansiedade e outros problemas. Ela acrescenta ao estoicismo testes práticos: em vez de só pensar diferente, o paciente faz experimentos para verificar se suas previsões se confirmam.', 'Um colega não responde sua mensagem. O pensamento “ele está chateado comigo” gera ansiedade; “ele deve estar ocupado” gera calma. O fato é o mesmo; o que muda é a interpretação.', null, 'Não são as coisas que perturbam os homens, mas as opiniões sobre as coisas.', 'Manual (Enchiridion), 5', 'estoicos-sob-pressao', 2, 'rascunho'
from public.sources s where s.title = 'Manual (Enchiridion)' and s.author is not distinct from 'Epicteto'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'esto-marco-peste', s.id, 'curiosidade', 'Marco Aurélio escreveu suas Meditações em meio a guerras e a uma peste que matou milhões no Império Romano', 'As anotações que viraram um clássico não foram escritas em paz. Marco Aurélio governou durante a chamada Peste Antonina, provavelmente uma epidemia de varíola, e passou anos em campanhas militares no Danúbio. Escrevia à noite, em grego, para si mesmo — e nunca pensou em publicar.', 'Ao fim de um dia difícil, escreva três linhas só para você: o que aconteceu, o que estava sob seu controle e como quer agir amanhã. Não é para ninguém ler.', 'A Peste Antonina chegou ao Império Romano por volta de 165 d.C., possivelmente trazida por soldados que voltavam de campanhas no Oriente. Pelas descrições do médico Galeno, muitos historiadores acreditam que era varíola. As estimativas de mortos variam muito, mas ficam na casa dos milhões, e o imperador Lúcio Vero, que dividia o trono com Marco, morreu em 169, possivelmente da doença.

Ao mesmo tempo, Marco enfrentava invasões de povos germânicos na fronteira do Danúbio. Grande parte das Meditações foi escrita em acampamentos militares. Os textos repetem lembretes: a vida é breve, as coisas mudam, o que importa é agir com justiça e serenidade.

Um dos trechos compara duas pestes. A doença que infecta o ar atinge os animais enquanto animais; a corrupção da mente atinge os homens enquanto homens, e é muito pior. Para Marco, a maior ameaça não era o que acontecia ao corpo, mas perder o caráter diante da crise.', 'Durante a pandemia de 2020, as vendas das Meditações cresceram, e muitos leitores relataram encontrar conforto em alguém que tinha enfrentado uma epidemia quase 2 mil anos antes.', null, 'A corrupção da mente é uma peste muito maior do que qualquer infecção e mudança do ar que nos rodeia.', 'Meditações, IX, 2', 'estoicos-sob-pressao', 3, 'rascunho'
from public.sources s where s.title = 'Meditações' and s.author is not distinct from 'Marco Aurélio'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'lin-bebes-cidadaos-mundo', s.id, 'curiosidade', 'Bebês de 6 meses distinguem sons de qualquer língua do mundo — e perdem essa capacidade antes do primeiro aniversário', 'Em 1984, pesquisadores mostraram que bebês canadenses de língua inglesa com 6 a 8 meses percebiam diferenças entre sons do híndi e de uma língua indígena que adultos ingleses não percebiam. Entre 10 e 12 meses, a maioria já não conseguia. O cérebro estava se especializando na língua de casa.', 'Se quiser que uma criança tenha contato com outra língua, comece cedo e com pessoas reais falando com ela: canções, histórias e brincadeiras contam mais do que aulas formais.', 'Cada língua usa um conjunto diferente de sons para distinguir palavras. No híndi, por exemplo, existem dois tipos de “t” que, para quem fala inglês ou português, soam iguais. Janet Werker e Richard Tees testaram se bebês percebiam essas diferenças usando um truque: eles aprendiam a virar a cabeça quando o som mudava, e eram recompensados com um brinquedo que se mexia.

Os bebês mais novos percebiam as mudanças em línguas que nunca tinham ouvido. Alguns meses depois, essa sensibilidade caía, enquanto bebês que cresciam ouvindo híndi continuavam a perceber. É como se o cérebro afinasse a audição para os sons que importam no ambiente.

Isso não significa que adultos não aprendem novos sons — aprendem, mas com mais esforço. Também explica por que japoneses adultos têm dificuldade com o “r” e o “l” do inglês, e por que brasileiros confundem certas vogais do francês.', 'Um bebê filho de brasileiros que vive no Japão, ouvindo as duas línguas desde cedo, mantém a sensibilidade aos sons de ambas sem nenhum esforço consciente.', null, null, 'Infant Behavior and Development, 7(1), 1984', 'bebes-e-linguas', 1, 'rascunho'
from public.sources s where s.title = 'Cross-language speech perception: Evidence for perceptual reorganization during the first year of life' and s.author is not distinct from 'Janet Werker e Richard Tees'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'lin-bebes-tela-vs-pessoa', s.id, 'curiosidade', 'Bebês aprenderam sons do mandarim com uma pessoa de verdade — mas nada com o mesmo conteúdo em vídeo', 'Em 2003, Patricia Kuhl colocou bebês americanos de 9 meses em 12 sessões com uma falante de mandarim, que brincava e lia para eles. Eles mantiveram a capacidade de distinguir sons do mandarim. Outro grupo viu a mesma pessoa, com o mesmo conteúdo, em vídeo ou só em áudio. Não aprendeu nada.', 'Para bebês e crianças pequenas, troque tempo de tela por conversa cara a cara. Narrar o que vocês estão fazendo juntos — “agora vamos lavar a mão” — já é ensino de língua.', 'Patricia Kuhl, Feng-Ming Tsao e Huei-Mei Liu queriam saber se a perda de sensibilidade a sons estrangeiros, que acontece no fim do primeiro ano, poderia ser revertida com exposição curta. Bebês de famílias que falavam inglês receberam 12 sessões de 25 minutos ao longo de quatro semanas com falantes nativos de mandarim.

O grupo que teve interação ao vivo passou a distinguir um contraste de sons do mandarim quase tão bem quanto bebês de Taiwan da mesma idade. Os grupos que viram as mesmas pessoas em vídeo ou ouviram as gravações ficaram iguais ao grupo de controle, que tinha ouvido só inglês.

Os pesquisadores concluíram que, nessa idade, a aprendizagem de sons depende de interação social: atenção compartilhada, olhar para o mesmo objeto, reagir um ao outro. O cérebro do bebê parece tratar a pessoa presente como um sinal de que aqueles sons importam.', 'Pais que leem um livro apontando as figuras e esperando a reação do bebê fazem exatamente o tipo de interação que o estudo mostrou ser decisivo.', null, null, 'PNAS, 100(15), 2003', 'bebes-e-linguas', 2, 'rascunho'
from public.sources s where s.title = 'Foreign-language experience in infancy: Effects of short-term exposure and social interaction on phonetic learning' and s.author is not distinct from 'Patricia Kuhl, Feng-Ming Tsao e Huei-Mei Liu'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'lin-turnos-conversa', s.id, 'ideia', 'Mais do que quantas palavras uma criança ouve, conta quantas vezes ela conversa de volta', 'Pesquisadores do MIT gravaram o dia a dia de crianças de 4 a 6 anos e examinaram seus cérebros. O número de “turnos de conversa” — falas alternadas entre adulto e criança — previu a atividade em áreas da linguagem e as notas em testes verbais melhor do que o total de palavras que elas ouviam.', 'Faça perguntas abertas às crianças (“o que você acha que vai acontecer?”) e espere a resposta antes de falar de novo. Uma conversa de vai e volta vale mais do que um monólogo cheio de palavras.', 'Por décadas, se falou numa “lacuna de 30 milhões de palavras”: crianças de famílias mais pobres ouviriam muito menos palavras nos primeiros anos, o que explicaria diferenças na escola. Rachel Romeo e colegas quiseram saber o que, dessa experiência, realmente importa para o cérebro.

As famílias usaram gravadores por dois dias inteiros. Depois, as crianças ouviram histórias dentro de um aparelho de ressonância. Quanto mais turnos de conversa a criança tinha em casa, mais ativa ficava a área de Broca, ligada à produção e ao processamento da linguagem. Os turnos explicaram parte da relação entre renda familiar e habilidades verbais.

A mensagem é encorajadora: não é preciso falar sem parar nem ter vocabulário sofisticado. O que conta é a troca — a criança fala, o adulto responde, a criança responde de novo. Estudos posteriores com programas de orientação aos pais encontraram aumento nos turnos e mudanças no cérebro das crianças.', 'No jantar, em vez de perguntar “como foi a escola?”, que rende um “bom”, pergunte “qual foi a coisa mais engraçada que aconteceu hoje?” e continue a partir da resposta.', null, null, 'Psychological Science, 29(5), 2018', 'bebes-e-linguas', 3, 'rascunho'
from public.sources s where s.title = 'Beyond the 30-Million-Word Gap: Children''s Conversational Exposure Is Associated With Language-Related Brain Function' and s.author is not distinct from 'Rachel Romeo et al.'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'nat-mimosa-memoria', s.id, 'curiosidade', 'Uma planta sem cérebro aprendeu que cair não era perigoso — e lembrou disso por quase um mês', 'A dormideira fecha as folhas quando é tocada. Numa experiência de 2014, vasos dela foram derrubados de 15 centímetros, repetidas vezes, sem dano. Depois de algumas quedas, as plantas pararam de fechar as folhas. Semanas depois, ainda não reagiam à queda, mas continuavam fechando quando eram sacudidas.', 'Observe uma dormideira (Mimosa pudica), comum em terrenos baldios no Brasil: toque uma folha e veja-a se fechar em segundos. Depois pense no custo disso: folha fechada não faz fotossíntese.', 'Fechar as folhas protege a dormideira de herbívoros, mas tem um preço: enquanto fechadas, elas captam menos luz. Faria sentido, então, parar de reagir a um estímulo que se mostra inofensivo. Em animais, isso se chama habituação, uma forma simples de aprendizagem.

Monica Gagliano e colegas montaram um aparelho que deixava os vasos caírem por um trilho. Depois de algumas quedas, as plantas pararam de fechar as folhas. Para descartar cansaço, os pesquisadores as sacudiram de outro jeito: elas voltaram a se fechar. Ou seja, distinguiam um estímulo do outro. Plantas cultivadas com pouca luz, para quem cada minuto de fotossíntese vale mais, aprenderam mais rápido.

O resultado mais surpreendente foi a duração: a “lembrança” persistiu por até 28 dias. Como as plantas fazem isso sem neurônios ainda é discutido, assim como se a palavra aprendizagem é a mais adequada. Mas o estudo ajudou a abrir um campo de pesquisa sobre o comportamento das plantas.', 'O nome dormideira vem justamente das folhas que se fecham, como se a planta dormisse — também é chamada de “não-me-toques” e “sensitiva”.', null, null, 'Oecologia, 175(1), 2014', 'plantas-espertas', 1, 'rascunho'
from public.sources s where s.title = 'Experience teaches plants to learn faster and forget slower in environments where it matters' and s.author is not distinct from 'Monica Gagliano et al.'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'nat-girassol-relogio', s.id, 'curiosidade', 'Girassóis jovens seguem o sol durante o dia e voltam para o leste à noite — e os adultos ficam virados para o leste', 'Pesquisadores mostraram em 2016 que o movimento é controlado por um relógio interno, não só pela luz. Quando o girassol amadurece, para de se mover e fica virado para o nascente. Flores voltadas para o leste esquentam mais cedo e recebem cerca de cinco vezes mais visitas de abelhas.', 'Se plantar girassóis, plante-os de forma que o leste fique livre de sombra. É para lá que as flores maduras vão olhar, e é o sol da manhã que as aquece.', 'Hagop Atamian, Stacey Harmer e colegas, da Universidade da Califórnia em Davis, estudaram o movimento dos girassóis jovens. Durante o dia, o caule cresce mais rápido no lado leste, inclinando a planta para o oeste, acompanhando o sol. À noite, o lado oeste cresce mais, e a planta volta a apontar para o leste, à espera do amanhecer.

Quando os pesquisadores colocaram plantas sob uma luz fixa, o movimento continuou por alguns dias no mesmo ritmo, sinal de um relógio circadiano. Plantas impedidas de se mover, ou viradas ao contrário, cresceram menos.

Com a idade, o caule endurece e o movimento para. Quase todas as flores maduras ficam voltadas para o leste. Os cientistas testaram por quê: flores para o leste esquentam mais rápido de manhã, e abelhas preferem flores mais quentes. Quando aqueceram artificialmente flores viradas para o oeste, elas passaram a atrair mais visitas também.', 'Numa plantação de girassóis já floridos, quase todas as flores olham para o mesmo lado — o leste. Uma foto tirada à tarde, com o sol no oeste, mostra só a parte de trás delas.', null, null, 'Science, 353(6299), 2016', 'plantas-espertas', 2, 'rascunho'
from public.sources s where s.title = 'Circadian regulation of sunflower heliotropism, floral orientation, and pollinator visits' and s.author is not distinct from 'Hagop Atamian et al.'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'nat-plantas-ouvem-lagarta', s.id, 'curiosidade', 'Plantas “ouviram” a gravação de lagartas mastigando e prepararam suas defesas químicas', 'Cientistas gravaram as vibrações que lagartas fazem nas folhas ao mastigar e as reproduziram em plantas da espécie Arabidopsis. Quando essas plantas foram atacadas depois, produziram mais substâncias de defesa do que as que tinham ficado em silêncio. Vibrações de vento ou de insetos inofensivos não tiveram esse efeito.', 'Lembre deste estudo antes de dizer que uma planta “não sente nada”. Ela não tem ouvidos nem cérebro, mas detecta sinais do ambiente e reage a eles de modos bem específicos.', 'Heidi Appel e Rex Cocroft, da Universidade do Missouri, usaram um laser para medir as vibrações minúsculas que uma lagarta produz numa folha enquanto come. Depois, com pequenos atuadores, reproduziram essas vibrações em plantas sem nenhuma lagarta por perto.

Em seguida, lagartas de verdade foram colocadas para comer as plantas. As que tinham recebido as vibrações de mastigação produziram mais glucosinolatos e antocianinas, compostos que tornam as folhas menos saborosas ou tóxicas para insetos. Plantas expostas a vibrações de vento ou ao canto de um inseto que não as ameaça não reagiram dessa forma.

A forma como a planta detecta as vibrações ainda está sendo estudada. Uma hipótese envolve proteínas sensíveis à pressão nas células. O estudo se soma a outras descobertas sobre como plantas percebem toques, sons e substâncias liberadas por vizinhas atacadas.', 'Quando você corta grama, aquele cheiro característico é, em parte, uma mistura de substâncias que as plantas liberam ao serem danificadas — sinais químicos que vizinhas e até insetos predadores conseguem detectar.', null, null, 'Oecologia, 175(4), 2014', 'plantas-espertas', 3, 'rascunho'
from public.sources s where s.title = 'Plants respond to leaf vibrations caused by insect herbivore chewing' and s.author is not distinct from 'Heidi Appel e Rex Cocroft'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'bra-santos-dumont-14bis', s.id, 'curiosidade', 'Santos-Dumont voou diante de uma multidão em Paris — e pediu a um amigo joalheiro um relógio que pudesse usar no pulso', 'Em 1906, o 14-bis decolou por conta própria em Paris, com testemunhas oficiais, e voou 220 metros em novembro. Anos antes, Santos-Dumont pediu ao amigo Louis Cartier um relógio que pudesse ver sem tirar as mãos dos comandos. O modelo Santos ajudou a popularizar o relógio de pulso entre homens.', 'Leia um trecho de “Os meus balões”, a autobiografia de Santos-Dumont, disponível gratuitamente em inglês no Projeto Gutenberg. Ele conta com bom humor os acidentes e os voos sobre Paris.', 'Alberto Santos-Dumont, filho de um rico cafeicultor mineiro, se mudou para Paris e ficou famoso primeiro com dirigíveis. Em 1901, ganhou um prêmio ao contornar a Torre Eiffel e voltar ao ponto de partida em menos de 30 minutos. Ele estacionava o dirigível perto de cafés e restaurantes e virou celebridade na cidade.

Em 23 de outubro de 1906, no campo de Bagatelle, o 14-bis voou cerca de 60 metros, decolando com seus próprios meios, diante de juízes do Aeroclube da França. Em 12 de novembro, voou 220 metros em cerca de 21 segundos, o primeiro recorde de distância de avião homologado. Os irmãos Wright tinham voado antes, em 1903, mas em testes com poucas testemunhas, e por isso a disputa sobre quem foi o primeiro continua.

Santos-Dumont não patenteou suas invenções e divulgou os desenhos do avião Demoiselle para quem quisesse construí-lo. O relógio de pulso que pediu a Cartier, por volta de 1904, foi lançado comercialmente em 1911.', 'Em Paris, um monumento em Saint-Cloud lembra os voos de Santos-Dumont. No Brasil, a cidade mineira onde ele nasceu, antes chamada Palmira, foi rebatizada com seu nome.', null, null, 'My Airships (1904)', 'invencoes-brasileiras', 1, 'rascunho'
from public.sources s where s.title = 'My Airships' and s.author is not distinct from 'Alberto Santos-Dumont'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'bra-landell-moura', s.id, 'curiosidade', 'Um padre gaúcho registrou nos Estados Unidos, em 1904, a patente de um telefone sem fio', 'Roberto Landell de Moura, padre e cientista nascido em Porto Alegre, fez experimentos de transmissão da voz sem fios em São Paulo por volta de 1900. Sem apoio no Brasil, foi aos Estados Unidos e obteve três patentes em 1904: um transmissor de ondas, um telégrafo e um telefone sem fio.', 'Procure no Google Patents a patente US775337, “Wireless telephone”, de Landell de Moura. Ver os desenhos originais de um pioneiro brasileiro é uma boa porta de entrada para a história do rádio.', 'Landell de Moura estudou em Roma, onde se interessou por física e química, e voltou ao Brasil como padre. Em paralelo ao sacerdócio, pesquisava a transmissão de sinais e da voz humana a distância. Jornais de São Paulo registraram, em 1900, uma demonstração pública de transmissão entre o alto de Santana e a avenida Paulista, a vários quilômetros.

Sua trajetória foi difícil. Parte da população via com desconfiança um padre fazendo experimentos com eletricidade, e há relatos de que seu laboratório foi destruído. O governo brasileiro concedeu uma patente em 1901, mas ele não conseguiu financiamento para desenvolver os aparelhos.

Nos Estados Unidos, registrou as patentes de 1904. Historiadores discutem o quanto seus aparelhos se aproximavam do rádio moderno e quanto a falta de documentação apaga seus feitos. Em 2011, ele foi inscrito no Livro dos Heróis e Heroínas da Pátria, e é lembrado como um dos pioneiros das telecomunicações.', 'Na mesma época, o italiano Guglielmo Marconi transmitia sinais de telégrafo sem fio através do Atlântico, com grande apoio financeiro. O contraste mostra quanto recursos e divulgação pesam na memória de uma invenção.', null, null, 'US Patent 775,337 (1904)', 'invencoes-brasileiras', 2, 'rascunho'
from public.sources s where s.title = 'Wireless telephone — US Patent 775,337' and s.author is not distinct from 'Roberto Landell de Moura'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'bra-urna-eletronica', s.id, 'curiosidade', 'Desde 2000, o Brasil é um dos poucos países que vota e apura tudo eletronicamente — o resultado sai em horas', 'A urna eletrônica brasileira estreou em 1996, em 57 cidades. Em 2000, todas as eleições do país passaram a usá-la. Antes, a apuração de votos em papel podia levar dias e era vulnerável a fraudes como votos trocados durante a contagem.', 'Antes da próxima eleição, procure no site do TSE como funcionam os testes públicos de segurança, em que investigadores tentam atacar a urna. Entender o processo é a melhor resposta a boatos.', 'Até os anos 1990, o eleitor brasileiro escrevia o nome ou número do candidato numa cédula de papel. A contagem era manual, feita por milhares de pessoas, e havia histórico de fraudes, como o preenchimento de cédulas em branco e a troca de votos nos mapas de apuração.

A Justiça Eleitoral desenvolveu a urna eletrônica, usada pela primeira vez nas eleições municipais de 1996. A máquina funciona sem conexão com a internet, registra os votos e, ao fim do dia, imprime um boletim com o total de cada seção, que é afixado na porta e pode ser conferido por qualquer pessoa.

O sistema passa por testes públicos de segurança, auditorias de partidos e, desde 2022, também por testes de integridade em que urnas sorteadas são verificadas no próprio dia da votação. O debate sobre a impressão do voto segue existindo, mas a rapidez e a fiscalização tornaram o modelo brasileiro objeto de estudo em outros países.', 'Em eleições nacionais com mais de 100 milhões de votantes, o resultado do presidente costuma ser conhecido na mesma noite da votação.', null, null, 'Urna eletrônica — Tribunal Superior Eleitoral', 'invencoes-brasileiras', 3, 'rascunho'
from public.sources s where s.title = 'Urna eletrônica' and s.author is not distinct from 'Tribunal Superior Eleitoral'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'mem-paciente-hm', s.id, 'curiosidade', 'Depois de uma cirurgia em 1953, um homem nunca mais formou memórias novas — mas aprendeu habilidades sem saber', 'Henry Molaison, conhecido como H.M., teve partes do cérebro removidas, incluindo o hipocampo, para tratar epilepsia. As crises melhoraram, mas ele passou a esquecer tudo em minutos. Mesmo assim, melhorou dia após dia numa tarefa de desenho no espelho — sem lembrar de tê-la feito antes.', 'Quando aprender um esporte, instrumento ou digitação, lembre: essa memória do “como fazer” é diferente da memória dos fatos e se fortalece com repetição, mesmo quando você não percebe a evolução.', 'O cirurgião William Scoville removeu as partes internas dos lobos temporais de Henry Molaison, então com 27 anos. Ninguém sabia que essas estruturas eram essenciais para a memória. Depois da cirurgia, H.M. mantinha a inteligência, a personalidade e muitas lembranças antigas, mas não conseguia guardar fatos novos: conhecia a mesma pessoa várias vezes no mesmo dia.

A psicóloga Brenda Milner estudou H.M. por décadas. Num experimento, ele desenhava uma estrela olhando só pelo reflexo num espelho, tarefa difícil para qualquer um. Ao longo de três dias, foi ficando cada vez melhor, embora a cada sessão dissesse que nunca tinha feito aquilo.

O caso mostrou que existem sistemas de memória diferentes: um para fatos e eventos, que depende do hipocampo, e outro para habilidades, que usa outras regiões. Molaison morreu em 2008. Seu cérebro foi cortado em mais de 2.400 fatias finas e digitalizado para pesquisa.', 'Pessoas com Alzheimer em fase avançada às vezes ainda tocam piano ou dançam músicas da juventude, mesmo sem reconhecer familiares — a memória de habilidades é mais resistente.', null, null, 'Journal of Neurology, Neurosurgery & Psychiatry, 20(1), 1957', 'memoria-por-dentro', 1, 'rascunho'
from public.sources s where s.title = 'Loss of recent memory after bilateral hippocampal lesions' and s.author is not distinct from 'William Scoville e Brenda Milner'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'mem-taxistas-londres', s.id, 'curiosidade', 'Taxistas de Londres têm parte do hipocampo maior — e ela cresce enquanto decoram a cidade', 'Para dirigir os táxis pretos de Londres, é preciso passar no exame chamado The Knowledge, que exige memorizar cerca de 25 mil ruas. Em 2000, exames de imagem mostraram que taxistas tinham a parte posterior do hipocampo maior do que outras pessoas. Quanto mais anos de profissão, maior.', 'Desligue o GPS em trajetos conhecidos e tente montar o mapa mentalmente. Usar a navegação ativa é um bom exercício para a memória espacial.', 'Eleanor Maguire e colegas, da University College London, compararam o cérebro de 16 taxistas experientes com o de homens que não dirigiam táxi. A região posterior do hipocampo, ligada à memória espacial, era maior nos taxistas, enquanto a anterior era um pouco menor. O tamanho se relacionava com o tempo de profissão.

Restava saber se pessoas com hipocampo maior escolhiam ser taxistas ou se a profissão mudava o cérebro. Em 2011, Katherine Woollett e Maguire acompanharam candidatos ao longo dos três a quatro anos de estudo. Os que passaram no exame mostraram crescimento na região; os que desistiram e as pessoas do grupo de comparação, não.

O estudo é um dos exemplos mais citados de neuroplasticidade: o cérebro adulto muda com o uso intenso. Também teve um custo curioso: os taxistas se saíram pior em algumas tarefas de memória visual nova, sugerindo trocas entre habilidades.', 'Estudantes que se preparam para o exame percorrem a cidade de moto, com uma prancheta e um mapa, por anos — um treino cerebral que ainda resiste aos aplicativos de navegação.', null, null, 'PNAS, 97(8), 2000', 'memoria-por-dentro', 2, 'rascunho'
from public.sources s where s.title = 'Navigation-related structural change in the hippocampi of taxi drivers' and s.author is not distinct from 'Eleanor Maguire et al.'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'mem-efeito-teste', s.id, 'ideia', 'Reler a matéria parece eficiente, mas testar a si mesmo faz lembrar muito mais uma semana depois', 'Num estudo de 2006, estudantes leram um texto. Um grupo releu o texto várias vezes; outro leu uma vez e depois tentou lembrar o que tinha lido. Cinco minutos depois, quem releu estava melhor. Uma semana depois, quem se testou lembrava cerca de 61% contra 40%.', 'Depois de ler um capítulo ou assistir a uma aula, feche o material e escreva tudo de que se lembra. Depois confira o que faltou. Esse esforço de buscar na memória é o que fixa.', 'Henry Roediger e Jeffrey Karpicke compararam duas estratégias. Na primeira, os estudantes estudavam o mesmo texto quatro vezes. Na segunda, estudavam uma vez e faziam três testes de lembrança livre, escrevendo o que sabiam. No teste imediato, a releitura ganhou. Mas, depois de uma semana, o grupo que tinha se testado lembrava bem mais.

O dado mais curioso foi a previsão dos próprios estudantes. Quem só releu achava que ia lembrar mais. Reler dá uma sensação de familiaridade — o texto parece conhecido —, que confundimos com aprendizado. Já o esforço de buscar a informação na memória é desconfortável, mas fortalece o caminho até ela.

Esse fenômeno, chamado efeito do teste ou prática de recuperação, foi replicado em centenas de estudos, com diferentes idades e materiais. Combinado com revisões espaçadas ao longo de dias, é uma das técnicas de estudo com mais evidência que existem.', 'Cartões de memória, com a pergunta de um lado e a resposta do outro, funcionam justamente porque obrigam a tentar lembrar antes de ver a resposta.', null, null, 'Psychological Science, 17(3), 2006', 'memoria-por-dentro', 3, 'rascunho'
from public.sources s where s.title = 'Test-Enhanced Learning: Taking Memory Tests Improves Long-Term Retention' and s.author is not distinct from 'Henry Roediger e Jeffrey Karpicke'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'num-wald-avioes', s.id, 'ideia', 'Na Segunda Guerra, o lugar certo para blindar os aviões era onde os que voltavam não tinham buracos', 'Os aviões que voltavam das missões tinham marcas de tiro nas asas e na fuselagem, e poucas nos motores. A conclusão óbvia era reforçar onde havia buracos. O estatístico Abraham Wald percebeu o contrário: os aviões atingidos nos motores não voltavam para ser contados.', 'Ao estudar casos de sucesso — empresas, pessoas, dietas —, pergunte: quem tentou a mesma coisa e fracassou, e por que não estou vendo essas histórias?', 'Abraham Wald, matemático nascido na Transilvânia que fugiu do nazismo para os Estados Unidos, trabalhava no Statistical Research Group, da Universidade Columbia, que fazia análises para as forças armadas. Uma das questões era como proteger aviões sem deixá-los pesados demais.

Wald desenvolveu métodos para estimar a vulnerabilidade de cada parte do avião a partir dos danos dos aviões que sobreviveram. A ideia central: se os tiros acertam o avião de forma mais ou menos aleatória, as áreas com poucos buracos nos sobreviventes são justamente as que, quando atingidas, derrubam o avião. Os relatórios técnicos foram reunidos e explicados em artigo de 1984; a versão popular da história é uma simplificação dessas análises.

O raciocínio virou o exemplo clássico do viés de sobrevivência: tirar conclusões só dos casos que passaram por um filtro. Ele aparece em conselhos de bilionários que largaram a faculdade, em fundos de investimento que fecharam e sumiram das estatísticas e em prédios antigos “mais resistentes”.', '“As músicas de antigamente eram melhores” é, em parte, viés de sobrevivência: as músicas ruins daquela época foram esquecidas, e só as boas continuam tocando.', null, null, 'Journal of the American Statistical Association, 79(386), 1984', 'numeros-que-enganam', 1, 'rascunho'
from public.sources s where s.title = 'Abraham Wald''s Work on Aircraft Survivability' and s.author is not distinct from 'Marc Mangel e Francisco Samaniego'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'num-paradoxo-simpson', s.id, 'curiosidade', 'Berkeley parecia discriminar mulheres na admissão — mas, olhando departamento por departamento, o viés se invertia', 'Em 1973, a pós-graduação da Universidade da Califórnia em Berkeley admitiu cerca de 44% dos homens e 35% das mulheres. Quando os dados foram separados por departamento, a maioria admitia mulheres em proporção igual ou maior. A diferença vinha de onde cada grupo se candidatava.', 'Quando vir uma média geral comparando grupos — hospitais, escolas, empresas —, pergunte se os grupos estão enfrentando as mesmas situações. Às vezes a comparação certa é dentro de cada categoria.', 'Peter Bickel, Eugene Hammel e J. William O''Connell analisaram mais de 12 mil candidaturas. No total, as mulheres eram admitidas em proporção bem menor. Mas, em cada departamento, a diferença sumia ou favorecia as mulheres.

A explicação estava na escolha dos cursos. As mulheres se candidatavam mais a departamentos muito concorridos, como os de humanidades, que rejeitavam a maioria dos candidatos de qualquer sexo. Os homens iam mais para departamentos como engenharia, com mais vagas por candidato. Somando tudo, as mulheres pareciam piores, porque concorriam em média a vagas mais difíceis.

Isso é o paradoxo de Simpson: uma tendência que aparece em vários grupos pode desaparecer ou se inverter quando os grupos são combinados. Os autores observaram que o viés não estava nos departamentos, mas talvez em etapas anteriores — que levavam as mulheres a se concentrar em áreas com menos financiamento e vagas.', 'Um hospital de referência pode ter taxa de mortalidade geral maior do que um hospital pequeno e, ainda assim, ser melhor para cada tipo de paciente — porque recebe os casos mais graves.', null, null, 'Science, 187(4175), 1975', 'numeros-que-enganam', 2, 'rascunho'
from public.sources s where s.title = 'Sex Bias in Graduate Admissions: Data from Berkeley' and s.author is not distinct from 'Peter Bickel, Eugene Hammel e J. William O''Connell'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'num-nightingale-grafico', s.id, 'curiosidade', 'Florence Nightingale convenceu o governo britânico com um gráfico: a maioria dos soldados morria de doença, não de ferimentos', 'A enfermeira mais famosa da história também foi uma estatística pioneira. Na Guerra da Crimeia, ela coletou dados de mortes nos hospitais militares e criou um gráfico em forma de rosa. Ele mostrava, mês a mês, que doenças evitáveis matavam muito mais soldados do que as batalhas.', 'Quando precisar convencer alguém, transforme os números num desenho simples que mostre uma comparação. Uma imagem clara muitas vezes vale mais do que uma tabela inteira.', 'Em 1854, Nightingale chegou com um grupo de enfermeiras ao hospital militar de Scutari, perto de Istambul. Encontrou esgoto entupido, falta de ventilação, ratos e superlotação. Disenteria, cólera e tifo se espalhavam. A mortalidade era altíssima, e os registros eram desorganizados.

Depois da guerra, com o estatístico William Farr, ela analisou os dados. Para mostrar os resultados a políticos e militares, que dificilmente leriam tabelas, criou o diagrama de área polar: cada mês era uma fatia, e a área colorida mostrava as mortes por doenças, ferimentos e outras causas. A fatia azul, das doenças evitáveis, dominava tudo.

O trabalho ajudou a impulsionar reformas sanitárias no exército e nos hospitais britânicos. Em 1858, ela se tornou a primeira mulher eleita para a Real Sociedade de Estatística. Nightingale também fundou a primeira escola de enfermagem laica em Londres, em 1860.', 'Os painéis de casos e mortes usados por governos na pandemia de covid-19 são herdeiros diretos da ideia de Nightingale: usar gráficos para tomar decisões de saúde pública.', null, null, 'Notes on Matters Affecting the Health, Efficiency, and Hospital Administration of the British Army (1858)', 'numeros-que-enganam', 3, 'rascunho'
from public.sources s where s.title = 'Notes on Matters Affecting the Health, Efficiency, and Hospital Administration of the British Army' and s.author is not distinct from 'Florence Nightingale'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'com-porque-langer', s.id, 'ideia', 'Pedir para furar a fila da copiadora “porque preciso tirar cópias” funcionou quase tanto quanto um motivo real', 'Num estudo de 1978, alguém pedia para passar na frente na fila da copiadora. Sem motivo, 60% deixavam. Com “porque estou com pressa”, 94%. Com o motivo vazio “porque preciso tirar cópias”, 93%. A palavra “porque” parecia bastar — mas só para pedidos pequenos.', 'Sempre que fizer um pedido, diga o motivo. Mas não abuse: para pedidos grandes, as pessoas prestam atenção, e o motivo precisa ser bom de verdade.', 'Ellen Langer, Arthur Blank e Benzion Chanowitz, de Harvard, estudavam o que chamaram de ações sem atenção: comportamentos automáticos que seguimos sem pensar. Numa biblioteca universitária, uma pesquisadora abordava quem estava prestes a usar a copiadora e pedia para passar na frente.

Quando ela queria copiar 5 páginas, um pedido com qualquer “porque” funcionava quase igual, mesmo sem informação nova. As pessoas reagiam à estrutura de um pedido justificado, não ao conteúdo. Quando o pedido era de 20 páginas, o motivo vazio não ajudou nada: apenas o motivo real, a pressa, aumentou as respostas positivas, para cerca de 42%.

O estudo é citado em livros de persuasão, mas sua lição completa é mais interessante: em situações de baixo custo, agimos no piloto automático; quando o custo sobe, passamos a avaliar os argumentos. Saber disso ajuda a pedir com respeito e a perceber quando estamos dizendo “sim” sem pensar.', '“Você pode revisar este texto até amanhã porque vou apresentar na reunião da manhã?” tende a funcionar melhor do que o mesmo pedido sem explicação — e é mais respeitoso com quem vai ajudar.', null, null, 'Journal of Personality and Social Psychology, 36(6), 1978', 'pedir-e-convencer', 1, 'rascunho'
from public.sources s where s.title = 'The mindlessness of ostensibly thoughtful action: The role of “placebic” information in interpersonal interaction' and s.author is not distinct from 'Ellen Langer, Arthur Blank e Benzion Chanowitz'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'com-pe-na-porta', s.id, 'ideia', 'Quem aceitou colar um adesivo pequeno teve muito mais chance de aceitar uma placa enorme no jardim depois', 'Em 1966, pesquisadores pediram a moradores que colocassem no jardim uma placa grande e feia com os dizeres “Dirija com cuidado”. Só 17% aceitaram. Entre os que, duas semanas antes, tinham concordado em exibir um pequeno adesivo sobre direção segura, 76% aceitaram. É a técnica do pé na porta.', 'Para criar um hábito ou conseguir apoio para um projeto, comece com um pedido mínimo — a você mesmo ou aos outros. Um primeiro “sim” pequeno muda a forma como a pessoa se vê.', 'Jonathan Freedman e Scott Fraser, da Universidade Stanford, fizeram uma série de experimentos com moradores da Califórnia. Pesquisadores se apresentavam como voluntários de um comitê de segurança no trânsito. Alguns moradores recebiam primeiro um pedido simples: colocar na janela um adesivo de 7 centímetros. Duas semanas depois, outra pessoa pedia para instalar uma placa grande no jardim.

O efeito apareceu até quando o primeiro pedido era sobre outro assunto, como assinar um abaixo-assinado sobre manter a Califórnia bonita. Os autores sugeriram que, ao aceitar o primeiro pedido, a pessoa passa a se ver como alguém que se envolve em causas cívicas — e age de acordo com essa nova imagem.

A técnica é usada em vendas e campanhas, por isso vale conhecê-la também como defesa. Quando alguém pedir algo grande depois de um pequeno “sim”, avalie o novo pedido por si mesmo, não pela coerência com o primeiro.', 'Um vendedor que pede só “cinco minutos para mostrar o produto” está usando o pé na porta. Concordar com os cinco minutos não obriga a comprar.', null, null, 'Journal of Personality and Social Psychology, 4(2), 1966', 'pedir-e-convencer', 2, 'rascunho'
from public.sources s where s.title = 'Compliance without pressure: The foot-in-the-door technique' and s.author is not distinct from 'Jonathan Freedman e Scott Fraser'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'com-porta-na-cara', s.id, 'ideia', 'Pedir algo enorme, ouvir um “não” e depois pedir algo menor triplicou as respostas positivas num estudo', 'Estudantes foram convidados a acompanhar jovens infratores num passeio ao zoológico por duas horas. Pedido direto: 17% aceitaram. Quando antes ouviam um pedido muito maior — ser conselheiros voluntários duas horas por semana durante dois anos — e recusavam, 50% aceitavam o passeio.', 'Numa negociação, perceba quando alguém recua de uma proposta exagerada para uma “razoável”. Pergunte a si mesmo se aceitaria a proposta menor caso ela tivesse vindo primeiro.', 'Robert Cialdini e colegas, da Universidade Estadual do Arizona, chamaram a técnica de porta na cara. Ninguém aceitou o pedido de dois anos de voluntariado. Mas, ao ouvir em seguida o pedido menor, muitos concordaram.

A explicação proposta é a reciprocidade de concessões. Quando o outro recua do pedido grande, isso soa como uma concessão feita a nós, e sentimos a pressão de fazer uma concessão também. O pedido menor também parece mais razoável por contraste. Para funcionar, o mesmo solicitante precisava fazer os dois pedidos, e o primeiro não podia parecer absurdo a ponto de soar como má-fé.

É o oposto do pé na porta, que começa pequeno. As duas técnicas mostram como a ordem dos pedidos influencia a resposta, mesmo quando o conteúdo do pedido final é idêntico. Conhecê-las ajuda a pedir melhor e, principalmente, a decidir com mais liberdade.', 'Uma loja que mostra primeiro o colchão de R$ 8.000 e depois “um modelo intermediário” de R$ 3.000 faz o segundo parecer barato — mesmo que você tivesse planejado gastar R$ 1.500.', null, null, 'Journal of Personality and Social Psychology, 31(2), 1975', 'pedir-e-convencer', 3, 'rascunho'
from public.sources s where s.title = 'Reciprocal concessions procedure for inducing compliance: The door-in-the-face technique' and s.author is not distinct from 'Robert Cialdini et al.'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'fe-bom-samaritano-pressa', s.id, 'curiosidade', 'Seminaristas a caminho de falar sobre o Bom Samaritano passaram direto por um homem caído — quando estavam com pressa', 'Em 1973, estudantes de um seminário em Princeton foram enviados a outro prédio para dar uma palestra, alguns sobre a parábola do Bom Samaritano. No caminho, havia um homem caído, gemendo. Dos que não estavam com pressa, 63% pararam para ajudar. Dos que estavam muito atrasados, só 10%.', 'Deixe uma folga na sua agenda. Muitas vezes, não falta bondade, falta tempo — e a pressa nos torna cegos para quem precisa ao lado.', 'John Darley e Daniel Batson se inspiraram na parábola contada em Lucas 10: um homem é assaltado na estrada de Jerusalém a Jericó; um sacerdote e um levita passam direto, e um samaritano, de um povo desprezado, para e cuida dele. Os pesquisadores quiseram testar o que faz alguém parar.

Os seminaristas preenchiam questionários sobre religiosidade e depois recebiam a tarefa. Metade ia falar sobre empregos para seminaristas; metade, sobre o Bom Samaritano. Uns ouviam que estavam adiantados, outros que tinham alguns minutos, e outros que já estavam atrasados. O homem caído era um ator.

O tema da palestra teve pouco efeito. O que mais pesou foi a pressa. Alguns participantes, a caminho de falar sobre ajudar o próximo, literalmente passaram por cima do homem. Os autores não concluíram que os seminaristas eram insensíveis; vários pareciam aflitos. Eles estavam presos ao compromisso com alguém que os esperava.', 'Na correria para pegar o ônibus, quase ninguém para quando alguém deixa cair as compras na calçada. Num domingo tranquilo, muitas pessoas param.', null, null, 'Journal of Personality and Social Psychology, 27(1), 1973', 'bondade-na-pratica', 1, 'rascunho'
from public.sources s where s.title = '“From Jerusalem to Jericho”: A study of situational and dispositional variables in helping behavior' and s.author is not distinct from 'John Darley e Daniel Batson'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'fe-regra-de-ouro', s.id, 'ideia', 'Jesus, Confúcio e o rabino Hillel ensinaram, com palavras diferentes, a mesma regra de ouro', '“Tudo o que quereis que os outros vos façam, fazei-o vós também a eles”, diz o Evangelho de Mateus. Cerca de cinco séculos antes, Confúcio ensinava: “O que não queres para ti, não faças aos outros”. Hillel resumiu a Torá inteira numa frase parecida. A ideia aparece em quase todas as grandes tradições.', 'Antes de responder uma mensagem irritada ou tomar uma decisão que afeta alguém, faça a pergunta da regra de ouro: como eu gostaria que isso fosse feito comigo?', 'Nos Analectos, um discípulo pergunta a Confúcio se existe uma palavra que possa guiar a vida inteira. Ele responde com shu, reciprocidade, e explica: não impor aos outros o que você não deseja para si. A formulação é negativa — evitar o mal —, mas para Confúcio ela andava junto com a benevolência ativa.

No Talmude, conta-se que um homem pediu ao rabino Hillel, por volta do século I a.C., que lhe ensinasse toda a Torá enquanto ele se equilibrava num pé só. Hillel respondeu: o que é odioso para você, não faça ao seu próximo; isso é toda a Torá, o resto é comentário — vá e estude. No Sermão da Montanha, Jesus dá a versão positiva e diz que ela resume a Lei e os Profetas.

Versões parecidas aparecem no hinduísmo, no budismo e no islã. Filósofos apontam limites, já que nem todos querem as mesmas coisas. Ainda assim, poucas ideias morais tiveram tamanha convergência entre culturas.', 'Antes de publicar uma crítica a alguém nas redes, imagine a mesma crítica escrita sobre você, com seu nome, para todos verem. Muitas postagens não sobrevivem a esse teste.', null, 'Tzu-kung perguntou: Há uma palavra que possa servir de regra para toda a vida? O Mestre disse: Não será reciprocidade? O que não desejas para ti, não faças aos outros.', 'Analectos, XV, 23', 'bondade-na-pratica', 2, 'rascunho'
from public.sources s where s.title = 'Analectos' and s.author is not distinct from 'Confúcio'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'fe-gastar-com-outros', s.id, 'curiosidade', 'Pessoas que receberam dinheiro para gastar com os outros terminaram o dia mais felizes do que as que gastaram consigo', 'Num experimento de 2008, participantes receberam 5 ou 20 dólares de manhã. Metade deveria gastar consigo mesma até o fim do dia; metade, com outra pessoa ou doação. À noite, quem gastou com os outros relatou mais felicidade. A quantia não fez diferença.', 'Nesta semana, reserve um valor pequeno — o preço de um café — para alguém: pague o lanche de um colega, faça uma doação ou compre um presente sem motivo. Depois repare como se sentiu.', 'Elizabeth Dunn, Lara Aknin e Michael Norton combinaram três estudos. Numa pesquisa com mais de 600 americanos, o gasto com presentes e doações se relacionou com mais felicidade, independentemente da renda; o gasto consigo mesmo, não. Num segundo estudo, funcionários que receberam um bônus ficaram mais felizes quanto maior a parte gasta com outros.

No experimento, os participantes, abordados num campus, receberam envelopes com dinheiro e instruções sorteadas. Os que gastaram com outros, comprando um presente para um parente ou dando dinheiro a alguém na rua, por exemplo, terminaram o dia mais felizes. Curiosamente, quando outras pessoas foram perguntadas sobre o que traria mais felicidade, a maioria apostou em gastar consigo.

Pesquisas posteriores, em vários países, encontraram efeitos parecidos, que tendem a ser maiores quando a pessoa vê o impacto do que deu e quando dá por escolha. Tradições religiosas falam disso há milênios: há mais alegria em dar do que em receber.', 'Pagar o almoço de um amigo que está passando por um aperto costuma ficar na memória por muito mais tempo do que uma compra para si do mesmo valor.', null, null, 'Science, 319(5870), 2008', 'bondade-na-pratica', 3, 'rascunho'
from public.sources s where s.title = 'Spending Money on Others Promotes Happiness' and s.author is not distinct from 'Elizabeth Dunn, Lara Aknin e Michael Norton'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'din-pedras-yap', s.id, 'curiosidade', 'Na ilha de Yap, o dinheiro eram pedras enormes que nunca saíam do lugar — e uma delas estava no fundo do mar', 'Os habitantes de Yap, na Micronésia, usavam como moeda discos de pedra calcária, os rai, alguns maiores que uma pessoa. As pedras eram trazidas de canoa de Palau, a centenas de quilômetros. Quando trocavam de dono, ficavam onde estavam: todos simplesmente sabiam a quem pertenciam.', 'Abra o aplicativo do seu banco e repare: seu dinheiro também é, em grande parte, um registro de quem é dono do quê. Como em Yap, ele vale porque todos aceitam esse registro.', 'O antropólogo americano William Henry Furness III visitou Yap no começo do século XX e descreveu o sistema em seu livro A ilha do dinheiro de pedra, de 1910. As pedras, com um furo no meio para passar uma vara de transporte, eram valiosas pelo tamanho, pela qualidade e pela dificuldade e pelos riscos da viagem para obtê-las.

Furness relatou um caso famoso. Uma família era considerada rica por possuir uma pedra enorme que, gerações antes, tinha afundado durante o transporte, perto da costa. Ninguém a via havia muito tempo, mas como todos concordavam que ela existia e pertencia àquela família, seu valor continuava valendo nas trocas.

Em 1991, o economista Milton Friedman usou Yap para provocar os leitores: as reservas de ouro guardadas em cofres de bancos centrais, que mudavam de dono sem sair do lugar, eram tão diferentes assim das pedras? O dinheiro, concluiu, depende de crença coletiva e de um bom registro.', 'Quando você faz um Pix, nenhuma nota viaja de uma carteira a outra. Dois bancos apenas atualizam seus registros — como os moradores de Yap, que lembravam quem era dono de cada pedra.', null, null, 'The Island of Stone Money: Uap of the Carolines (1910)', 'historia-do-dinheiro', 1, 'rascunho'
from public.sources s where s.title = 'The Island of Stone Money: Uap of the Carolines' and s.author is not distinct from 'William Henry Furness III'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'din-papel-moeda-china', s.id, 'curiosidade', 'Marco Polo ficou espantado ao ver que, na China, as pessoas pagavam com papel feito de casca de árvore', 'A China usava papel-moeda séculos antes da Europa. No século XI, comerciantes de Sichuan criaram recibos de depósito que circulavam como dinheiro, e o governo Song passou a emiti-los. No século XIII, Marco Polo descreveu o papel feito com a casca da amoreira que o imperador Kublai Khan impunha como moeda.', 'Pegue uma cédula de real e procure os elementos de segurança: marca d''água, número que muda de cor, alto-relevo. Eles existem pelo mesmo motivo que os selos imperiais na China: papel só vale se for difícil falsificar.', 'Moedas de ferro eram pesadas demais para grandes negócios. Em Sichuan, por volta do ano 1000, comerciantes passaram a deixar as moedas em casas de depósito e a receber em troca certificados de papel, os jiaozi, que podiam ser repassados. Em 1023, o governo da dinastia Song assumiu a emissão.

No capítulo sobre a moeda do Grande Khan, Marco Polo conta que o papel era feito da casca interna da amoreira, cortado em pedaços de vários tamanhos e carimbado com o selo imperial. Quem recusasse aceitá-lo podia ser punido com a morte. Comerciantes estrangeiros eram obrigados a trocar ouro e pedras preciosas por essas notas.

O sistema tinha um risco que conhecemos bem: quando o governo emitia papel demais, os preços disparavam. Dinastias chinesas sofreram crises de inflação causadas pela emissão excessiva. Na Europa, as primeiras cédulas de banco só surgiram no século XVII, na Suécia.', 'Os leitores europeus da época acharam a história do dinheiro de papel tão inacreditável quanto as descrições de pedras pretas que queimavam como lenha — o carvão mineral, que Polo também descreveu.', null, 'Em todas estas peças de papel são postos com grande cerimônia nomes e selos, como se fossem de ouro puro ou prata.', 'As viagens de Marco Polo, livro II, cap. 24 (ed. Yule)', 'historia-do-dinheiro', 2, 'rascunho'
from public.sources s where s.title = 'The Travels of Marco Polo — Volume 1' and s.author is not distinct from 'Marco Polo (trad. Henry Yule)'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'din-pix-revolucao', s.id, 'curiosidade', 'Em poucos anos, o Pix virou a forma de pagamento mais usada do Brasil — e chamou a atenção do mundo', 'Lançado pelo Banco Central em novembro de 2020, o Pix permite transferir dinheiro em segundos, a qualquer hora, de graça para pessoas físicas. Em pouco tempo, passou a ter mais transações do que cartões, boletos e TED. Muita gente que nunca tinha usado banco digital passou a usá-lo.', 'Proteja-se dos golpes com Pix: ative limites menores para a noite, desconfie de pedidos urgentes por mensagem e confira o nome do recebedor antes de confirmar. Pix enviado é difícil de desfazer.', 'Antes do Pix, transferir entre bancos diferentes exigia DOC ou TED, que tinham horário, prazo e tarifa. Pequenos comerciantes dependiam de maquininhas de cartão com taxas sobre cada venda. O Banco Central desenhou um sistema próprio, aberto a todos os bancos e instituições de pagamento, usando chaves simples: CPF, telefone, e-mail ou uma chave aleatória.

A adoção foi rapidíssima. Vendedores ambulantes, feirantes e motoristas passaram a exibir QR codes. O Pix ajudou a incluir no sistema financeiro pessoas que viviam só de dinheiro vivo, e reduziu custos para lojistas. Bancos centrais e organismos internacionais passaram a estudar o caso.

O sistema também trouxe problemas novos, como sequestros-relâmpago e golpes de engenharia social. O Banco Central respondeu com limites noturnos, o Mecanismo Especial de Devolução para casos de fraude e regras de segurança. Novas funções, como o Pix Automático para contas recorrentes, continuam sendo adicionadas.', 'Dividir a conta do restaurante, que antes exigia dinheiro trocado ou várias maquininhas, virou uma questão de segundos com o Pix de cada amigo.', null, null, 'Pix — Banco Central do Brasil', 'historia-do-dinheiro', 3, 'rascunho'
from public.sources s where s.title = 'Pix' and s.author is not distinct from 'Banco Central do Brasil'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'sono-rem-descoberta', s.id, 'curiosidade', 'O sono dos sonhos foi descoberto em 1953 por um estudante que observava os olhos do filho de 8 anos dormindo', 'Eugene Aserinsky, aluno de pós-graduação em Chicago, notou que, em certos períodos da noite, os olhos de quem dorme se movem rápido sob as pálpebras. Ao acordar as pessoas nesses momentos, elas quase sempre contavam sonhos vívidos. Ele e Nathaniel Kleitman chamaram a fase de sono REM.', 'Se você acorda lembrando de sonhos, provavelmente despertou durante ou logo após uma fase REM. Os ciclos de sono têm cerca de 90 minutos; acordar no fim de um ciclo costuma ser menos penoso.', 'Até os anos 1950, se pensava que o sono era um estado passivo e uniforme, em que o cérebro simplesmente desligava. Aserinsky, que trabalhava no laboratório do pesquisador do sono Nathaniel Kleitman, ligou eletrodos ao redor dos olhos de voluntários — entre eles, seu filho Armond — e registrou a noite inteira.

Ele percebeu que, várias vezes por noite, surgiam surtos de movimentos rápidos dos olhos, acompanhados de respiração e batimentos mais irregulares. Quando os pesquisadores acordavam os participantes nesses períodos, a maioria relatava sonhos detalhados. Fora deles, relatos de sonho eram muito mais raros.

A descoberta, publicada na Science, mostrou que o sono tem uma arquitetura: ciclos de sono leve, profundo e REM que se repetem ao longo da noite. Durante o REM, o cérebro fica quase tão ativo quanto acordado, enquanto os músculos do corpo ficam praticamente paralisados — o que impede que a gente encene os sonhos.', 'Na paralisia do sono, a pessoa acorda ainda com a paralisia muscular do REM: está consciente, mas não consegue se mexer por alguns segundos, às vezes com imagens de sonho misturadas à realidade.', null, null, 'Science, 118(3062), 1953', 'sono-por-dentro', 1, 'rascunho'
from public.sources s where s.title = 'Regularly occurring periods of eye motility, and concomitant phenomena, during sleep' and s.author is not distinct from 'Eugene Aserinsky e Nathaniel Kleitman'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'sono-limpeza-cerebro', s.id, 'curiosidade', 'Durante o sono, o cérebro de camundongos abriu espaço para “lavar” resíduos — duas vezes mais rápido do que acordado', 'Em 2013, pesquisadores mostraram que, em camundongos dormindo, o espaço entre as células cerebrais aumentou cerca de 60%. Com isso, o líquido que banha o cérebro circulou melhor e removeu resíduos, incluindo a proteína beta-amiloide, associada ao Alzheimer, com velocidade bem maior.', 'Trate o sono como manutenção, não como tempo perdido. Proteja um horário fixo para dormir e evite trocar noites de sono por trabalho com frequência.', 'O cérebro consome muita energia e produz resíduos. No resto do corpo, eles são removidos pelo sistema linfático, mas o cérebro não tem vasos linfáticos comuns. Em 2012, a equipe de Maiken Nedergaard, da Universidade de Rochester, descreveu um sistema de limpeza que chamou de glinfático, em que o líquido cefalorraquidiano circula ao redor dos vasos e entre as células.

No estudo de 2013, Lulu Xie, Nedergaard e colegas injetaram corantes no líquido de camundongos e observaram a circulação. Durante o sono e sob anestesia, o fluxo foi muito maior do que acordados. O espaço entre as células se ampliou, e a remoção da beta-amiloide foi cerca de duas vezes mais rápida.

Os resultados ainda estão sendo testados em humanos, e alguns pesquisadores questionam detalhes do mecanismo. Mas estudos em pessoas mostram que uma única noite sem dormir aumenta a beta-amiloide em algumas regiões do cérebro, reforçando a ideia de que o sono tem papel na limpeza cerebral.', 'Depois de uma noite mal dormida, a sensação de “cabeça pesada” e lentidão de raciocínio pode refletir, em parte, um cérebro que não completou sua manutenção.', null, null, 'Science, 342(6156), 2013', 'sono-por-dentro', 2, 'rascunho'
from public.sources s where s.title = 'Sleep Drives Metabolite Clearance from the Adult Brain' and s.author is not distinct from 'Lulu Xie et al.'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'sono-acordado-alcool', s.id, 'ideia', 'Ficar acordado por 17 a 19 horas prejudicou o desempenho tanto quanto ter álcool no sangue', 'Num estudo de 2000, voluntários foram mantidos acordados por quase um dia e testados em tarefas de atenção e coordenação. Depois de 17 a 19 horas sem dormir, o desempenho ficou igual ou pior do que com 0,05% de álcool no sangue. Com mais tempo acordados, chegou ao equivalente de 0,1%.', 'Não dirija depois de um dia inteiro acordado, especialmente de madrugada. Se sentir sonolência ao volante, pare num lugar seguro e cochile 15 a 20 minutos — abrir a janela e aumentar o som não resolvem.', 'Ann Williamson e Anne-Marie Feyer, pesquisadoras australianas, compararam diretamente os efeitos da falta de sono e do álcool. Os participantes, incluindo motoristas profissionais, fizeram testes de tempo de reação, memória e coordenação ao longo de 28 horas acordados. Em outra ocasião, fizeram os mesmos testes depois de beber doses controladas de álcool.

O resultado foi claro: alguém que acordou às 7 horas da manhã e ainda está acordado entre meia-noite e duas da madrugada pode ter o desempenho de uma pessoa alcoolizada. Em alguns testes, a queda aparecia ainda mais cedo.

A sonolência é traiçoeira porque a pessoa nem sempre percebe quanto está prejudicada, e pode ter microssonos — cochilos de poucos segundos — sem se dar conta. A 100 km/h, quatro segundos de microssono significam mais de 100 metros percorridos sem controle. Por isso, a fadiga é uma causa importante de acidentes em rodovias.', 'Um motorista que trabalha o dia todo e pega a estrada à noite para viajar está, nas horas finais, em condição comparável à de quem bebeu — mesmo sem ter tomado nada.', null, null, 'Occupational and Environmental Medicine, 57(10), 2000', 'sono-por-dentro', 3, 'rascunho'
from public.sources s where s.title = 'Moderate sleep deprivation produces impairments in cognitive and motor performance equivalent to legally prescribed levels of alcohol intoxication' and s.author is not distinct from 'Ann Williamson e Anne-Marie Feyer'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'eng-tacoma-narrows', s.id, 'curiosidade', 'Uma ponte nos EUA se torceu como fita e caiu com vento moderado — e os livros explicaram errado por décadas', 'A ponte Tacoma Narrows, inaugurada em 1940, balançava tanto que ganhou o apelido de Gertie Galopante. Quatro meses depois, com ventos de cerca de 64 km/h, começou a se torcer violentamente e desabou. Muitos livros culpam a “ressonância”, mas a causa foi mais sutil: uma instabilidade aerodinâmica.', 'Desconfie de explicações simples e repetidas em todo lugar. Mesmo em livros didáticos, uma história boa pode sobreviver muito tempo sem estar certa.', 'A ponte pênsil era muito fina e flexível para seu comprimento, um projeto elegante e econômico. Desde a inauguração, oscilava para cima e para baixo com o vento, e motoristas atravessavam só pela emoção. Em 7 de novembro de 1940, o movimento mudou: a pista começou a se torcer em torno do próprio eixo, de um lado para o outro, até os cabos e a estrutura cederem. O único morto foi um cachorro, preso num carro abandonado.

A explicação comum diz que o vento soprava no ritmo exato da frequência natural da ponte, como alguém empurrando um balanço. Em 1991, K. Yusuf Billah e Robert Scanlan mostraram que isso não se sustenta: o vento era constante, não pulsava. O que aconteceu foi um fenômeno chamado flutter aeroelástico: a torção da ponte alterava o fluxo de ar, que por sua vez aumentava a torção, num ciclo que se alimentava sozinho.

A tragédia levou a testes de pontes em túneis de vento, hoje obrigatórios para grandes estruturas.', 'Uma folha de papel segurada pela ponta diante de um ventilador começa a tremular sozinha com o vento constante — uma versão em miniatura do que derrubou a ponte.', null, null, 'American Journal of Physics, 59(2), 1991', 'engenharia-que-ensina', 1, 'rascunho'
from public.sources s where s.title = 'Resonance, Tacoma Narrows bridge failure, and undergraduate physics textbooks' and s.author is not distinct from 'K. Yusuf Billah e Robert Scanlan'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'eng-torre-pisa', s.id, 'curiosidade', 'Para salvar a Torre de Pisa, engenheiros tiraram terra de baixo dela — e a torre se endireitou 44 centímetros', 'A torre começou a inclinar ainda em construção, no século XII, por causa do solo mole. Em 1990, a inclinação era tão grande que ela foi fechada ao público. Entre 1999 e 2001, engenheiros retiraram aos poucos pequenas quantidades de solo do lado oposto à inclinação. A torre afundou desse lado e recuou.', 'Às vezes a melhor solução não é empurrar o problema, e sim tirar algo do lugar certo. Antes de acrescentar esforço, pergunte o que poderia ser removido.', 'A construção começou em 1173. Quando os construtores chegaram ao terceiro andar, a torre já pendia, porque o solo de argila e areia sob o lado sul cedia mais. As obras pararam por décadas, e os andares seguintes foram construídos levemente curvados para compensar — por isso a torre tem a forma de uma banana sutil.

No fim do século XX, ela inclinava cerca de 5,5 graus e se movia um pouco a cada ano. Um comitê internacional, com o engenheiro britânico John Burland, testou várias ideias. A escolhida foi a subescavação: brocas inclinadas retiravam pequenas quantidades de solo debaixo do lado norte, que afundava devagar. Ao todo, foram removidos cerca de 38 metros cúbicos de terra.

A inclinação diminuiu cerca de meio grau, voltando ao nível de cerca de 1838. A torre reabriu em 2001 e, segundo o monitoramento, continuou se endireitando ligeiramente por alguns anos. A expectativa é que fique estável por séculos — ainda inclinada o bastante para as fotos dos turistas.', 'O mesmo método passou a ser estudado para outros prédios inclinados, como alternativa a reforços caros que poderiam desequilibrar ainda mais a estrutura.', null, null, 'Soils and Foundations, 43(5), 2003', 'engenharia-que-ensina', 2, 'rascunho'
from public.sources s where s.title = 'The Stabilisation of the Leaning Tower of Pisa' and s.author is not distinct from 'John Burland, Michele Jamiolkowski e Carlo Viggiani'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'eng-dilatacao-eiffel', s.id, 'curiosidade', 'A Torre Eiffel fica cerca de 15 centímetros mais alta no verão — e as pontes têm “dentes” para não rachar', 'Metais se expandem quando esquentam. Nos dias quentes, as 7 mil toneladas de ferro da torre crescem até cerca de 15 centímetros. O lado ao sol se expande mais, e o topo se inclina levemente para longe dele. Pontes e trilhos têm juntas de dilatação para acomodar esse movimento.', 'Quando um pote de vidro não abrir, passe água quente só na tampa de metal. O metal se expande mais do que o vidro, e a tampa se solta com mais facilidade.', 'Quando um material esquenta, seus átomos vibram mais e ficam, em média, um pouco mais afastados. O efeito é pequeno — um metro de ferro cresce cerca de 0,012 milímetro por grau —, mas em estruturas grandes ele se acumula. Numa torre de 300 metros, uma variação de algumas dezenas de graus entre inverno e verão produz centímetros de diferença.

Engenheiros precisam prever isso. Pontes têm juntas de dilatação, aquelas emendas metálicas em forma de dentes ou placas que você sente ao passar de carro. Trilhos antigos tinham pequenos espaços entre as barras, origem do característico “tec-tec” do trem; hoje, muitos trilhos são soldados e instalados já tensionados para suportar o calor.

Quando a dilatação é ignorada, o resultado aparece: trilhos que entortam em ondas de calor, pisos cerâmicos que estufam e vidros que trincam quando recebem água fria estando quentes.', 'Fios de energia ficam visivelmente mais caídos entre os postes em dias quentes do que em dias frios, porque o cabo se alonga com o calor.', null, null, 'Capítulo 13.2 — Expansão térmica de sólidos e líquidos', 'engenharia-que-ensina', 3, 'rascunho'
from public.sources s where s.title = 'College Physics 2e' and s.author is not distinct from 'OpenStax'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'mat-favo-hexagonal', s.id, 'curiosidade', 'As abelhas “sabiam” há milhões de anos o que só foi provado em 1999: o hexágono é a forma mais econômica', 'Desde a Antiguidade se suspeitava que hexágonos dividem uma superfície em partes iguais usando o mínimo de borda. O romano Varrão já falava disso. A prova matemática só veio com Thomas Hales, em 1999. Para as abelhas, menos borda significa menos cera — e cera custa muito mel para produzir.', 'Na próxima vez que vir um favo, pense no problema que ele resolve: guardar o máximo com o mínimo de material. Pergunte onde a sua casa ou trabalho desperdiça “cera”.', 'Para cobrir um plano com formas iguais sem deixar buracos, só três polígonos regulares funcionam: triângulos, quadrados e hexágonos. Entre eles, o hexágono tem o menor perímetro para a mesma área. Mas isso não provava que nenhuma outra forma, inclusive com lados curvos, faria melhor. Essa era a conjectura do favo de mel.

Thomas Hales, da Universidade de Michigan, apresentou a prova em 1999, publicada em 2001. Ele mostrou que, para dividir o plano em regiões de mesma área, a malha de hexágonos regulares é a que usa menos perímetro total, mesmo considerando formas curvas.

Como as abelhas chegam aos hexágonos ainda é debatido. Elas não fazem cálculos: uma hipótese é que constroem células arredondadas e o calor e a tensão da cera, comprimida entre vizinhas, as transformam em hexágonos. Outros pesquisadores defendem que as abelhas moldam ativamente as paredes. De qualquer modo, a seleção natural favoreceu a economia.', 'Engenheiros usam estruturas em colmeia em portas, aviões e pranchas de surfe: elas dão rigidez com pouco material, pelo mesmo motivo do favo.', null, null, 'Discrete & Computational Geometry, 25, 2001', 'matematica-da-natureza', 1, 'rascunho'
from public.sources s where s.title = 'The Honeycomb Conjecture' and s.author is not distinct from 'Thomas Hales'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'mat-fibonacci-girassol', s.id, 'curiosidade', 'As sementes do girassol formam espirais com números de Fibonacci — e Alan Turing estudava isso quando morreu', 'Conte as espirais de um miolo de girassol nos dois sentidos e você costuma achar pares como 34 e 55 ou 55 e 89. São números de Fibonacci, em que cada um é a soma dos dois anteriores. Um projeto de ciência cidadã de 2016 contou mais de 650 girassóis: cerca de um em cada cinco fugia do padrão.', 'Pegue um abacaxi, uma pinha ou uma couve-flor romanesca e conte as espirais em cada direção. Há boa chance de encontrar números como 5, 8 e 13.', 'A sequência de Fibonacci — 1, 1, 2, 3, 5, 8, 13, 21, 34, 55, 89 — foi apresentada na Europa em 1202 por Leonardo de Pisa. Nas plantas, ela aparece porque cada nova semente ou folha surge girada cerca de 137,5 graus em relação à anterior, o chamado ângulo de ouro. Esse ângulo distribui as sementes de forma compacta, sem deixar faixas vazias, e as espirais visíveis acabam seguindo números de Fibonacci.

Alan Turing, pioneiro da computação, estudava nos anos 1950 como padrões assim surgem do crescimento das plantas. Ele morreu em 1954 sem concluir o trabalho. Em 2012, o Museu de Ciência e Tecnologia de Manchester convidou o público a plantar girassóis e contar as espirais, em homenagem a ele.

O resultado, publicado em 2016, confirmou que a maioria segue Fibonacci, mas mostrou exceções: girassóis com números vizinhos à sequência e alguns padrões mais complexos. A natureza segue tendências, não regras perfeitas.', 'Uma pinha costuma ter 8 espirais em um sentido e 13 no outro — dois números de Fibonacci seguidos.', null, null, 'Royal Society Open Science, 3(5), 2016', 'matematica-da-natureza', 2, 'rascunho'
from public.sources s where s.title = 'Novel Fibonacci and non-Fibonacci structure in the sunflower: results of a citizen science experiment' and s.author is not distinct from 'Jonathan Swinton et al.'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'mat-litoral-infinito', s.id, 'ideia', 'Quanto mede o litoral? Depende da régua: quanto menor ela for, maior a costa fica', 'Medido com uma régua de 100 km, um litoral cheio de reentrâncias tem um comprimento. Com uma régua de 1 km, ela entra em baías e pontas e a medida cresce. Com 1 metro, cresce mais. Portugal e Espanha já registraram tamanhos diferentes para a mesma fronteira. Benoit Mandelbrot usou isso para explicar os fractais.', 'Quando duas fontes derem números muito diferentes para a mesma coisa — tamanho de um mercado, número de pessoas afetadas —, pergunte qual “régua” cada uma usou antes de decidir quem está errado.', 'O matemático britânico Lewis Fry Richardson notou, nos anos 1950, que enciclopédias de países vizinhos davam comprimentos diferentes para a mesma fronteira. Para a divisa entre Espanha e Portugal, um lado registrava cerca de 987 km e o outro, cerca de 1.214 km. Ele percebeu que o comprimento medido aumentava conforme a escala ficava mais fina.

Em 1967, Benoit Mandelbrot publicou na Science o artigo Quanto mede a costa da Grã-Bretanha? Ele mostrou que litorais são autossemelhantes: ao ampliar um trecho, aparecem novas reentrâncias parecidas com as maiores. Para essas formas, o comprimento não converge para um valor fixo, e faz mais sentido medir sua dimensão fractal, um número entre 1 e 2 que indica o quanto a linha é recortada.

Mandelbrot depois criou o termo fractal e mostrou que formas assim aparecem em nuvens, montanhas, árvores, vasos sanguíneos e até em oscilações de preços na bolsa.', 'O litoral do Brasil costuma ser informado como cerca de 7.400 km. Se forem contados os contornos de baías e ilhas com mais detalhe, a medida passa de 9 mil km.', null, null, 'Science, 156(3775), 1967', 'matematica-da-natureza', 3, 'rascunho'
from public.sources s where s.title = 'How Long Is the Coast of Britain? Statistical Self-Similarity and Fractional Dimension' and s.author is not distinct from 'Benoit Mandelbrot'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'emo-sorriso-duchenne', s.id, 'curiosidade', 'O sorriso verdadeiro aparece nos olhos: um neurologista francês descobriu isso dando choques no rosto das pessoas', 'Por volta de 1860, Guillaume Duchenne estimulou com eletricidade os músculos do rosto de voluntários e fotografou as expressões. Ele notou que o sorriso de alegria genuína envolve não só a boca, mas também o músculo ao redor dos olhos, que forma os “pés de galinha”. Esse é o sorriso de Duchenne.', 'Ao fotografar alguém, em vez de pedir “sorria”, diga algo engraçado ou pergunte de uma lembrança boa. O sorriso que chega aos olhos aparece com uma emoção real, não com uma ordem.', 'Duchenne de Boulogne foi um pioneiro da neurologia e da fotografia médica. No livro Mecanismo da fisionomia humana, de 1862, ele mostrou que o músculo zigomático maior puxa os cantos da boca para cima, mas o sorriso só parece verdadeiro quando o orbicular dos olhos também se contrai, levantando as bochechas e enrugando os cantos dos olhos.

Um século depois, Paul Ekman, Richard Davidson e Wallace Friesen retomaram a ideia. Num estudo de 1990, voluntários assistiram a filmes agradáveis enquanto tinham a atividade cerebral registrada. Os sorrisos com a contração dos olhos se associaram a padrões de atividade ligados a emoções positivas, o que não aconteceu com outros sorrisos.

Pesquisas mais recentes trouxeram nuances: algumas pessoas conseguem produzir o sorriso de Duchenne de propósito, e ele também aparece em situações de dor. Ainda assim, ele continua sendo um bom indício de alegria genuína.', 'Compare fotos de documentos, em que as pessoas sorriem por obrigação, com fotos espontâneas de festas. A diferença costuma estar nos olhos.', null, null, 'Journal of Personality and Social Psychology, 58(2), 1990', 'corpo-e-emocao', 1, 'rascunho'
from public.sources s where s.title = 'The Duchenne smile: Emotional expression and brain physiology II' and s.author is not distinct from 'Paul Ekman, Richard Davidson e Wallace Friesen'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'emo-caneta-dentes', s.id, 'curiosidade', 'Segurar uma caneta nos dentes deixaria as tirinhas mais engraçadas — 17 laboratórios testaram e não encontraram o efeito', 'Um estudo famoso de 1988 dizia que segurar uma caneta entre os dentes, forçando um sorriso, fazia as pessoas acharem desenhos mais engraçados. Em 2016, 17 laboratórios repetiram o experimento com quase 2 mil pessoas e não acharam diferença. Em 2022, um grande teste encontrou um efeito pequeno — mas só com sorrisos feitos de propósito.', 'Sorrir de propósito pode dar um leve empurrão no humor, mas não espere milagre. Combine com coisas que funcionam com mais certeza: dormir, mexer o corpo e conversar com alguém querido.', 'A hipótese do feedback facial é antiga: William James e Charles Darwin já sugeriam que a expressão do rosto ajuda a produzir a emoção. Em 1988, Fritz Strack, Leonard Martin e Sabine Stepper deram aos participantes uma explicação falsa e pediram que segurassem uma caneta com os dentes, ativando os músculos do sorriso, ou com os lábios, impedindo-o. Quem estava “sorrindo” achou as tirinhas mais engraçadas.

O estudo virou exemplo de livros didáticos. Em 2016, Eric-Jan Wagenmakers e colegas organizaram uma replicação registrada: 17 laboratórios seguiram o mesmo protocolo, definido antes da coleta. O efeito não apareceu.

A história não terminou aí. Em 2022, a colaboração Many Smiles, com laboratórios de 19 países, testou três métodos. Imitar fotos de sorrisos e mover voluntariamente a boca em forma de sorriso aumentaram um pouco a felicidade relatada. A caneta, de novo, não. O caso mostra a ciência se corrigindo: o efeito existe, mas é bem menor do que se pensava.', 'Ler que “sorrir por 1 minuto muda seu dia” é um exagero da pesquisa. A versão honesta é: sorrir pode ajudar um pouco, às vezes.', null, null, 'Perspectives on Psychological Science, 11(6), 2016; Nature Human Behaviour, 6, 2022', 'corpo-e-emocao', 2, 'rascunho'
from public.sources s where s.title = 'Registered Replication Report: Strack, Martin, & Stepper (1988)' and s.author is not distinct from 'Eric-Jan Wagenmakers et al.'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'emo-pose-poder', s.id, 'ideia', 'A “pose do poder” prometia mudar seus hormônios em dois minutos — um estudo cinco vezes maior não encontrou nada', 'Em 2010, um estudo disse que ficar dois minutos numa postura expansiva, como a da Mulher-Maravilha, aumentava a testosterona, baixava o cortisol e deixava as pessoas mais ousadas. Virou uma das palestras TED mais vistas. Em 2015, um estudo com cerca de 200 pessoas não encontrou mudanças hormonais nem de comportamento.', 'Antes de uma entrevista ou apresentação, invista no que tem mais evidência: ensaiar em voz alta, dormir bem e respirar devagar. A postura pode te fazer sentir mais confiante, mas não muda sua química.', 'Dana Carney, Amy Cuddy e Andy Yap publicaram o estudo original com 42 participantes. A promessa era sedutora: uma mudança simples no corpo transformaria a mente e os hormônios. A palestra de Cuddy, em 2012, foi vista por dezenas de milhões de pessoas.

Eva Ranehill e colegas, em Zurique, repetiram o experimento com uma amostra muito maior e cuidado para evitar vieses. As posturas expansivas não alteraram testosterona nem cortisol e não aumentaram a disposição de correr riscos. O único efeito que apareceu foi que as pessoas diziam se sentir um pouco mais poderosas.

Em 2016, Dana Carney, a primeira autora do estudo original, publicou uma declaração dizendo que não acreditava mais que os efeitos fossem reais e explicando problemas de método da pesquisa. Cuddy continua defendendo que a postura influencia como as pessoas se sentem. O caso virou símbolo da chamada crise de replicação na psicologia.', 'Postar-se de forma aberta e ereta antes de falar em público pode ajudar você a se sentir mais seguro — só não espere que isso substitua a preparação.', null, null, 'Psychological Science, 26(5), 2015', 'corpo-e-emocao', 3, 'rascunho'
from public.sources s where s.title = 'Assessing the Robustness of Power Posing: No Effect on Hormones and Risk Tolerance in a Large Sample of Men and Women' and s.author is not distinct from 'Eva Ranehill et al.'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'terra-krakatoa-som', s.id, 'curiosidade', 'A explosão do Krakatoa, em 1883, foi ouvida a quase 5 mil quilômetros de distância — o som mais alto já registrado', 'Em agosto de 1883, o vulcão Krakatoa, entre Java e Sumatra, explodiu. Na ilha Rodrigues, no Oceano Índico, a cerca de 4.800 km, um policial anotou ter ouvido algo como tiros de canhão distantes. Barômetros do mundo inteiro registraram a onda de pressão passando várias vezes ao redor do planeta.', 'Quando ouvir um trovão, conte os segundos até o som depois do relâmpago e divida por 3: é a distância aproximada da descarga, em quilômetros. O som viaja cerca de 340 metros por segundo.', 'A erupção culminou em 27 de agosto de 1883, com uma série de explosões que destruíram a maior parte da ilha. Os tsunamis resultantes, com ondas de dezenas de metros, mataram mais de 36 mil pessoas nas costas vizinhas, segundo os registros da época.

A Royal Society, de Londres, reuniu relatos do mundo inteiro num grande relatório publicado em 1888. Estações meteorológicas de várias cidades registraram picos de pressão que correspondiam à onda de choque contornando a Terra repetidas vezes nos dias seguintes. Marinheiros a dezenas de quilômetros relataram dor nos ouvidos.

As cinzas lançadas na alta atmosfera se espalharam pelo planeta. Nos meses seguintes, o pôr do sol ficou vermelho intenso em vários continentes, e em alguns lugares bombeiros foram chamados porque o céu parecia em chamas. As temperaturas médias do hemisfério norte caíram um pouco no ano seguinte, por causa das partículas que refletiam a luz do sol.', 'Alguns historiadores da arte sugerem que o céu vermelho do quadro O Grito, de Edvard Munch, pode ter se inspirado nos poentes estranhos vistos na Noruega depois do Krakatoa — a hipótese é debatida.', null, null, 'The Eruption of Krakatoa and Subsequent Phenomena (1888)', 'terra-em-movimento', 1, 'rascunho'
from public.sources s where s.title = 'The Eruption of Krakatoa and Subsequent Phenomena' and s.author is not distinct from 'Royal Society (Krakatoa Committee)'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'terra-wegener-deriva', s.id, 'curiosidade', 'Um meteorologista disse em 1912 que os continentes se moviam — foi ridicularizado e morreu antes de ser levado a sério', 'Alfred Wegener notou que o litoral da América do Sul e o da África se encaixam como quebra-cabeça, e que fósseis e rochas iguais apareciam dos dois lados do Atlântico. Propôs que os continentes já foram unidos e se afastaram. Geólogos rejeitaram a ideia por décadas, porque ele não explicava qual força os movia.', 'Ao ouvir uma ideia nova que contraria o consenso, separe duas perguntas: as evidências são boas? E a explicação do mecanismo está completa? Uma ideia pode estar certa mesmo antes de saber explicar o “como”.', 'Wegener apresentou a deriva continental em 1912 e a desenvolveu no livro A origem dos continentes e oceanos, de 1915. Ele juntou pistas de áreas diferentes: o encaixe dos continentes, fósseis do réptil Mesosaurus presentes no Brasil e na África do Sul, marcas de antigas geleiras em regiões hoje tropicais. Chamou o supercontinente original de Pangeia.

A objeção principal era física: como blocos de rocha imensos poderiam atravessar o fundo do oceano? Wegener sugeriu forças ligadas à rotação da Terra, que se mostraram fracas demais. Muitos geólogos o trataram como amador que invadia outra área.

Ele morreu em 1930, numa expedição na Groenlândia. Só nos anos 1950 e 60, com mapas do fundo do mar e o estudo do magnetismo das rochas, surgiu a tectônica de placas: o fundo do oceano se forma em cordilheiras submarinas e se espalha, carregando os continentes. Wegener estava certo sobre o fato, embora não sobre o mecanismo.', 'A América do Sul e a África continuam se afastando alguns centímetros por ano — mais ou menos a velocidade com que as unhas crescem.', null, null, 'Die Entstehung der Kontinente und Ozeane (1915)', 'terra-em-movimento', 2, 'rascunho'
from public.sources s where s.title = 'Die Entstehung der Kontinente und Ozeane' and s.author is not distinct from 'Alfred Wegener'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'terra-lisboa-1755', s.id, 'curiosidade', 'O terremoto de Lisboa de 1755 abalou também a filosofia — e Voltaire zombou de quem dizia que tudo era “o melhor possível”', 'Em 1º de novembro de 1755, Dia de Todos os Santos, um terremoto seguido de tsunami e incêndios destruiu grande parte de Lisboa e matou dezenas de milhares de pessoas. Muitos estavam nas igrejas. A tragédia levou pensadores europeus a questionar como um mundo criado por um Deus bom podia ter tanta dor.', 'Diante de uma tragédia — sua ou de outros —, desconfie de explicações prontas do tipo “tudo acontece por um motivo”. Às vezes o mais honesto é acolher a dor e agir para ajudar, como fez Lisboa ao se reconstruir.', 'O terremoto, provavelmente de magnitude acima de 8, foi sentido em boa parte da Europa e do norte da África. Na capital portuguesa, prédios desabaram, um tsunami invadiu a parte baixa da cidade e incêndios queimaram por dias. As estimativas de mortos variam muito, de cerca de 30 mil a mais de 50 mil.

Na época, era popular o otimismo filosófico de Leibniz e Alexander Pope, para quem este seria o melhor dos mundos possíveis. Voltaire respondeu com o Poema sobre o desastre de Lisboa e, em 1759, com Cândido, em que o ingênuo herói presencia a catástrofe enquanto seu mestre Pangloss insiste que tudo está bem.

O terremoto também ajudou a nascer a sismologia. O Marquês de Pombal mandou enviar a todas as paróquias um questionário sobre os efeitos do tremor, e reconstruiu a Baixa de Lisboa com ruas largas e a gaiola pombalina, uma estrutura de madeira nas paredes para resistir a novos abalos.', 'Os inquéritos de Pombal, com perguntas como quanto tempo durou o tremor e se a água dos poços mudou, são considerados um dos primeiros estudos sistemáticos de um terremoto.', null, 'Depois do terremoto que destruíra três quartos de Lisboa, os sábios do país não encontraram meio mais eficaz de prevenir uma ruína total do que dar ao povo um belo auto de fé.', 'Cândido, cap. 6', 'terra-em-movimento', 3, 'rascunho'
from public.sources s where s.title = 'Cândido, ou o otimismo' and s.author is not distinct from 'Voltaire'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'mito-estalar-dedos', s.id, 'curiosidade', 'Um médico estalou os dedos de uma só mão por 60 anos para testar se isso causava artrite — e ganhou um Ig Nobel', 'Donald Unger ouviu da mãe e das tias que estalar os dedos causaria artrite. Durante cerca de 60 anos, estalou os dedos da mão esquerda pelo menos duas vezes por dia, e nunca os da direita. No fim, nenhuma das mãos tinha artrite, e não havia diferença entre elas.', 'Se você estala os dedos e isso não dói, pode ficar tranquilo quanto à artrite. Se doer, inchar ou perder movimento, procure um médico — aí o problema é outro.', 'O estalo vem do líquido sinovial, que lubrifica as articulações. Quando a articulação é esticada, a pressão interna cai e se forma uma cavidade de gás. Em 2015, pesquisadores filmaram o processo dentro de um aparelho de ressonância e mostraram que o som coincide com a formação dessa bolha. Depois de estalar, é preciso esperar alguns minutos para repetir.

Unger publicou seu experimento pessoal em 1998, como carta numa revista de reumatologia. Ele estimou ter estalado a mão esquerda mais de 36 mil vezes. Por isso, recebeu em 2009 o Ig Nobel, prêmio humorístico para pesquisas que primeiro fazem rir e depois fazem pensar.

Com um só participante, o estudo não prova nada sozinho. Mas pesquisas maiores, comparando pessoas que estalam e que não estalam os dedos, também não encontraram mais artrite entre quem tem o hábito. Algumas sugerem possíveis efeitos menores, como inchaço das mãos, sem consenso.', 'O experimento custou zero e durou uma vida: uma mão serviu de “grupo de teste” e a outra de “grupo de controle”, a mesma lógica dos grandes ensaios clínicos, numa escala de uma pessoa.', null, null, 'Arthritis & Rheumatism, 41(5), 1998', 'mitos-de-saude', 1, 'rascunho'
from public.sources s where s.title = 'Does knuckle cracking lead to arthritis of the fingers?' and s.author is not distinct from 'Donald Unger'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'mito-acucar-hiperatividade', s.id, 'ideia', 'Açúcar não deixa crianças agitadas — mas os pais que acham que deixa enxergam mais agitação', 'Uma revisão de 1995 juntou 16 experimentos duplo-cegos em que crianças recebiam açúcar ou adoçante sem saber qual. O comportamento não mudou. Em outro estudo, mães que achavam que o filho tinha tomado açúcar o avaliaram como mais hiperativo — embora ele tivesse tomado placebo.', 'Na próxima festa infantil agitada, olhe para o ambiente: muitas crianças, barulho, brincadeiras e horário de dormir atrasado. Esses fatores explicam a euforia melhor do que o bolo.', 'A crença de que açúcar causa hiperatividade se espalhou nos anos 1970. Para testá-la, pesquisadores fizeram estudos em que nem as crianças, nem os pais, nem os avaliadores sabiam quem tinha recebido açúcar e quem tinha recebido adoçante. Mark Wolraich, David Wilson e J. Wade White reuniram esses estudos numa meta-análise publicada no JAMA. Não encontraram efeito do açúcar sobre comportamento ou cognição, nem em crianças consideradas sensíveis.

Outro experimento, de Daniel Hoover e Richard Milich, mostrou o papel da expectativa. Todas as crianças receberam placebo, mas parte das mães ouviu que o filho tinha tomado uma grande dose de açúcar. Essas mães avaliaram os filhos como mais agitados e ficaram mais críticas e próximas deles durante a brincadeira.

Isso não torna o açúcar inofensivo: o excesso está ligado a cáries, ganho de peso e outros problemas. Mas, para a agitação, a explicação está mais no contexto e no olhar dos adultos.', 'No Natal ou em aniversários, as crianças comem doces e ficam agitadas — mas também estão com primos, sem rotina e acordadas até tarde.', null, null, 'JAMA, 274(20), 1995', 'mitos-de-saude', 2, 'rascunho'
from public.sources s where s.title = 'The Effect of Sugar on Behavior or Cognition in Children: A Meta-analysis' and s.author is not distinct from 'Mark Wolraich, David Wilson e J. Wade White'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'mito-10-por-cento', s.id, 'curiosidade', 'Não usamos só 10% do cérebro: exames mostram atividade em praticamente todas as áreas ao longo do dia', 'O mito aparece em filmes e propagandas de cursos milagrosos. Mas exames de imagem mostram que, ao longo de um dia, quase todas as regiões do cérebro trabalham. Lesões pequenas em quase qualquer área causam algum problema. E um órgão que consome cerca de 20% da energia do corpo não seria mantido 90% ocioso.', 'Quando um curso ou produto prometer “ativar o potencial oculto do seu cérebro”, desconfie. O que melhora o cérebro é bem conhecido e sem segredo: sono, exercício, aprender coisas novas e conviver.', 'Não se sabe exatamente de onde veio o mito. Uma das origens prováveis é a distorção de frases do psicólogo William James, que dizia que usamos só uma pequena parte de nossos recursos mentais — no sentido de potencial, não de tecido. Também contribuíram pesquisas antigas que não sabiam a função de muitas áreas, chamadas então de “silenciosas”.

Hoje, ressonância magnética funcional e outros exames mostram que diferentes tarefas acendem diferentes regiões, e que mesmo em repouso o cérebro mantém redes muito ativas. Nem todos os neurônios disparam ao mesmo tempo — e isso é bom: atividade simultânea em todo o cérebro é o que acontece numa convulsão.

O cérebro pesa cerca de 2% do corpo, mas consome em torno de 20% da energia em repouso. Do ponto de vista da evolução, seria um desperdício enorme manter um órgão tão caro sem uso. Neurocientistas, como Barry Gordon, da Johns Hopkins, costumam dizer que usamos praticamente 100% do cérebro.', 'Um pequeno derrame numa área do tamanho de uma ervilha pode tirar a capacidade de falar ou de mover uma mão — prova de que não existe 90% de “sobra”.', null, null, 'Do People Only Use 10 Percent of Their Brains?', 'mitos-de-saude', 3, 'rascunho'
from public.sources s where s.title = 'Do People Only Use 10 Percent of Their Brains?' and s.author is not distinct from 'Robynne Boyd (Scientific American)'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'fe-francisco-cantico', s.id, 'ideia', 'Doente e quase cego, Francisco de Assis escreveu um hino chamando o sol de irmão e a lua de irmã', 'Por volta de 1225, um ano antes de morrer, Francisco compôs o Cântico das Criaturas, um dos primeiros grandes poemas da língua italiana. Nele, louva a Deus pelo “irmão Sol”, a “irmã Lua”, o vento, a água e o fogo. No fim, acrescentou até a “irmã Morte corporal”.', 'Faça hoje uma caminhada curta prestando atenção em três elementos da natureza — o sol, o vento, a água, uma árvore. Agradeça por eles em pensamento, como no cântico.', 'Francisco nasceu por volta de 1181, filho de um rico comerciante de tecidos de Assis. Na juventude, sonhava com glória militar. Depois de uma prisão e de uma doença, mudou de vida: renunciou à herança, chegando a devolver ao pai as próprias roupas em praça pública, e passou a viver na pobreza, cuidando de leprosos e pregando.

O Cântico foi composto quando ele estava muito doente, com uma grave doença nos olhos que o fazia sofrer com a luz. Mesmo assim, o poema é uma celebração da luz e da criação. Escrito no dialeto da Úmbria, e não em latim, é considerado um marco da literatura italiana.

Francisco via toda a criação como uma família, com o ser humano como irmão dos outros seres. Por isso, em 1979, o papa João Paulo II o proclamou padroeiro da ecologia. A encíclica Laudato si'', de 2015, tira seu título do refrão do cântico: “Louvado sejas”.', 'Muitas pessoas que passaram por doenças graves relatam algo parecido com Francisco: aprender a perceber com gratidão coisas simples, como a luz da manhã ou um copo d''água.', null, 'Louvado sejas, meu Senhor, com todas as tuas criaturas, especialmente o senhor irmão Sol, que é o dia, e por ele nos iluminas.', 'Cântico das Criaturas (c. 1225)', 'misticos-e-serenidade', 1, 'rascunho'
from public.sources s where s.title = 'Life of St. Francis of Assisi (com o Cântico das Criaturas)' and s.author is not distinct from 'Paul Sabatier'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'fe-teresa-nada-te-turbe', s.id, 'ideia', '“Nada te perturbe”: o bilhete que Teresa d''Ávila guardava no livro de orações virou uma das orações mais repetidas do mundo', 'Depois da morte de Teresa d''Ávila, em 1582, encontraram em seu breviário um pequeno poema: nada te perturbe, nada te espante, tudo passa, só Deus não muda. Escrito por uma mulher que reformou uma ordem religiosa enfrentando enorme oposição, ele resume uma serenidade conquistada, não ingênua.', 'Escolha uma frase curta que traga calma — pode ser “tudo passa” — e repita devagar três vezes quando a ansiedade subir. Frases curtas funcionam melhor quando o coração está acelerado.', 'Teresa de Cepeda y Ahumada nasceu em Ávila, na Espanha, em 1515. Entrou para o convento carmelita e, depois de anos de crise interior e doenças, decidiu reformar a ordem, voltando a uma vida mais simples e dedicada à oração. Fundou 17 conventos, viajando em carroças por estradas ruins, enfrentando superiores, denúncias e até investigação da Inquisição.

Escreveu obras como O livro da vida e O castelo interior, que descreve a alma como um castelo com muitas moradas, por onde se avança na oração. Escrevia com franqueza e humor. Em 1970, foi declarada doutora da Igreja, a primeira mulher a receber o título, junto com Catarina de Siena.

O poema “Nada te turbe” é curto e foi musicado muitas vezes, inclusive pela comunidade ecumênica de Taizé. Sua força vem do contraste: tudo muda, mas há algo que permanece, e a paciência “tudo alcança”. Para Teresa, a calma era fruto de confiança, não de ausência de problemas.', 'Uma história tradicional, repetida há séculos, conta que Teresa caiu de uma carroça num rio gelado e reclamou a Deus. Teria ouvido que era assim que Ele tratava os amigos — e respondido: “Por isso tens tão poucos”.', null, 'Nada te perturbe, nada te espante; tudo passa, Deus não muda. A paciência tudo alcança; quem a Deus tem nada lhe falta: só Deus basta.', 'Nada te turbe (poema)', 'misticos-e-serenidade', 2, 'rascunho'
from public.sources s where s.title = 'Poesias — Nada te turbe' and s.author is not distinct from 'Teresa d''Ávila'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'fe-noite-escura', s.id, 'ideia', 'Preso numa cela minúscula, João da Cruz escreveu sobre a “noite escura” — a fase em que nada faz sentido, mas algo está mudando', 'Em 1577, o frade João da Cruz foi sequestrado por religiosos contrários à reforma que ele apoiava e preso por meses numa cela sem janela em Toledo. Ali compôs poemas que estão entre os mais belos da língua espanhola. Para ele, a “noite escura” é uma fase de vazio que prepara uma transformação.', 'Se você está num período sem ânimo ou sentido, escreva o que está perdendo e o que, talvez, esteja amadurecendo. Às vezes uma fase escura é transição, não fim — mas, se persistir, procure ajuda.', 'João de Yepes nasceu em 1542 numa família pobre de Castela. Tornou-se frade carmelita e se uniu a Teresa d''Ávila na reforma da ordem. Os frades que resistiam à reforma o capturaram e o mantiveram preso em Toledo por cerca de nove meses, com pouca comida e castigos frequentes. Em agosto de 1578, fugiu descendo da janela com tiras de pano.

O poema Noite escura descreve uma alma que sai de casa às escondidas, de noite, para encontrar o amado. Nos comentários em prosa, João explica que a noite representa fases em que a pessoa perde os gostos e certezas anteriores, inclusive na vida espiritual. Não é castigo: é uma purificação, em que se aprende a amar sem depender de recompensas imediatas.

A expressão “noite escura da alma” passou a ser usada para descrever crises profundas de sentido. É importante distinguir: uma crise espiritual não é o mesmo que depressão, que precisa de tratamento — mas as duas podem coexistir.', 'Muitos profissionais contam que os anos mais difíceis da carreira, em que tudo parecia perdido, foram os que mais os mudaram. João da Cruz daria a isso o nome de noite escura.', null, 'Numa noite escura, com ânsias, em amores inflamada, oh ditosa ventura!, saí sem ser notada, estando já minha casa sossegada.', 'Noite escura, estrofe 1', 'misticos-e-serenidade', 3, 'rascunho'
from public.sources s where s.title = 'Noite escura (poema e comentário)' and s.author is not distinct from 'João da Cruz'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'cons-paradoxo-escolha', s.id, 'ideia', 'Com 24 geleias na mesa, mais gente parou para provar — mas dez vezes menos gente comprou do que com 6', 'Num supermercado da Califórnia, em 2000, pesquisadoras montaram uma mesa de degustação com 24 sabores de geleia e, em outros dias, com 6. A mesa grande atraiu mais curiosos. Mas só 3% deles compraram, contra 30% na mesa pequena. Estudos posteriores mostraram que o efeito varia muito.', 'Quando travar diante de opções demais — planos, roupas, restaurantes —, defina antes dois ou três critérios e elimine tudo o que não os atende. Escolher entre três é muito mais leve do que entre trinta.', 'Sheena Iyengar e Mark Lepper chamaram o fenômeno de sobrecarga de escolha. Em outro experimento do mesmo artigo, estudantes que podiam escolher entre 30 temas para uma redação extra entregaram menos trabalhos, e de qualidade menor, do que os que tinham 6 opções. Mais alternativas tornam a comparação cansativa e aumentam o medo de escolher errado.

A ideia ficou famosa com o livro O paradoxo da escolha, de Barry Schwartz. Mas, em 2010, Benjamin Scheibehenne e colegas reuniram 50 experimentos sobre o tema e encontraram, em média, efeito praticamente nulo: em alguns estudos, mais opções atrapalhavam; em outros, ajudavam.

Pesquisas mais recentes indicam quando a sobrecarga aparece: quando as opções são difíceis de comparar, quando a pessoa não tem preferências claras, quando a decisão é complexa ou o tempo é curto. Com critérios definidos e opções organizadas, a variedade deixa de ser um problema.', 'Lojas online que oferecem filtros — preço, tamanho, avaliação — reduzem a sobrecarga: o catálogo é enorme, mas a pessoa compara só um punhado de itens.', null, null, 'Journal of Personality and Social Psychology, 79(6), 2000; Journal of Consumer Research, 37(3), 2010', 'psicologia-do-consumo', 1, 'rascunho'
from public.sources s where s.title = 'When choice is demotivating: Can one desire too much of a good thing?' and s.author is not distinct from 'Sheena Iyengar e Mark Lepper'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'cons-preco-nove', s.id, 'curiosidade', 'R$ 2,99 parece bem mais barato que R$ 3,00 porque lemos o preço da esquerda para a direita e paramos cedo', 'A diferença real é de um centavo, mas o primeiro dígito muda de 2 para 3. Pesquisadores mostraram que as pessoas julgam a diferença entre 2,99 e 4,00 maior do que entre 3,00 e 4,01, embora ambas sejam de 1,01. É o efeito do dígito da esquerda.', 'Ao comparar preços, arredonde mentalmente para cima: R$ 49,90 é R$ 50, R$ 1.999 é R$ 2 mil. Esse hábito simples neutraliza um dos truques mais antigos do varejo.', 'Manoj Thomas e Vicki Morwitz, em artigo de 2005, investigaram por que preços terminados em 9 funcionam. Quando lemos um número, começamos pelo dígito mais à esquerda, e ele ancora a impressão de tamanho. Os outros dígitos recebem menos atenção, principalmente quando estamos com pressa.

Nos experimentos, o efeito apareceu quando o dígito da esquerda mudava. Entre R$ 2,99 e R$ 3,00, a impressão de diferença era grande. Já entre R$ 3,60 e R$ 3,59, onde o primeiro dígito não muda, quase não havia efeito. Também foi mais forte quando os participantes avaliavam preços rapidamente, sem fazer contas.

O efeito aparece em outros lugares. Estudos com carros usados mostraram que os preços caem de forma brusca quando a quilometragem passa de 79.900 para 80.000, por exemplo, embora a diferença real seja mínima. Vendedores conhecem isso, e por isso quase nada custa um número redondo.', 'Um celular de R$ 1.999 é percebido como “na faixa de mil e pouco”, enquanto um de R$ 2.000 parece “dois mil” — embora a diferença seja de um real.', null, null, 'Journal of Consumer Research, 32(1), 2005', 'psicologia-do-consumo', 2, 'rascunho'
from public.sources s where s.title = 'Penny Wise and Pound Foolish: The Left-Digit Effect in Price Cognition' and s.author is not distinct from 'Manoj Thomas e Vicki Morwitz'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'cons-musica-mercado', s.id, 'curiosidade', 'Com música lenta, clientes andaram mais devagar no supermercado e as vendas subiram cerca de 38%', 'Num estudo de 1982, um supermercado americano alternou dias sem música, com música lenta e com música rápida ao fundo. Com a música lenta, os clientes andaram mais devagar pelos corredores e o faturamento diário foi bem maior do que com a rápida. A maioria nem lembrava se havia música tocando.', 'Ao entrar numa loja, repare no ritmo da música, na iluminação e no cheiro. Faça uma lista de compras antes e siga-a: é a melhor defesa contra um ambiente desenhado para fazer você ficar mais tempo.', 'Ronald Milliman acompanhou um supermercado por nove semanas. Mediu o tempo que os clientes levavam para percorrer um trecho da loja e o volume de vendas por dia. Com a música lenta, o fluxo de pessoas foi mais lento e as vendas foram, em média, cerca de 38% maiores do que nos dias de música rápida.

Quando os clientes eram perguntados depois, muitos não sabiam dizer se tinha havido música. Isso sugere que o efeito acontece sem atenção consciente. Em outro estudo, Milliman mostrou que, em restaurantes, a música lenta fazia as pessoas ficarem mais tempo à mesa e gastarem mais com bebidas.

Desde então, a chamada atmosfera de loja virou área de estudo do marketing. Pesquisas testaram cheiros, cores, temperatura e até o tipo de música: num experimento britânico, vinhos franceses venderam mais em dias de música francesa e alemães em dias de música alemã. Os efeitos variam, mas mostram como o ambiente influencia decisões.', 'Lanchonetes de comida rápida costumam ter música agitada e cadeiras menos confortáveis: o objetivo é o contrário do supermercado — girar as mesas rápido.', null, null, 'Journal of Marketing, 46(3), 1982', 'psicologia-do-consumo', 3, 'rascunho'
from public.sources s where s.title = 'Using Background Music to Affect the Behavior of Supermarket Shoppers' and s.author is not distinct from 'Ronald Milliman'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'obj-codigo-barras', s.id, 'curiosidade', 'O código de barras nasceu de linhas desenhadas na areia de uma praia — inspiradas no código Morse', 'Em 1949, Norman Joseph Woodland, estudante de engenharia, procurava um jeito de codificar produtos para supermercados. Sentado na praia, esticou os pontos e traços do código Morse na areia com os dedos e criou barras finas e grossas. Com Bernard Silver, patenteou a ideia em 1952. O primeiro produto escaneado num caixa foi um pacote de chiclete, em 1974.', 'Observe o código de barras de um produto brasileiro: os três primeiros números costumam ser 789 ou 790, o prefixo do Brasil no sistema internacional de códigos.', 'Bernard Silver ouviu um executivo de supermercado pedir a um reitor uma forma de registrar produtos automaticamente no caixa. Ele e o amigo Woodland começaram a trabalhar no problema. A primeira versão patenteada era circular, como um alvo, para que pudesse ser lida de qualquer ângulo.

A tecnologia para ler os códigos não existia ainda. Foram necessários o laser e os computadores baratos para que a ideia funcionasse. Nos anos 1970, a IBM, onde Woodland trabalhava, ajudou a desenvolver o padrão retangular UPC, adotado pela indústria americana em 1973.

Em 26 de junho de 1974, num supermercado em Troy, Ohio, um pacote de chiclete Juicy Fruit foi o primeiro produto com código UPC escaneado num caixa. Hoje, os códigos são lidos bilhões de vezes por dia. Eles permitiram controle de estoque em tempo real e abriram caminho para os QR codes e outros códigos bidimensionais.', 'Quando o caixa “bipa” um produto, o leitor capta a largura das barras e dos espaços, transforma isso em números e o sistema busca o preço numa tabela — tudo em uma fração de segundo.', null, null, 'US Patent 2,612,994 (1952)', 'objetos-do-dia', 1, 'rascunho'
from public.sources s where s.title = 'Classifying apparatus and method — US Patent 2,612,994' and s.author is not distinct from 'Norman Joseph Woodland e Bernard Silver'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'obj-ziper', s.id, 'curiosidade', 'O zíper levou duas décadas para funcionar — e só ganhou esse nome por causa de uma bota de borracha', 'Em 1893, o americano Whitcomb Judson patenteou um fecho de ganchos para sapatos, que emperrava e abria sozinho. Foi o engenheiro sueco Gideon Sundback quem, por volta de 1913, criou o desenho com dentes encaixados que usamos até hoje, patenteado em 1917. O nome “zipper” veio em 1923, de galochas da empresa B.F. Goodrich.', 'Se um zíper emperrar, esfregue um lápis grafite ou uma vela nos dentes. O grafite e a cera funcionam como lubrificantes e costumam resolver sem forçar.', 'O fecho de Judson foi apresentado na Exposição Universal de Chicago de 1893, mas tinha um problema sério: se abria sozinho ou travava. Sundback, contratado pela empresa de Judson, redesenhou tudo. No modelo dele, cada dente tem uma ponta e uma cavidade, e o cursor encaixa os dentes de um lado nos do outro, formando uma fileira firme.

Sundback também inventou a máquina que fabricava o fecho em série, o que tornou o produto viável. Os primeiros usos foram em botas e bolsas de dinheiro. A empresa B.F. Goodrich lançou galochas com o fecho e as chamou de Zipper Boots, por causa do som “zip” ao fechar; o nome pegou para o fecho.

Nas roupas, a adoção foi lenta. Nos anos 1930, campanhas apresentaram o zíper como uma forma de crianças se vestirem sozinhas, e alfaiates de calças masculinas passaram a usá-lo no lugar dos botões. Hoje, bilhões de zíperes são fabricados todo ano.', 'As letras YKK em muitos zíperes são da empresa japonesa Yoshida Kogyo Kabushikigaisha, uma das maiores fabricantes do mundo.', null, null, 'US Patent 1,219,881 (1917)', 'objetos-do-dia', 2, 'rascunho'
from public.sources s where s.title = 'Separable fastener — US Patent 1,219,881' and s.author is not distinct from 'Gideon Sundback'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'obj-post-it', s.id, 'ideia', 'O Post-it nasceu de uma cola que “deu errado” — e de um cantor de coral cansado de perder os marcadores do hinário', 'Em 1968, o químico Spencer Silver, da 3M, tentava criar uma cola superforte e obteve uma fraca, que grudava e soltava sem deixar resíduo. Por anos, ninguém soube para que servia. Em 1974, o colega Art Fry, cujos papeizinhos caíam do livro de hinos no coral, pensou: e se o marcador grudasse de leve?', 'Guarde as ideias e resultados “fracassados” num caderno. Às vezes a solução procura um problema, e ele aparece anos depois, num contexto completamente diferente.', 'A cola de Silver era formada por microesferas de acrílico que tocavam a superfície só em alguns pontos. Por isso aderia de leve e podia ser retirada e recolocada. Silver passou anos apresentando a descoberta em seminários internos da 3M, mas não encontrava um produto que fizesse sentido. Ele registrou a patente das microesferas em 1972.

Art Fry, engenheiro da empresa e frequentador de um coral de igreja, marcava as páginas do hinário com tiras de papel que caíam. Lembrou-se da cola de Silver e testou marcadores com ela. Logo percebeu que o uso mais interessante era outro: deixar recados, colados em documentos e mesas.

O produto teve um lançamento fraco em testes, porque as pessoas não entendiam para que servia. Só depois de a empresa distribuir amostras grátis em escritórios, a demanda disparou. Os blocos amarelos foram lançados nacionalmente nos Estados Unidos em 1980. A cor amarela, aliás, veio do papel de rascunho que havia no laboratório.', 'A 3M ficou conhecida por permitir que funcionários dedicassem parte do tempo a projetos próprios — uma cultura que ajudou o Post-it a sobreviver aos anos em que parecia inútil.', null, null, 'US Patent 3,691,140 (1972)', 'objetos-do-dia', 3, 'rascunho'
from public.sources s where s.title = 'Acrylate copolymer microspheres — US Patent 3,691,140' and s.author is not distinct from 'Spencer Silver'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'lin-esperanto', s.id, 'curiosidade', 'Um oftalmologista criou uma língua para unir os povos — e hoje há pessoas que a aprenderam desde o berço', 'Em 1887, Ludwik Zamenhof, que cresceu numa cidade onde poloneses, judeus, russos e alemães mal se entendiam, publicou uma língua com 16 regras gramaticais e sem exceções. Assinou como “Doutor Esperanto”, aquele que tem esperança. Estima-se que existam hoje cerca de mil falantes nativos, filhos de casais que se conheceram falando a língua.', 'Experimente aprender 20 palavras de esperanto num aplicativo gratuito: você vai reconhecer raízes do latim e de línguas românicas. Pesquisas sugerem que ela pode servir de “degrau” para outras línguas.', 'Zamenhof nasceu em 1859 em Białystok, então parte do Império Russo. Acreditava que muitos conflitos entre os povos vinham da falta de uma língua comum neutra, que não pertencesse a nenhuma nação. Desenhou o esperanto com vocabulário tirado principalmente de línguas europeias e uma gramática regular: todos os substantivos terminam em -o, os adjetivos em -a, e os verbos não variam conforme a pessoa.

A língua se espalhou rapidamente entre intelectuais e trabalhadores, com congressos mundiais desde 1905. Foi perseguida por regimes totalitários: Hitler a associou a uma conspiração judaica, e Stálin reprimiu seus falantes.

O número atual de falantes é difícil de medir; as estimativas vão de dezenas de milhares a cerca de 2 milhões com algum conhecimento. O Brasil tem uma das comunidades mais ativas do mundo, e o esperanto tem literatura própria, música e até a Wikipédia com centenas de milhares de artigos.', 'Em esperanto, “bona” é bom e “malbona” é ruim; “granda” é grande e “malgranda”, pequeno. Com um prefixo, o vocabulário necessário cai pela metade.', null, null, 'Dua Libro de l'' Lingvo Internacia (1888)', 'linguas-que-nasceram', 1, 'rascunho'
from public.sources s where s.title = 'Dua Libro de l'' Lingvo Internacia' and s.author is not distinct from 'Ludwik Zamenhof'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'lin-libras', s.id, 'curiosidade', 'A Libras não é português com as mãos: é uma língua completa, com gramática própria — e parente da língua de sinais francesa', 'Desde 2002, a Língua Brasileira de Sinais é reconhecida por lei como meio legal de comunicação e expressão. Ela tem gramática própria, diferente do português, e variações regionais. Línguas de sinais não são universais: a Libras é mais próxima da francesa do que da americana ou da britânica.', 'Aprenda a sinalizar seu nome e “obrigado” em Libras. Há cursos gratuitos online, e conhecer o básico já ajuda a acolher uma pessoa surda no trabalho ou na família.', 'Em 1857, durante o reinado de Dom Pedro II, foi fundado no Rio de Janeiro o Imperial Instituto dos Surdos-Mudos, hoje Instituto Nacional de Educação de Surdos. O professor francês surdo Ernest Huet trouxe a língua de sinais francesa, que se misturou aos sinais já usados por surdos brasileiros e deu origem à Libras.

No fim do século XIX, um congresso internacional em Milão, em 1880, defendeu que surdos fossem ensinados apenas pela fala oral. Por décadas, línguas de sinais foram proibidas nas escolas de vários países, inclusive no Brasil. Só a partir dos anos 1960 linguistas mostraram que elas são línguas completas, com fonologia, morfologia e sintaxe.

A Lei 10.436, de 2002, reconheceu a Libras, e um decreto de 2005 a tornou disciplina obrigatória em cursos de formação de professores e de fonoaudiologia. Na Libras, o espaço, a expressão facial e o movimento fazem parte da gramática: uma sobrancelha levantada pode transformar uma frase em pergunta.', 'Os sinais de “aprender” e “sábado”, em Libras, usam a mesma configuração de mão, mas em locais diferentes do corpo — como palavras que mudam de sentido trocando uma letra.', null, null, 'Lei nº 10.436, de 24 de abril de 2002', 'linguas-que-nasceram', 2, 'rascunho'
from public.sources s where s.title = 'Lei nº 10.436, de 24 de abril de 2002' and s.author is not distinct from 'Planalto — Presidência da República'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'lin-sinais-nicaragua', s.id, 'curiosidade', 'Na Nicarágua, crianças surdas criaram uma língua nova do zero — e cada geração a deixou mais complexa', 'Nos anos 1970 e 80, a Nicarágua reuniu centenas de crianças surdas em escolas em Manágua. Os professores ensinavam leitura labial, sem sucesso. No recreio e nos ônibus, as crianças desenvolveram sozinhas um sistema de sinais. As mais novas, que chegaram depois, transformaram esse sistema numa língua com gramática completa.', 'Lembre deste caso quando pensar em como as crianças aprendem: elas não apenas copiam, elas organizam e criam regras. Dar espaço para brincarem juntas também é dar espaço para aprenderem.', 'Antes dessas escolas, crianças surdas nicaraguenses viviam isoladas em suas famílias, cada uma com gestos caseiros próprios. Ao se encontrarem, começaram a combinar e compartilhar sinais. A primeira geração criou um código comunicativo, ainda simples e variável.

Ann Senghas e Marie Coppola compararam crianças que entraram na escola em épocas diferentes. As que chegaram mais tarde e mais novas, aprendendo com as mais velhas, passaram a usar o espaço de forma sistemática: apontar um lugar para representar uma pessoa e depois usar esse lugar para se referir a ela. Essas regras não estavam na fala dos colegas mais velhos — as crianças mais novas as criaram.

O caso, hoje conhecido como Língua de Sinais Nicaraguense, é um raro registro do nascimento de uma língua em tempo real. Ele reforça a ideia de que crianças pequenas têm uma capacidade especial de transformar comunicação em gramática.', 'Algo parecido acontece com as línguas crioulas: filhos de pessoas que se comunicam por um idioma improvisado e simples desenvolvem uma língua completa a partir dele.', null, null, 'Psychological Science, 12(4), 2001', 'linguas-que-nasceram', 3, 'rascunho'
from public.sources s where s.title = 'Children Creating Language: How Nicaraguan Sign Language Acquired a Spatial Grammar' and s.author is not distinct from 'Ann Senghas e Marie Coppola'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'mar-challenger-deep', s.id, 'curiosidade', 'No ponto mais fundo do oceano, a pressão equivale a mais de uma tonelada sobre cada centímetro quadrado', 'O Abismo Challenger, na Fossa das Marianas, tem quase 11 mil metros de profundidade — o Everest caberia inteiro com folga. Em 1960, Jacques Piccard e Don Walsh desceram até lá no batiscafo Trieste. Ficaram 20 minutos no fundo. Só em 2012 outra pessoa voltou: o cineasta James Cameron, sozinho.', 'Mergulhe numa piscina até o fundo e repare na pressão nos ouvidos: a cada 10 metros de água, a pressão aumenta o equivalente a uma atmosfera inteira. No Abismo Challenger, são mais de mil.', 'O Trieste era um batiscafo, uma espécie de balão submarino. Uma esfera de aço com paredes grossas abrigava os dois tripulantes, presa a um grande tanque cheio de gasolina, mais leve que a água, para dar flutuação. Para descer, levava toneladas de bolinhas de ferro como lastro; para subir, as soltava.

Em 23 de janeiro de 1960, a descida levou quase cinco horas. No caminho, ouviu-se um estrondo: uma janela externa tinha rachado. Eles seguiram. No fundo, a nuvem de sedimento levantada pelo pouso impediu fotos, mas Piccard relatou ter visto um animal parecido com um peixe chato — observação hoje questionada por biólogos.

Em 2012, James Cameron desceu num submersível projetado por ele, o Deepsea Challenger, e filmou o fundo. Desde 2019, expedições com submersíveis reutilizáveis levaram dezenas de pessoas ao local. Mesmo assim, conhecemos melhor a superfície de Marte do que boa parte do fundo dos oceanos.', 'Um copo de isopor levado preso do lado de fora de um submersível volta das profundezas do tamanho de um copinho de café — a pressão espreme todo o ar do material.', null, null, 'Science, 336(6079), 2012', 'oceano-profundo', 1, 'rascunho'
from public.sources s where s.title = 'A Dive to Challenger Deep' and s.author is not distinct from 'Richard Lutz e Paul Falkowski'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'mar-bioluminescencia', s.id, 'curiosidade', 'Cerca de três em cada quatro animais filmados no mar profundo da Califórnia produzem a própria luz', 'Pesquisadores analisaram mais de 17 anos de vídeos de robôs submarinos na Baía de Monterey, da superfície até quase 4 mil metros. Contaram mais de 350 mil animais. Cerca de 76% deles eram bioluminescentes. No escuro do oceano, emitir luz é a regra, não a exceção.', 'Se tiver a chance de visitar uma praia com “mar brilhante” à noite, agite a água com a mão. O brilho azul vem de microrganismos que acendem quando são perturbados.', 'A bioluminescência é a produção de luz por uma reação química dentro do organismo. Em geral, uma molécula chamada luciferina reage com oxigênio com ajuda de uma enzima, a luciferase, e libera energia na forma de luz, quase sempre azul ou verde, as cores que viajam mais longe na água.

Séverine Martini e Steven Haddock, do Instituto de Pesquisa do Aquário de Monterey, classificaram os animais dos vídeos. Águas-vivas, sifonóforos e muitos outros organismos gelatinosos eram quase todos luminosos. A proporção se mantinha alta em todas as profundidades.

Os usos da luz são variados: atrair presas, como o peixe-pescador com sua isca luminosa; encontrar parceiros; confundir predadores com um clarão ou uma nuvem brilhante; e até se camuflar. Muitos animais iluminam a barriga para apagar a própria silhueta contra a luz fraca que vem de cima, uma técnica chamada contrailuminação.', 'A proteína verde fluorescente, descoberta numa água-viva, virou uma ferramenta essencial em laboratórios para marcar células — a descoberta rendeu o Nobel de Química de 2008.', null, null, 'Scientific Reports, 7, 2017', 'oceano-profundo', 2, 'rascunho'
from public.sources s where s.title = 'Quantification of bioluminescence from the surface to the deep sea demonstrates its predominance as an ecological trait' and s.author is not distinct from 'Séverine Martini e Steven Haddock'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'mar-baleia-azul-coracao', s.id, 'curiosidade', 'O coração da baleia-azul pode bater só duas vezes por minuto quando ela mergulha', 'Em 2019, cientistas prenderam com ventosas um sensor numa baleia-azul e mediram seus batimentos pela primeira vez. Nos mergulhos, o coração caiu para 4 a 8 batidas por minuto, chegando a apenas 2. Na superfície, subia para mais de 30. O animal considerado o maior que já existiu vive no limite da fisiologia.', 'Meça seus batimentos em repouso e depois de prender a respiração por 20 segundos com o rosto em água fria. Em muitas pessoas, eles caem: é o reflexo de mergulho, que compartilhamos com baleias e focas.', 'A baleia-azul pode passar dos 25 metros e de 100 toneladas. Seu coração pesa algo em torno de 180 quilos. Jeremy Goldbogen e colegas, da Universidade Stanford, conseguiram fixar um sensor com eletrocardiograma no corpo de uma baleia na Baía de Monterey e registraram quase nove horas de dados.

Durante os mergulhos em busca de krill, o coração desacelerava drasticamente. Isso economiza oxigênio: o sangue é desviado para órgãos essenciais, como cérebro e coração, enquanto músculos trabalham com o oxigênio guardado. Quando a baleia arremetia com a boca aberta para engolir krill, os batimentos subiam um pouco; ao voltar à superfície, disparavam para repor o oxigênio.

Os pesquisadores calcularam que o coração já trabalha perto do limite máximo durante a recuperação. Isso ajudaria a explicar por que não existem animais muito maiores que a baleia-azul: um coração maior talvez não conseguisse abastecer o corpo.', 'Mergulhadores de apneia treinados usam o mesmo reflexo: com o rosto na água fria, a frequência cardíaca cai e eles conseguem ficar mais tempo sem respirar.', null, null, 'PNAS, 116(50), 2019', 'oceano-profundo', 3, 'rascunho'
from public.sources s where s.title = 'Extreme bradycardia and tachycardia in the world''s largest animal' and s.author is not distinct from 'Jeremy Goldbogen et al.'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'ori-tao-agua', s.id, 'ideia', 'Para Lao-Tsé, a coisa mais forte do mundo é a água: macia, humilde — e capaz de furar pedra', 'O Tao Te Ching, atribuído a Lao-Tsé, compara a virtude à água. Ela beneficia todas as coisas sem disputar, ocupa os lugares baixos que todos desprezam e, ainda assim, nada a vence quando se trata de desgastar o que é duro. A força, para o taoísmo, muitas vezes está em ceder.', 'Na próxima discussão, experimente agir como a água: em vez de bater de frente, ouça, contorne e continue. Persistência tranquila costuma ir mais longe que confronto.', 'O Tao Te Ching é um livro curto, com 81 capítulos poéticos, escrito na China provavelmente entre os séculos VI e IV a.C. A tradição o atribui a Lao-Tsé, um sábio cuja existência histórica é incerta. O tema central é o Tao, o caminho ou princípio que permeia tudo e que não pode ser plenamente descrito em palavras.

A água aparece em vários capítulos. No oitavo, ela é a imagem do bem supremo: serve a todos sem competir. No 78, o texto afirma que nada é mais macio e fraco do que a água, mas para atacar o duro e o forte nada a supera. Daí vem um princípio caro ao taoísmo, o wu wei, frequentemente traduzido como não-ação: agir sem forçar, em harmonia com o curso natural das coisas.

Isso não significa passividade. Um rio contorna as pedras, mas, ao longo do tempo, cava cânions. O taoísmo influenciou a medicina chinesa, as artes marciais, a pintura e o budismo zen.', 'O ditado “água mole em pedra dura, tanto bate até que fura” traduz, na sabedoria popular brasileira, a mesma intuição do Tao Te Ching.', null, 'Nada no mundo é mais macio e mais fraco do que a água; e, no entanto, para atacar o que é duro e forte, nada pode superá-la.', 'Tao Te Ching, cap. 78', 'sabedoria-oriental', 1, 'rascunho'
from public.sources s where s.title = 'Tao Te Ching' and s.author is not distinct from 'Lao-Tsé (trad. James Legge)'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'ori-zhuangzi-borboleta', s.id, 'pergunta', 'Zhuangzi sonhou que era uma borboleta — e ao acordar não sabia se era um homem que sonhou ou uma borboleta sonhando ser homem', 'O filósofo chinês Zhuangzi, do século IV a.C., conta que sonhou ser uma borboleta feliz, voando sem saber quem era. Acordou e era Zhuangzi. A pergunta que ficou: como saber qual é o sonho e qual é a realidade? Para ele, as fronteiras entre as coisas são mais fluidas do que pensamos.', 'Quando estiver muito certo de sua perspectiva numa discussão, faça o exercício de Zhuangzi: descreva a situação como a outra pessoa a vê, com o mesmo cuidado com que descreve a sua.', 'Zhuangzi, ou Chuang Tzu, é o segundo grande nome do taoísmo, depois de Lao-Tsé. Seu livro mistura histórias, diálogos e piadas. Diferente do tom solene de muitos textos antigos, ele usa o humor e o absurdo para mostrar que nossas certezas — sobre o que é útil, belo, grande ou pequeno — dependem do ponto de vista.

O sonho da borboleta fecha o segundo capítulo, dedicado à ideia de que as coisas se equivalem quando vistas a partir do Tao. O texto termina dizendo que entre Zhuangzi e a borboleta deve haver alguma distinção, e chama isso de transformação das coisas. A lição não é que nada é real, mas que tudo muda de forma, e que apegar-se rigidamente a uma identidade causa sofrimento.

Outra história famosa mostra o mesmo espírito: quando sua esposa morreu, um amigo o encontrou batendo num tambor e cantando. Zhuangzi explicou que tinha chorado, mas depois entendeu a morte como parte de uma mudança natural, como a passagem das estações.', 'Ao acordar de um sonho muito vívido, há alguns segundos em que o que parecia real ainda pesa. Zhuangzi pergunta se a vida desperta não pode ser vista com a mesma leveza.', 'Se você não pudesse provar que não está sonhando agora, o que mudaria no jeito de levar suas preocupações de hoje?', 'Não sei se era Zhuangzi que sonhava ser uma borboleta, ou se era uma borboleta que sonhava ser Zhuangzi.', 'Zhuangzi, cap. 2', 'sabedoria-oriental', 2, 'rascunho'
from public.sources s where s.title = 'Chuang Tzu: Mystic, Moralist, and Social Reformer' and s.author is not distinct from 'Zhuangzi (trad. Herbert Giles)'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'ori-segunda-flecha', s.id, 'ideia', 'O Buda comparou o sofrimento a ser atingido por duas flechas: a dor, e a reação que acrescentamos a ela', 'Num discurso antigo, o Sallatha Sutta, o Buda explica que todos sentimos dor. Mas quem não treinou a mente, ao sentir dor, se lamenta, se revolta e se angustia — como se levasse uma segunda flechada logo depois da primeira. A primeira flecha é inevitável; a segunda, em boa parte, depende de nós.', 'Quando algo der errado, pergunte: qual é a primeira flecha (o fato) e qual é a segunda (o que estou dizendo a mim mesmo sobre ele)? Escreva as duas e veja qual dói mais.', 'O Sallatha Sutta faz parte do Cânone Páli, uma das coleções mais antigas de ensinamentos atribuídos ao Buda. Nele, o Buda distingue a pessoa que ouviu e praticou os ensinamentos da que não ouviu. Ambas sentem sensações agradáveis, desagradáveis e neutras. A diferença está no que vem depois.

Diante da dor física, quem não treinou a mente acrescenta uma dor mental: tristeza, raiva, medo, ruminação. E, para fugir da dor, busca prazeres sensoriais que alimentam novos apegos. Quem praticou sente a dor do corpo, mas não a amplia, como alguém atingido por uma só flecha.

A ideia aparece hoje em abordagens de psicologia baseadas em atenção plena e aceitação, usadas no tratamento de dor crônica e ansiedade. Elas não prometem eliminar a dor, mas reduzir o sofrimento extra que vem de lutar contra ela, culpar-se ou imaginar o pior.', 'Uma pessoa trava no trânsito (primeira flecha). Ela passa a imaginar que vai perder o emprego, que nada dá certo na vida e que o dia está arruinado (segunda flecha). O trânsito é o mesmo; o sofrimento, muito maior.', null, null, 'Sallatha Sutta (Samyutta Nikaya 36.6)', 'sabedoria-oriental', 3, 'rascunho'
from public.sources s where s.title = 'Sallatha Sutta: The Arrow' and s.author is not distinct from 'Cânone Páli (trad. Thanissaro Bhikkhu)'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'pet-caes-apontar', s.id, 'curiosidade', 'Cães entendem quando você aponta para algo — chimpanzés, nossos parentes mais próximos, têm dificuldade', 'Em testes com potes virados, em que só um escondia comida, cães acharam o pote certo seguindo o gesto de uma pessoa apontando ou olhando para ele. Chimpanzés, mais inteligentes em muitas tarefas, se saíram pior. Filhotes que mal tinham convivido com gente já mostravam essa habilidade.', 'Teste com seu cão: esconda um petisco sob um de dois copos sem que ele veja, depois aponte para o copo certo. Repare como ele olha para sua mão e para seus olhos.', 'Brian Hare e colegas compararam cães, chimpanzés e lobos em tarefas de escolha. A pessoa ficava entre dois recipientes e indicava o que tinha comida com o dedo, com o olhar ou batendo nele. Os cães usaram essas pistas com facilidade. Chimpanzés tiveram desempenho muito inferior. Lobos, mesmo criados por pessoas, não se saíram tão bem quanto os cães.

O desempenho de filhotes jovens, com pouca experiência, sugeriu que a habilidade não depende só de treino. Os autores propuseram que a domesticação selecionou cães mais atentos aos sinais humanos de comunicação, ao longo de milhares de anos de convivência.

Pesquisas posteriores trouxeram nuances: lobos criados com muito contato humano melhoram nessas tarefas, e cães de rua também seguem gestos. Mas a sensibilidade dos cães à comunicação humana segue entre as mais marcantes do reino animal, comparável à de bebês humanos de cerca de um ano.', 'Quando você olha para a guia pendurada na parede e o cão corre para a porta, ele está lendo exatamente o tipo de pista estudada no experimento.', null, null, 'Science, 298(5598), 2002', 'caes-e-gatos', 1, 'rascunho'
from public.sources s where s.title = 'The Domestication of Social Cognition in Dogs' and s.author is not distinct from 'Brian Hare et al.'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'pet-olhar-ocitocina', s.id, 'curiosidade', 'Quando você e seu cão se olham nos olhos, os níveis de ocitocina, o “hormônio do vínculo”, sobem nos dois', 'Num estudo japonês de 2015, donos e cães ficaram juntos por 30 minutos. Quanto mais tempo se olharam, mais a ocitocina subiu na urina de ambos. Com lobos criados por pessoas, isso não aconteceu. O vínculo entre humanos e cães parece ter “sequestrado” o mesmo mecanismo que une mães e bebês.', 'Reserve alguns minutos por dia para interagir com calma com seu animal: olhar, conversar, fazer carinho. Para muitos cães, a atenção tranquila vale tanto quanto o passeio.', 'A ocitocina é um hormônio ligado ao parto, à amamentação e aos laços sociais. Entre mães e bebês humanos, o olhar mútuo ajuda a reforçar o vínculo, num ciclo: a mãe olha, o bebê responde, os níveis de ocitocina sobem e estimulam mais cuidado.

Miho Nagasawa, Takefumi Kikusui e colegas mediram a ocitocina em donos e cães antes e depois de 30 minutos de interação. Nos pares que mais trocaram olhares, a ocitocina aumentou nos dois. Num segundo experimento, aplicaram ocitocina por spray nasal em cadelas: elas passaram a olhar mais para os donos, e a ocitocina dos donos também subiu.

Com lobos criados por humanos desde filhotes, o olhar mútuo foi raro e não houve aumento do hormônio. Para os autores, a domesticação pode ter favorecido cães capazes de usar o olhar, comportamento que entre lobos costuma ser sinal de ameaça, como forma de criar laços com humanos.', 'Muitos treinadores recomendam evitar encarar fixamente cães desconhecidos, que podem entender como ameaça — o olhar afetuoso funciona dentro de um vínculo já construído.', null, null, 'Science, 348(6232), 2015', 'caes-e-gatos', 2, 'rascunho'
from public.sources s where s.title = 'Oxytocin-gaze positive loop and the coevolution of human-dog bonds' and s.author is not distinct from 'Miho Nagasawa et al.'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'pet-gatos-nome', s.id, 'curiosidade', 'Gatos reconhecem o próprio nome — eles só nem sempre acham que vale a pena responder', 'Em 2019, pesquisadores japoneses disseram a gatos quatro palavras parecidas com o nome deles e depois o nome. O interesse dos gatos foi caindo a cada palavra, mas voltou ao ouvir o próprio nome: mexiam orelhas, cabeça ou rabo. Funcionou até quando quem chamava era um desconhecido.', 'Use o nome do seu gato em situações boas — comida, carinho, brincadeira — e evite usá-lo para broncas. Assim, o nome passa a valer uma resposta.', 'Atsuko Saito e colegas usaram um método clássico chamado habituação: repetir estímulos parecidos até o animal perder o interesse e, então, apresentar algo diferente. Se ele reage de novo, é porque percebeu a diferença. Os pesquisadores gravaram a voz dos donos dizendo palavras com o mesmo tamanho e entonação do nome do gato e, no fim, o nome.

Os gatos foram perdendo o interesse com as palavras comuns e reagiram de novo ao próprio nome. Gatos que viviam em casas com outros gatos também distinguiram seu nome dos nomes dos companheiros, embora com menos clareza. Em cafés com muitos gatos, onde clientes chamam todos os nomes, a distinção foi menor.

Os gatos raramente vieram até a pessoa. Eles mostravam que tinham ouvido, mas a decisão de se aproximar é outra história. Os autores lembram que gatos foram domesticados de forma diferente dos cães e não foram selecionados para obedecer a comandos.', 'Se seu gato mexe a orelha na sua direção quando você o chama e continua deitado, ele provavelmente ouviu e reconheceu — só decidiu que não era urgente.', null, null, 'Scientific Reports, 9, 2019', 'caes-e-gatos', 3, 'rascunho'
from public.sources s where s.title = 'Domestic cats (Felis catus) discriminate their names from other words' and s.author is not distinct from 'Atsuko Saito et al.'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'ant-piramides-trabalhadores', s.id, 'curiosidade', 'As pirâmides não foram erguidas por escravos: o diário de um inspetor de 4.500 anos mostra equipes organizadas e bem alimentadas', 'Em 2013, arqueólogos encontraram num antigo porto do Mar Vermelho os papiros escritos mais antigos já descobertos. Um deles é o diário de Merer, que chefiava uma equipe que transportava blocos de calcário pelo Nilo até Gizé para a pirâmide de Quéops. Perto das pirâmides, há vilas e túmulos de trabalhadores.', 'Quando ouvir uma imagem popular sobre o passado — “os egípcios usavam escravos”, “os vikings tinham chifres no capacete” —, pergunte qual é a evidência. Muitas vêm de filmes, não de escavações.', 'A ideia de multidões de escravos chicoteados vem em parte de interpretações tardias e do cinema. O historiador grego Heródoto, que escreveu cerca de 2 mil anos depois, falou em 100 mil homens trabalhando em turnos, mas não em escravos.

Nos anos 1990, equipes lideradas por Mark Lehner e Zahi Hawass escavaram em Gizé uma vila de trabalhadores, com padarias, cervejarias e grandes quantidades de ossos de gado, sinal de dieta rica em carne. Também encontraram túmulos de trabalhadores perto das pirâmides, com inscrições, o que seria improvável para escravos. Alguns esqueletos mostram fraturas que foram tratadas e curaram.

O diário de Merer, achado pela equipe de Pierre Tallet em Wadi al-Jarf, registra dia a dia o trabalho de cerca de 40 homens: carregar barcos com pedra nas pedreiras de Tura, navegar pelo Nilo e canais até Gizé. Muitos trabalhadores eram provavelmente camponeses que serviam por períodos, num sistema de trabalho obrigatório, mas com comida, abrigo e reconhecimento.', 'Os papiros mostram até a logística de alimentação: as equipes recebiam pão e cerveja como parte do pagamento, a base da dieta egípcia.', null, null, 'The Red Sea Scrolls (2021)', 'construtores-antigos', 1, 'rascunho'
from public.sources s where s.title = 'The Red Sea Scrolls: How Ancient Papyri Reveal the Secrets of the Pyramids' and s.author is not distinct from 'Pierre Tallet e Mark Lehner'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'ant-concreto-romano', s.id, 'curiosidade', 'O concreto romano se “cura” sozinho: pedrinhas de cal guardadas na mistura fecham as rachaduras com água', 'Por que o Panteão de Roma está de pé há quase 2 mil anos, enquanto concretos modernos racham em décadas? Em 2023, pesquisadores do MIT mostraram que os romanos misturavam cal viva a quente, deixando pequenos grãos de cal. Quando surge uma rachadura e a água entra, esses grãos reagem e a preenchem com cristais.', 'Ao visitar construções antigas, repare nas pequenas manchas brancas no concreto ou na argamassa. Por muito tempo, elas foram vistas como sinal de mistura malfeita — eram, na verdade, uma reserva de reparo.', 'Os romanos construíram portos, aquedutos e cúpulas com um concreto feito de cal, cinza vulcânica e pedras. A cúpula do Panteão, concluída por volta de 125 d.C., ainda é a maior do mundo em concreto sem armadura de aço. Estudos anteriores já mostravam que a cinza vulcânica dava resistência especial ao material, sobretudo em contato com a água do mar.

Linda Seymour, Admir Masic e colegas investigaram os grãos brancos de cal, chamados clastos, encontrados em amostras antigas. Concluíram que vinham de uma técnica de mistura a quente: a cal viva reage com a água liberando calor, o que acelera a pega e deixa pedaços de cal sem dissolver.

Quando uma fissura aparece e a água se infiltra, ela dissolve parte desses clastos. O cálcio volta a cristalizar como carbonato de cálcio, selando a rachadura. Os pesquisadores testaram concretos novos com a técnica: rachaduras provocadas foram fechadas em poucas semanas.', 'Hoje, empresas e universidades testam concretos autorregeneráveis inspirados nos romanos e em bactérias que produzem calcário, para reduzir manutenção de pontes e prédios.', null, null, 'Science Advances, 9(1), 2023', 'construtores-antigos', 2, 'rascunho'
from public.sources s where s.title = 'Hot mixing: Mechanistic insights into the durability of ancient Roman concrete' and s.author is not distinct from 'Linda Seymour et al.'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'ant-arquimedes-eureka', s.id, 'curiosidade', 'Arquimedes teria saído nu pelas ruas gritando “Eureka!” — a história vem de um arquiteto romano, e talvez seja exagerada', 'O rei Hierão, de Siracusa, desconfiava que o ourives tinha misturado prata no ouro de sua coroa. Arquimedes, ao entrar no banho e ver a água transbordar, teria percebido como medir o volume da coroa. Quem conta a história é Vitrúvio, quase dois séculos depois. A física é real; os detalhes, talvez não.', 'Muitas soluções surgem quando paramos de pensar no problema — no banho, caminhando, antes de dormir. Depois de estudar bem uma questão, dê a si mesmo uma pausa de verdade.', 'Segundo Vitrúvio, no prefácio do Livro IX de Da Arquitetura, Arquimedes percebeu que um corpo mergulhado desloca uma quantidade de água igual ao seu volume. Prata é menos densa que ouro, então uma coroa misturada, com o mesmo peso de uma de ouro puro, teria volume maior e derramaria mais água. Comparando com um bloco de ouro de mesmo peso, a fraude teria sido descoberta.

O método, porém, teria uma dificuldade prática: a diferença de água derramada seria de poucos mililitros, difícil de medir na época. Galileu, no século XVI, sugeriu que Arquimedes teria usado uma balança dentro da água, aplicando o princípio do empuxo, que ele de fato descreveu em seu tratado Sobre os corpos flutuantes.

Arquimedes foi um dos maiores matemáticos da Antiguidade: calculou com precisão o número pi, estudou alavancas e projetou máquinas de guerra para defender Siracusa. Morreu em 212 a.C., quando os romanos tomaram a cidade.', 'Ao entrar numa banheira cheia, você vê o nível subir. Se submergir totalmente um objeto, o volume de água que sobe é igual ao volume do objeto — é assim que se mede o volume de uma pedra irregular.', null, 'Saltou da banheira e correu nu para casa, gritando em alta voz que tinha achado o que procurava; pois, enquanto corria, repetia em grego: Eureka, eureka.', 'Da Arquitetura, livro IX, prefácio', 'construtores-antigos', 3, 'rascunho'
from public.sources s where s.title = 'Os dez livros de arquitetura' and s.author is not distinct from 'Vitrúvio'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'corpo-bocejo-contagioso', s.id, 'curiosidade', 'Você provavelmente vai bocejar lendo este card — o bocejo é contagioso até por texto', 'O psicólogo Robert Provine, que estudou comportamentos esquecidos pela ciência, mostrou que ver alguém bocejar, ouvir um bocejo ou até ler e pensar sobre bocejos dispara a vontade de bocejar. Um bocejo dura em média cerca de seis segundos e, depois de começado, é difícil interrompê-lo.', 'Faça o teste: na próxima reunião, boceje discretamente e conte quantas pessoas bocejam nos minutos seguintes. Depois, tente explicar por que um ato tão simples é tão contagioso.', 'Nos anos 1980, Robert Provine filmou e mediu bocejos. Ele descreveu o bocejo como um padrão de ação estereotipado: uma vez iniciado, segue uma sequência fixa de abrir a boca, inspirar fundo, pausar e expirar. Também mostrou que vídeos de pessoas bocejando provocavam bocejos em mais da metade dos espectadores, e que simplesmente pensar no assunto tinha efeito.

Por que bocejamos ainda é discutido. A ideia popular de que o bocejo aumenta o oxigênio no sangue não foi confirmada: respirar ar enriquecido com oxigênio não reduz os bocejos. Hipóteses atuais incluem resfriar o cérebro e ajudar na transição entre estados, como de sono para vigília ou de tédio para atenção.

O contágio é mais intrigante. Estudos posteriores observaram que ele é mais frequente entre parentes e amigos do que entre desconhecidos, o que levou a hipóteses ligando o bocejo contagioso à empatia — ideia que ainda divide os pesquisadores.', 'Paraquedistas costumam bocejar antes de saltar e atletas antes de competir: situações em que o corpo precisa passar de um estado para outro, e não necessariamente de sono.', null, null, 'Ethology, 72(2), 1986', 'corpo-estranho', 1, 'rascunho'
from public.sources s where s.title = 'Yawning as a Stereotyped Action Pattern and Releasing Stimulus' and s.author is not distinct from 'Robert Provine'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'corpo-soluco-girino', s.id, 'curiosidade', 'O soluço pode ser uma herança dos nossos ancestrais anfíbios, que respiravam com guelras', 'No soluço, o diafragma se contrai de repente e, uma fração de segundo depois, a glote fecha — daí o som “hic”. Em 2003, pesquisadores franceses notaram que girinos usam um padrão muito parecido para bombear água pelas guelras sem que ela entre nos pulmões. O soluço seria um circuito antigo que nunca foi desligado.', 'Para soluços comuns, tente prender a respiração alguns segundos ou beber água gelada devagar. Se o soluço durar mais de dois dias, procure um médico — pode ser sinal de outro problema.', 'O soluço é um reflexo involuntário. Uma contração brusca do diafragma e dos músculos entre as costelas puxa o ar para dentro, e cerca de 35 milésimos de segundo depois a glote se fecha, interrompendo a entrada. É comum em fetos e bebês, e costuma ser provocado em adultos por estômago muito cheio, bebidas gasosas, álcool ou mudanças bruscas de temperatura.

Christian Straus e colegas observaram que o soluço tem características do padrão respiratório de girinos e de alguns peixes: inspiração com a glote fechada, que impede a água de entrar nos pulmões enquanto passa pelas guelras. O soluço também é inibido por níveis altos de gás carbônico, como a respiração das guelras — por isso prender a respiração às vezes funciona.

Outra hipótese, complementar, liga o soluço à amamentação: ajudaria bebês a coordenar engolir e respirar ou a expelir ar do estômago. Nenhuma está provada, mas ambas sugerem que o soluço é um vestígio do passado, mais do que algo útil hoje.', 'O americano Charles Osborne entrou para o Guinness por ter soluçado quase sem parar por cerca de 68 anos, de 1922 a 1990 — um caso extremo e raríssimo.', null, null, 'BioEssays, 25(2), 2003', 'corpo-estranho', 2, 'rascunho'
from public.sources s where s.title = 'A phylogenetic hypothesis for the origin of hiccough' and s.author is not distinct from 'Christian Straus et al.'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'corpo-espirro-sol', s.id, 'curiosidade', 'Muita gente espirra ao olhar para o sol — Aristóteles já perguntava por quê, e a resposta ainda não está fechada', 'O reflexo fótico do espirro faz algumas pessoas espirrarem ao sair de um lugar escuro para a luz forte. As estimativas variam, mas sugerem que afeta de cerca de 1 em cada 10 a 1 em cada 3 pessoas, e costuma passar de pais para filhos. Os cientistas chamam a condição, com humor, de síndrome ACHOO.', 'Se você tem esse reflexo, use óculos escuros ao sair de túneis dirigindo ou ao andar de moto. Um espirro súbito em alta velocidade significa alguns metros percorridos de olhos fechados.', 'Aristóteles, nos Problemas, perguntou por que o calor do sol provoca espirros, enquanto o calor do fogo não. No século XVII, Francis Bacon testou a ideia de que o sol aqueceria o nariz: olhou para o sol com os olhos fechados e não espirrou. Concluiu que o gatilho vinha dos olhos.

A explicação mais aceita hoje envolve uma espécie de cruzamento de sinais. O nervo óptico, que leva a informação da luz, passa perto do nervo trigêmeo, que transmite sensações do rosto e do nariz. Uma luz intensa súbita estimularia também o circuito do espirro. Mas o mecanismo exato não foi comprovado.

O reflexo parece seguir herança dominante: basta um dos pais ter para que os filhos tenham boa chance de herdar. O nome síndrome ACHOO é uma sigla inglesa criada para lembrar o som do espirro. Para pilotos de caça e motoristas, ele pode representar um pequeno risco.', 'Algumas pessoas usam o reflexo a seu favor: quando um espirro “trava” no meio do caminho, olham para uma lâmpada forte para destravá-lo.', null, null, 'Neurology, 45(7), 1995', 'corpo-estranho', 3, 'rascunho'
from public.sources s where s.title = 'Photic sneeze reflex' and s.author is not distinct from 'Keeton (Neurology)'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'cor-purpura-tiro', s.id, 'curiosidade', 'O roxo era a cor dos imperadores porque eram precisos milhares de caramujos para tingir uma única roupa', 'A púrpura de Tiro era extraída de glândulas de caramujos marinhos. Num teste de 1909, um químico usou 12 mil caramujos para obter só 1,4 grama de corante. Em Roma, vestir púrpura chegou a ser privilégio de imperadores. A cor só ficou acessível em 1856, quando um estudante de 18 anos criou por acaso o primeiro corante sintético.', 'Repare nas cores associadas a status hoje — dourado, preto fosco, azul-marinho em uniformes de executivos. Muitas vezes a cor “nobre” foi um dia a cor mais cara de produzir.', 'Os fenícios da cidade de Tiro, no atual Líbano, dominavam a técnica. Os caramujos eram esmagados ou tinham as glândulas extraídas, e o material fermentava ao sol por dias, exalando um cheiro terrível. O tom variava do vermelho-arroxeado ao violeta e não desbotava com o tempo — pelo contrário, ficava mais intenso.

Plínio, o Velho, descreve o processo na sua História Natural. Em Roma, a faixa púrpura nas togas indicava senadores, e em certas épocas leis restringiram o uso da cor. Em Bizâncio, filhos de imperadores eram chamados de porfirogênitos, “nascidos na púrpura”, por virem ao mundo num quarto revestido de pedra dessa cor.

Em 1856, William Henry Perkin, tentando sintetizar quinino contra a malária, obteve uma substância roxa a partir de resíduos de carvão. Chamou-a de malva. O sucesso foi enorme e deu origem à indústria química moderna. De repente, qualquer pessoa podia vestir a cor dos imperadores.', 'No Brasil, o roxo é a cor litúrgica da Quaresma e de penitência na Igreja Católica — herança, em parte, da associação antiga entre a púrpura e a realeza.', null, null, 'História Natural, livro IX', 'cores-da-historia', 1, 'rascunho'
from public.sources s where s.title = 'The Natural History of Pliny, Volume 2' and s.author is not distinct from 'Plínio, o Velho (trad. John Bostock e H. T. Riley)'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'cor-azul-prussia', s.id, 'curiosidade', 'O azul da Prússia nasceu de um erro com sangue animal — e quase 300 anos depois tratou vítimas do césio em Goiânia', 'Por volta de 1706, em Berlim, o fabricante de cores Diesbach tentava fazer um vermelho e usou um reagente contaminado com resíduos de sangue animal. Saiu um azul intenso: o primeiro pigmento sintético moderno. Em 1987, o mesmo composto foi dado como remédio às vítimas do acidente radioativo em Goiânia.', 'Quando um experimento “der errado”, anote o resultado antes de jogar fora. Diesbach poderia ter descartado seu azul como uma falha de produção.', 'Os azuis disponíveis antes eram caros, como o ultramarino feito de lápis-lazúli, ou pouco estáveis. O novo pigmento, um composto de ferro e cianeto, era intenso, barato e durável. Espalhou-se rapidamente pela Europa e chegou ao Japão, onde aparece na famosa gravura A Grande Onda de Kanagawa, de Hokusai.

No século XIX, uma técnica de cópia com sais de ferro, a cianotipia, produzia imagens em azul da Prússia. Ela foi usada por décadas para copiar plantas de engenharia e arquitetura, e daí vem a palavra inglesa blueprint, que significa projeto.

O azul da Prússia tem outra propriedade: prende átomos de césio e tálio no intestino e impede que sejam reabsorvidos. Em 1987, em Goiânia, uma cápsula de césio-137 de um aparelho de radioterapia abandonado foi aberta, contaminando centenas de pessoas. O pigmento, tomado por via oral, ajudou a acelerar a eliminação do césio do corpo de muitas vítimas.', 'O mesmo composto que coloriu o céu de pinturas europeias e as ondas de Hokusai está hoje na lista de medicamentos essenciais para acidentes radiológicos.', null, null, 'Bulletin for the History of Chemistry, 33(2), 2008', 'cores-da-historia', 2, 'rascunho'
from public.sources s where s.title = 'On the discovery and history of Prussian blue' and s.author is not distinct from 'Alexander Kraft'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'cor-verde-arsenico', s.id, 'curiosidade', 'O verde da moda no século XIX tinha arsênico — e foi encontrado no papel de parede do quarto onde Napoleão morreu', 'Em 1775, o químico Carl Scheele criou um verde vivo e barato à base de cobre e arsênico. Ele coloriu vestidos, flores artificiais, doces e papéis de parede. Em 1980, um químico britânico analisou um pedaço do papel de parede da casa de Napoleão no exílio, em Santa Helena, e encontrou o pigmento.', 'Desconfie de objetos antigos muito coloridos, como livros encadernados em verde vivo do século XIX: bibliotecas passaram a manuseá-los com luvas por causa do arsênico.', 'O verde de Scheele, e depois o verde de Paris, eram mais brilhantes e baratos que os verdes anteriores. Viraram moda na Inglaterra vitoriana. Mas causavam intoxicações entre operários que fabricavam flores artificiais e papéis de parede, e houve casos de crianças doentes em quartos pintados com eles. Em ambientes úmidos, suspeitava-se que mofos liberassem gases com arsênico.

Napoleão morreu em 1821 na ilha de Santa Helena. Análises de fios de seu cabelo encontraram arsênico, o que alimentou a tese de envenenamento. O químico David Jones, numa transmissão de rádio, pediu que alguém tivesse um pedaço do papel de parede de Longwood House. Uma família tinha um fragmento guardado num álbum. Ele e Kenneth Ledingham confirmaram a presença do pigmento, num artigo de 1982 na Nature.

A conclusão foi cautelosa: o arsênico do ambiente pode ter piorado a saúde de Napoleão, mas a causa mais aceita da morte continua sendo câncer de estômago.', 'Desde 2019, o Poison Book Project, de um museu nos Estados Unidos, vem identificando em bibliotecas livros de capa verde-esmeralda do século XIX com arsênico, que passam a ser guardados em sacos plásticos e manuseados com luvas.', null, null, 'Nature, 299, 1982', 'cores-da-historia', 3, 'rascunho'
from public.sources s where s.title = 'Arsenic in Napoleon''s wallpaper' and s.author is not distinct from 'David Jones e Kenneth Ledingham'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'med-eter-1846', s.id, 'curiosidade', 'Até 1846, cirurgias eram feitas com o paciente acordado — a demonstração do éter mudou isso em uma manhã', 'Em 16 de outubro de 1846, no Hospital Geral de Massachusetts, o dentista William Morton fez um paciente inalar éter. O cirurgião John Collins Warren retirou um tumor do pescoço dele, e o homem não gritou. Warren teria dito à plateia: “Senhores, isto não é uma farsa”. A sala é chamada até hoje de Domo do Éter.', 'Antes de uma cirurgia, converse com o anestesista sobre remédios que você toma, alergias e o que comeu. A anestesia moderna é muito segura, em grande parte porque essas perguntas são feitas.', 'Antes da anestesia, a velocidade era a principal virtude de um cirurgião. Pacientes eram segurados por assistentes, recebiam álcool ou ópio, e muitos preferiam morrer a passar pela faca. Cirurgias no abdômen eram quase impensáveis.

O médico americano Crawford Long já tinha usado éter em 1842, mas não publicou seus resultados a tempo. O dentista Horace Wells tentou demonstrar o óxido nitroso em 1845, e o paciente gemeu, o que foi tomado como fracasso. A demonstração de Morton foi pública, bem documentada e logo relatada pelo cirurgião Henry Bigelow numa revista médica de Boston. Em poucos meses, o éter era usado na Europa.

O escritor e médico Oliver Wendell Holmes sugeriu o nome anestesia, do grego para “sem sensação”. A descoberta, somada à antissepsia algumas décadas depois, transformou a cirurgia de último recurso desesperado em tratamento de rotina. A disputa entre Morton, Wells e outros pela prioridade da descoberta durou o resto de suas vidas.', 'A rainha Vitória recebeu clorofórmio no parto do filho Leopoldo, em 1853. O apoio público dela ajudou a vencer resistências morais e religiosas à anestesia no parto.', null, null, 'Boston Medical and Surgical Journal, 35(16), 1846', 'medicina-que-mudou', 1, 'rascunho'
from public.sources s where s.title = 'Insensibility during Surgical Operations Produced by Inhalation' and s.author is not distinct from 'Henry Jacob Bigelow'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'med-raio-x', s.id, 'curiosidade', 'A primeira radiografia da história foi da mão da esposa de Röntgen — e ela teria dito: “Vi a minha morte”', 'Em novembro de 1895, Wilhelm Röntgen percebeu que um tubo elétrico coberto de papelão fazia brilhar uma tela a metros de distância. Era um tipo de raio desconhecido, que chamou de X. Em dezembro, fotografou a mão de Anna Bertha, com os ossos e o anel à mostra. Em poucos meses, hospitais do mundo inteiro usavam a descoberta.', 'Guarde suas radiografias e laudos antigos, ou peça cópias digitais. Comparar exames ao longo do tempo ajuda o médico, e evita repetir exposições desnecessárias.', 'Röntgen trabalhava na Universidade de Würzburg com tubos de raios catódicos, ampolas de vidro com gás rarefeito por onde passava eletricidade. Notou que uma tela coberta de um sal fluorescente brilhava mesmo com o tubo totalmente coberto. Os raios atravessavam papel, madeira e carne, mas eram barrados por ossos e metais.

Ele passou semanas estudando o fenômeno quase sem sair do laboratório e publicou o primeiro artigo no fim de dezembro. A notícia correu o mundo em semanas. Médicos começaram a localizar balas e fraturas, e em 1896 já havia aparelhos em vários países, inclusive no Brasil.

Os perigos demoraram a ser entendidos. Pesquisadores e técnicos sofreram queimaduras e cânceres. Röntgen recebeu o primeiro Nobel de Física, em 1901, recusou-se a patentear a descoberta para que todos pudessem usá-la e doou o dinheiro do prêmio à universidade.', 'Entre os anos 1920 e 1950, sapatarias usavam máquinas de raio X para mostrar como o pé cabia no sapato. Foram proibidas quando os riscos da radiação ficaram claros.', null, null, 'Nature, 53, 1896', 'medicina-que-mudou', 2, 'rascunho'
from public.sources s where s.title = 'On a New Kind of Rays' and s.author is not distinct from 'Wilhelm Röntgen (trad. Arthur Stanton)'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'med-estetoscopio', s.id, 'curiosidade', 'O estetoscópio nasceu do constrangimento de um médico que não queria encostar o ouvido no peito de uma jovem', 'Em 1816, o médico francês René Laennec precisava examinar o coração de uma paciente jovem. Encostar o ouvido no peito dela, como se fazia, pareceu inadequado. Ele enrolou uma folha de papel num tubo e ouviu os batimentos com mais clareza do que nunca. Depois, construiu um cilindro de madeira.', 'Numa consulta, peça ao médico para explicar o que ele ouviu no seu coração ou pulmão. Entender seu corpo ajuda a acompanhar a própria saúde e a seguir o tratamento.', 'Antes de Laennec, os médicos usavam a ausculta imediata: o ouvido diretamente sobre o corpo do paciente. Era desconfortável, pouco higiênico e pouco eficiente, principalmente em pessoas com mais gordura corporal.

Laennec lembrou de crianças que brincavam ouvindo, numa ponta de uma madeira, os arranhões feitos na outra. O tubo de papel funcionou da mesma forma, conduzindo o som. Ele chamou o instrumento de estetoscópio, do grego para “examinar o peito”, e passou anos comparando os sons que ouvia com o que encontrava em autópsias.

Em 1819, publicou um tratado descrevendo sons do pulmão e do coração, como estertores e sopros, e como eles indicavam doenças como pneumonia, bronquite e tuberculose. A obra fundou a ausculta moderna. Ironicamente, Laennec morreu de tuberculose em 1826, aos 45 anos. O formato com dois tubos para os ouvidos só se popularizou décadas depois.', 'Hoje existem estetoscópios eletrônicos que gravam e amplificam os sons, mas o princípio — levar o som do corpo direto ao ouvido do médico — é o mesmo do tubo de papel de 1816.', null, null, 'De l''auscultation médiate (1819)', 'medicina-que-mudou', 3, 'rascunho'
from public.sources s where s.title = 'Observations on M. Laennec''s method of forming a diagnosis of the diseases of the chest by means of the stethoscope' and s.author is not distinct from 'John Forbes (sobre a obra de René Laennec)'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'fis-arco-iris', s.id, 'curiosidade', 'O arco-íris é na verdade um círculo — e cada pessoa vê o seu próprio', 'Cada gota de chuva funciona como um pequeno prisma: a luz entra, reflete no fundo e sai separada em cores, num ângulo de cerca de 42 graus. As gotas que mandam essa luz para os seus olhos formam um círculo ao redor do ponto oposto ao sol. Do chão, o horizonte corta a metade de baixo. De um avião, dá para ver o círculo inteiro.', 'Num fim de tarde de sol, fique de costas para ele e borrife água com a mangueira à sua frente. Você vai criar um arco-íris — e quem estiver ao seu lado verá outro, formado por gotas diferentes.', 'Quando a luz do sol entra numa gota, ela se desvia, porque muda de velocidade ao passar do ar para a água. Cada cor se desvia um pouco diferente: o violeta mais, o vermelho menos. Dentro da gota, a luz reflete na parede de trás e sai de novo, desviando outra vez. O resultado é que a luz vermelha sai concentrada num ângulo de cerca de 42 graus em relação à direção oposta do sol, e o violeta perto de 40.

René Descartes explicou a geometria do arco em 1637, e Isaac Newton mostrou depois por que as cores se separam. Como o arco depende do ângulo entre o sol, a gota e o seu olho, ele não está num lugar fixo: se você anda, o arco “anda” junto, formado por outras gotas.

Às vezes aparece um segundo arco, mais fraco, por volta de 51 graus, com as cores invertidas. Ele vem de luz que refletiu duas vezes dentro das gotas. Entre os dois, o céu fica mais escuro, numa faixa chamada de banda de Alexandre.', 'Por isso não existe “pote de ouro no fim do arco-íris”: o arco não tem pé fixo. Quando você se aproxima, ele se afasta.', null, null, 'Capítulo 25.5 — Dispersão: o arco-íris e os prismas', 'fisica-do-dia', 1, 'rascunho'
from public.sources s where s.title = 'College Physics 2e' and s.author is not distinct from 'OpenStax'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'fis-noite-escura-olbers', s.id, 'pergunta', 'Se o universo tem bilhões de estrelas, por que a noite é escura? Edgar Allan Poe deu uma resposta antes dos cientistas', 'Num universo infinito, eterno e cheio de estrelas, qualquer direção do olhar acabaria encontrando uma estrela, e o céu noturno brilharia como a superfície do sol. É o paradoxo de Olbers. Em 1848, o escritor Edgar Allan Poe sugeriu que a luz das estrelas mais distantes ainda não teve tempo de chegar até nós.', 'Numa noite sem lua, longe das luzes da cidade, olhe para os espaços escuros entre as estrelas e lembre: essa escuridão é uma prova de que o universo teve um começo.', 'O problema foi discutido por vários astrônomos e ficou associado ao alemão Heinrich Olbers, que o descreveu em 1823. Se as estrelas se distribuem igualmente por um espaço infinito, as distantes parecem mais fracas, mas são muito mais numerosas, e as duas coisas se compensam. O céu deveria ser uniformemente brilhante.

No ensaio poético Eureka, Poe propôs que o fundo de estrelas invisíveis estaria tão longe que nenhum raio dele teria conseguido nos alcançar. Era uma intuição, não uma teoria científica, mas aponta para a solução aceita hoje.

O universo tem idade finita, cerca de 13,8 bilhões de anos. Por isso só vemos a luz de objetos dentro de uma certa distância. Além disso, o universo se expande, e a luz de galáxias muito distantes chega esticada para comprimentos de onda que nossos olhos não veem. O brilho que preencheria o céu existe: é a radiação cósmica de fundo, que chega em micro-ondas.', 'Parte do chiado de televisões analógicas antigas, fora do ar, vinha da radiação cósmica de fundo — o “brilho” da noite que nossos olhos não percebem.', 'Se pudéssemos enxergar em micro-ondas, o céu noturno pareceria escuro ou claro? Por quê?', 'Poderíamos compreender os vazios que nossos telescópios encontram em inúmeras direções supondo a distância do fundo invisível tão imensa que nenhum raio dele pôde ainda nos alcançar.', 'Eureka: um poema em prosa (1848)', 'fisica-do-dia', 2, 'rascunho'
from public.sources s where s.title = 'Eureka: A Prose Poem' and s.author is not distinct from 'Edgar Allan Poe'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'fis-choque-estatico', s.id, 'curiosidade', 'O choque da maçaneta pode ter milhares de volts — e não machuca porque quase não há corrente', 'Ao andar num tapete ou sair do carro, o atrito transfere elétrons entre seu corpo e as superfícies. Você fica carregado, às vezes com milhares de volts. Ao tocar um metal, a carga escapa de uma vez numa faísca. A tensão é alta, mas a quantidade de carga é minúscula, por isso o choque assusta e não fere.', 'Para evitar o choque, toque o metal primeiro com uma chave ou moeda na mão: a faísca salta da chave, não do seu dedo. Ao sair do carro, segure a parte metálica da porta enquanto põe o pé no chão.', 'Todo material tem cargas positivas e negativas. Quando dois materiais diferentes se esfregam, um tende a roubar elétrons do outro. Seu corpo, isolado do chão por um sapato de borracha, acumula essa carga. Ela só escapa quando você chega perto de algo condutor, como uma maçaneta, e a diferença de tensão é suficiente para fazer o ar conduzir por um instante.

Os choques são mais comuns em dias secos. A umidade do ar forma uma película finíssima de água nas superfícies, que ajuda a carga a escapar aos poucos. Por isso, em cidades de clima seco ou em ambientes com ar-condicionado, os choques aparecem mais.

O perigo real da estática está em ambientes com vapores inflamáveis. Em postos de combustível, recomenda-se não voltar para dentro do carro durante o abastecimento, porque, ao sair de novo, a pessoa pode estar carregada e produzir uma faísca perto do bocal. Na indústria eletrônica, a estática pode danificar chips, e técnicos usam pulseiras de aterramento.', 'O cabelo que arrepia ao tirar um gorro de lã num dia seco é o mesmo fenômeno: os fios ficam com cargas iguais e se repelem.', null, null, 'Capítulo 18.1 — Eletricidade estática e carga', 'fisica-do-dia', 3, 'rascunho'
from public.sources s where s.title = 'College Physics 2e' and s.author is not distinct from 'OpenStax'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'bra-corte-1808', s.id, 'curiosidade', 'O Brasil foi o único lugar onde uma colônia virou sede do império que a governava', 'Em 1808, fugindo da invasão de Napoleão a Portugal, a família real portuguesa e milhares de nobres e funcionários atravessaram o Atlântico e se instalaram no Rio de Janeiro. Em poucos anos, a cidade ganhou imprensa, banco, biblioteca e jardim botânico. Em 1815, o Brasil virou reino, ao lado de Portugal.', 'Se estiver no Rio, visite o Jardim Botânico ou a Biblioteca Nacional. Ambos nasceram da vinda da corte e ainda guardam marcas daquele momento.', 'Napoleão exigiu que Portugal fechasse seus portos aos ingleses. Pressionado pelos dois lados, o príncipe regente dom João decidiu, com apoio britânico, transferir a corte para o Brasil. A esquadra partiu de Lisboa no fim de novembro de 1807, enquanto as tropas francesas se aproximavam. O número de pessoas que embarcaram é discutido: as estimativas vão de alguns milhares a cerca de 15 mil.

Ainda em Salvador, em janeiro de 1808, dom João assinou a abertura dos portos às nações amigas, encerrando o monopólio comercial de Portugal. No Rio, criou o primeiro Banco do Brasil, a Imprensa Régia, a Real Biblioteca e escolas de medicina. A cidade cresceu rapidamente, e muitos moradores foram despejados para abrigar a nobreza.

Em 1815, o Brasil foi elevado a Reino Unido de Portugal, Brasil e Algarves. Quando dom João voltou a Lisboa, em 1821, deixou o filho Pedro, que proclamaria a independência no ano seguinte.', 'Diz-se que as casas requisitadas para a nobreza eram marcadas com as letras P.R., de Príncipe Regente — e o povo do Rio as lia como “Ponha-se na Rua”.', null, null, 'Carta Régia de abertura dos portos, 28 de janeiro de 1808', 'brasil-que-poucos-contam', 1, 'rascunho'
from public.sources s where s.title = 'Carta Régia de 28 de janeiro de 1808' and s.author is not distinct from 'Príncipe regente dom João'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'bra-lei-aurea', s.id, 'ideia', 'A Lei Áurea tinha só dois artigos — e o que ela não disse pesou por mais de um século', 'Em 13 de maio de 1888, a princesa Isabel assinou a lei que aboliu a escravidão no Brasil, o último país das Américas a fazê-lo. O texto declarava extinta a escravidão e revogava disposições contrárias. Não previa terra, indenização, escola ou trabalho para as pessoas libertadas.', 'Leia o texto completo da Lei Áurea no site do Planalto — leva menos de um minuto. Depois pense no que uma lei de transição justa precisaria ter incluído.', 'O Brasil recebeu cerca de 4,8 milhões de africanos escravizados, a maior quantidade entre todos os destinos do tráfico atlântico, segundo estimativas do banco de dados SlaveVoyages. A abolição veio depois de décadas de pressão: o fim do tráfico em 1850, a Lei do Ventre Livre em 1871, a dos Sexagenários em 1885, fugas em massa, quilombos e um forte movimento abolicionista, com nomes como Luís Gama, André Rebouças e José do Patrocínio.

A lei foi aprovada rapidamente e celebrada nas ruas. Mas, sem políticas para integrar os libertos, muitos ficaram sem terra, sem trabalho regular e sem acesso à educação. Ao mesmo tempo, o governo incentivou a imigração europeia, que ocupou boa parte das vagas nas lavouras e cidades.

Historiadores apontam essa abolição sem reparação como uma das raízes das desigualdades raciais brasileiras. Por isso, o movimento negro passou a valorizar o 20 de novembro, data da morte de Zumbi dos Palmares, como Dia da Consciência Negra, hoje feriado nacional.', 'André Rebouças, engenheiro negro e abolicionista, defendia uma “democracia rural” com divisão de terras para os libertos. A proposta nunca foi adotada.', null, 'É declarada extincta desde a data desta lei a escravidão no Brazil.', 'Lei nº 3.353, de 13 de maio de 1888, art. 1º', 'brasil-que-poucos-contam', 2, 'rascunho'
from public.sources s where s.title = 'Lei nº 3.353, de 13 de maio de 1888 (Lei Áurea)' and s.author is not distinct from 'Império do Brasil'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'bra-revolta-chibata', s.id, 'curiosidade', 'Em 1910, marinheiros tomaram os maiores navios de guerra do Brasil para acabar com as chibatadas — e venceram, por alguns dias', 'Mais de 20 anos depois da abolição, marinheiros, na maioria negros e pobres, ainda eram punidos com chibatadas. Em novembro de 1910, após um colega receber 250 golpes, eles se rebelaram na Baía de Guanabara, liderados por João Cândido, e apontaram os canhões para o Rio. O Congresso aprovou o fim dos castigos e a anistia.', 'Ouça a canção “O mestre-sala dos mares”, de João Bosco e Aldir Blanc, feita em homenagem a João Cândido. Depois procure a história real por trás dos versos.', 'O Brasil tinha acabado de comprar dois dos encouraçados mais modernos do mundo, o Minas Geraes e o São Paulo. Mas a disciplina a bordo seguia práticas da época da escravidão. Na noite de 22 de novembro de 1910, o marinheiro Marcelino Rodrigues Menezes foi açoitado diante da tripulação. Os marinheiros, que já planejavam o movimento, tomaram os navios e enviaram um ultimato ao governo.

João Cândido Felisberto, marinheiro experiente, comandou a esquadra rebelde com habilidade, manobrando os navios na baía. Depois de quatro dias, o Congresso aprovou a anistia, e os rebeldes entregaram os navios. Mas logo o governo usou outra revolta como pretexto para prender e expulsar marinheiros. Vários morreram numa cela na Ilha das Cobras, e outros foram mandados para trabalhos forçados na Amazônia.

João Cândido sobreviveu, foi expulso da Marinha e viveu como vendedor de peixes. Morreu pobre em 1969. Em 2008, uma lei lhe concedeu anistia póstuma.', 'A imprensa da época o chamou de Almirante Negro. A expressão, usada como provocação, acabou virando símbolo de resistência.', null, null, 'Lei nº 11.756, de 23 de julho de 2008', 'brasil-que-poucos-contam', 3, 'rascunho'
from public.sources s where s.title = 'Lei nº 11.756, de 23 de julho de 2008 (anistia a João Cândido)' and s.author is not distinct from 'Planalto — Presidência da República'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'psi-ilusao-transparencia', s.id, 'ideia', 'Seu nervosismo aparece bem menos do que você imagina — é a ilusão de transparência', 'Num estudo de 1998, pessoas contavam mentiras ou bebiam algo ruim tentando manter a cara neutra. Depois estimavam quantos observadores perceberiam. Elas acharam que seriam descobertas com muito mais frequência do que de fato foram. Sentimos nossas emoções tão fortemente que achamos que estão escritas no rosto.', 'Antes de falar em público, lembre-se: a plateia não vê o que você sente por dentro. Em estudos, só saber disso já ajudou oradores a ficarem mais calmos e a se saírem melhor.', 'Thomas Gilovich, Kenneth Savitsky e Victoria Medvec, da Universidade Cornell, chamaram o fenômeno de ilusão de transparência. Em vários experimentos, as pessoas superestimaram o quanto os outros conseguiam ler seus estados internos: mentira, nojo, alarme diante de uma emergência simulada.

A explicação é que temos acesso direto às nossas sensações — coração acelerado, mãos suadas, voz que parece tremer — e usamos isso como referência para imaginar o que os outros percebem. Mas os observadores só veem sinais externos, muito mais sutis.

Em 2003, Savitsky e Gilovich testaram a ideia com quem precisava falar em público. Os oradores que ouviram uma explicação sobre a ilusão de transparência antes de falar ficaram menos ansiosos, e suas falas foram avaliadas como melhores do que as dos outros grupos. Saber que o nervosismo não aparece tanto reduziu a espiral de preocupação.', 'Depois de uma entrevista de emprego em que você se sentiu um desastre, é comum o entrevistador comentar que você parecia tranquilo — e ele não está sendo gentil.', null, null, 'Journal of Personality and Social Psychology, 75(2), 1998', 'como-erramos-sobre-os-outros', 1, 'rascunho'
from public.sources s where s.title = 'The illusion of transparency: Biased assessments of others'' ability to read one''s emotional states' and s.author is not distinct from 'Thomas Gilovich, Kenneth Savitsky e Victoria Medvec'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'psi-ponto-cego-vies', s.id, 'ideia', 'Quase todo mundo acha que é menos enviesado que a média — e esse é mais um viés', 'Num estudo de 2002, estudantes de Stanford leram descrições de vieses, como favorecer o próprio grupo ou se dar crédito por sucessos e culpar a sorte pelos fracassos. Avaliaram que os colegas eram bem mais suscetíveis a eles do que eles próprios. Os pesquisadores chamaram isso de ponto cego do viés.', 'Quando perceber que está pensando “ele só diz isso porque é interessado”, pergunte também: e quais interesses meus podem estar moldando o que eu penso?', 'Emily Pronin, Daniel Lin e Lee Ross apresentaram aos participantes uma lista de vieses conhecidos da psicologia. Para cada um, perguntaram o quanto o estudante médio da universidade e o próprio participante eram influenciados. Os participantes se viram, sistematicamente, como menos enviesados que os outros.

A explicação dos autores é que julgamos os outros pelo comportamento, mas julgamos a nós mesmos pela introspecção. Quando olhamos para dentro, não sentimos o viés funcionando — ele opera de forma inconsciente. Então concluímos que fomos objetivos. Já o comportamento dos outros, visto de fora, parece mais fácil de explicar por interesses ou preconceitos.

O ponto cego aparece em discussões políticas: cada lado acha que o outro é movido por ideologia, enquanto ele próprio apenas vê os fatos. Pesquisas posteriores mostraram que até pessoas inteligentes e bem informadas têm o mesmo ponto cego — às vezes até maior.', 'Um torcedor jura que o pênalti contra seu time foi roubado e o a favor foi claríssimo. Ele sente que está vendo o lance com objetividade.', null, null, 'Personality and Social Psychology Bulletin, 28(3), 2002', 'como-erramos-sobre-os-outros', 2, 'rascunho'
from public.sources s where s.title = 'The Bias Blind Spot: Perceptions of Bias in Self Versus Others' and s.author is not distinct from 'Emily Pronin, Daniel Lin e Lee Ross'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'psi-falso-consenso', s.id, 'curiosidade', 'Estudantes que aceitaram andar pelo campus com uma placa de propaganda acharam que a maioria aceitaria também — e os que recusaram acharam o contrário', 'Em 1977, pesquisadores pediram a estudantes que passeassem pela universidade carregando uma placa com os dizeres “Coma no Joe''s”. Os que concordaram estimaram que a maioria dos colegas também concordaria. Os que recusaram estimaram que a maioria recusaria. Cada grupo achou que seu jeito de agir era o normal.', 'Antes de dizer “todo mundo pensa assim”, faça uma pergunta real a pessoas diferentes de você. Uma pequena enquete costuma revelar que sua opinião é menos universal do que parece.', 'Lee Ross, David Greene e Pamela House chamaram o fenômeno de efeito do falso consenso: a tendência de achar que nossas escolhas, opiniões e hábitos são mais comuns do que realmente são. Além do experimento da placa, eles aplicaram questionários sobre várias preferências e encontraram o mesmo padrão.

As pessoas também julgaram de forma mais extrema quem fazia a escolha oposta: se a maioria agiria como eu, quem age diferente deve ter algo de peculiar. Isso alimenta mal-entendidos e conflitos.

Várias causas contribuem. Convivemos mais com pessoas parecidas conosco, o que distorce nossa amostra do mundo. Queremos acreditar que nossas escolhas são razoáveis, e a ideia de que outros concordam ajuda nisso. E, ao pensar numa situação, imaginamos as circunstâncias do nosso jeito, sem perceber que outros podem interpretá-la de outra forma. As redes sociais, que mostram sobretudo quem pensa como nós, tendem a ampliar o efeito.', 'Quem nunca bebe refrigerante costuma se surpreender ao ver os dados de consumo no Brasil — e quem bebe todo dia acha estranho que alguém não beba.', null, null, 'Journal of Experimental Social Psychology, 13(3), 1977', 'como-erramos-sobre-os-outros', 3, 'rascunho'
from public.sources s where s.title = 'The “false consensus effect”: An egocentric bias in social perception and attribution processes' and s.author is not distinct from 'Lee Ross, David Greene e Pamela House'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'ceu-eclipse-sobral', s.id, 'curiosidade', 'A teoria de Einstein foi confirmada em parte no interior do Ceará, durante um eclipse em 1919', 'A relatividade geral previa que a gravidade do sol desvia a luz das estrelas que passam perto dele. Só dava para medir durante um eclipse total. Em 29 de maio de 1919, expedições britânicas fotografaram o céu em Sobral, no Ceará, e na ilha de Príncipe, na África. O desvio batia com a previsão de Einstein.', 'Se estiver no Ceará, visite o Museu do Eclipse, em Sobral. E nunca olhe para o sol diretamente, nem durante eclipses parciais — use óculos próprios certificados.', 'Pela física de Newton, a luz poderia ser desviada pela gravidade, mas pouco. A teoria de Einstein, de 1915, previa um desvio duas vezes maior, de cerca de 1,75 segundo de arco para uma estrela vista na beirada do sol. Medir isso exigia fotografar estrelas próximas ao sol, possíveis de ver só quando a lua o cobre por completo, e comparar com fotos das mesmas estrelas à noite, meses depois.

A Royal Society e a Royal Astronomical Society enviaram duas equipes. Em Príncipe, com Arthur Eddington, as nuvens atrapalharam. Em Sobral, Andrew Crommelin e Charles Davidson conseguiram boas fotos com um telescópio menor, que deram resultados próximos à previsão de Einstein.

O anúncio, em novembro de 1919, tornou Einstein famoso no mundo inteiro. Historiadores discutem até hoje a precisão dos dados, mas medições posteriores confirmaram a relatividade com folga. Ao visitar o Brasil em 1925, segundo relatos da época, Einstein disse que a questão concebida por sua mente tinha sido respondida pelo céu luminoso do Brasil.', 'Hoje, o desvio da luz pela gravidade é usado como “lente” natural: galáxias massivas ampliam a imagem de objetos mais distantes atrás delas, ajudando astrônomos a enxergá-los.', null, null, 'Philosophical Transactions of the Royal Society A, 220, 1920', 'ceu-historico', 1, 'rascunho'
from public.sources s where s.title = 'A determination of the deflection of light by the sun''s gravitational field, from observations made at the total eclipse of May 29, 1919' and s.author is not distinct from 'Frank Dyson, Arthur Eddington e Charles Davidson'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'ceu-plutao-rebaixado', s.id, 'curiosidade', 'Plutão foi descoberto por um jovem de 24 anos, batizado por uma menina de 11 — e “rebaixado” por uma votação', 'Clyde Tombaugh, um rapaz do interior dos Estados Unidos sem diploma universitário, encontrou Plutão em 1930 comparando fotos do céu. O nome foi sugerido por Venetia Burney, uma menina inglesa. Em 2006, astrônomos reunidos em Praga votaram uma definição de planeta, e Plutão passou a ser um planeta-anão.', 'Use o caso de Plutão para lembrar que classificações são ferramentas humanas. Quando uma categoria mudar — na ciência, no trabalho ou na lei —, pergunte qual critério novo foi adotado e por quê.', 'Tombaugh foi contratado pelo Observatório Lowell, no Arizona, para procurar um planeta além de Netuno. Ele usava um aparelho que alternava rapidamente duas fotos da mesma região do céu tiradas em noites diferentes: estrelas ficavam paradas, mas um objeto do Sistema Solar “pulava”. Em fevereiro de 1930, achou o ponto que procurava.

Com o tempo, os astrônomos perceberam que Plutão era bem menor que a Lua e que havia muitos objetos parecidos na região além de Netuno, o Cinturão de Kuiper. Em 2005, foi descoberto Éris, de tamanho semelhante. Ou havia dezenas de novos planetas, ou era preciso uma definição.

Em agosto de 2006, a União Astronômica Internacional decidiu que um planeta precisa orbitar o sol, ser quase esférico e ter “limpado” sua órbita de outros objetos. Plutão falhou no último critério. Em 2015, a sonda New Horizons passou por ele, revelando montanhas de gelo e uma grande planície em forma de coração. A bordo, levava parte das cinzas de Tombaugh.', 'Alguns cientistas planetários continuam defendendo que Plutão é um planeta, já que tem atmosfera, geologia ativa e luas. A discussão mostra que definições científicas também são debatidas.', null, null, 'Pluto — NASA Science', 'ceu-historico', 2, 'rascunho'
from public.sources s where s.title = 'Pluto' and s.author is not distinct from 'NASA Science'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'ceu-halley-1910', s.id, 'curiosidade', 'Em 1910, a Terra passou pela cauda do cometa Halley — e vendedores lucraram com “pílulas anticometa”', 'Astrônomos detectaram na cauda do Halley um gás tóxico, o cianogênio. Quando se anunciou que a Terra atravessaria a cauda em maio de 1910, jornais publicaram previsões alarmistas. Houve quem vedasse janelas e comprasse máscaras e pílulas milagrosas. Nada aconteceu: o gás estava diluído demais para fazer qualquer efeito.', 'Quando uma notícia científica assustadora viralizar, procure a quantidade envolvida. “Existe gás tóxico” e “existe gás tóxico numa concentração que faz mal” são afirmações muito diferentes.', 'O cometa leva o nome de Edmond Halley, que em 1705 calculou que os cometas de 1531, 1607 e 1682 eram o mesmo objeto, retornando a cada cerca de 76 anos. Previu a volta para 1758. Ele morreu antes, mas o cometa reapareceu como previsto, uma das grandes confirmações da física de Newton.

Em 1910, novas técnicas permitiram analisar a luz da cauda e identificaram cianogênio. O astrônomo francês Camille Flammarion especulou que o gás poderia impregnar a atmosfera. A imprensa ampliou o medo. Em vários países, comerciantes venderam pílulas, guarda-chuvas e máscaras “anticometa”. Na prática, a cauda de um cometa é tão rarefeita que a passagem não teve nenhum efeito mensurável.

O escritor Mark Twain nasceu em 1835, ano de uma passagem do Halley, e disse que esperava ir embora com ele. Morreu em abril de 1910, um dia depois de o cometa atingir o ponto mais próximo do sol. A próxima passagem será em 2061.', 'Cada vez que um asteroide passa “perto” da Terra, manchetes repetem o padrão de 1910. Em geral, “perto”, em termos astronômicos, significa milhões de quilômetros.', null, null, '1P/Halley — NASA Science', 'ceu-historico', 3, 'rascunho'
from public.sources s where s.title = '1P/Halley' and s.author is not distinct from 'NASA Science'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'din-regra-72', s.id, 'ideia', 'Divida 72 pela taxa de juros e você descobre em quantos anos o dinheiro dobra — ou a dívida', 'A regra dos 72 é um atalho mental. Com 6% ao ano, o dinheiro dobra em cerca de 12 anos. Com 12% ao ano, em cerca de 6. Vale também para dívidas e inflação: uma dívida a 8% ao mês dobra em uns 9 meses. A regra já aparece num livro de matemática italiano de 1494.', 'Pegue a taxa do seu investimento e a da dívida mais cara que você tem. Aplique a regra dos 72 nas duas. A diferença entre os prazos costuma deixar claro o que pagar primeiro.', 'Juros compostos crescem de forma exponencial: a cada período, os juros incidem sobre o valor já acumulado. Calcular exatamente quando um valor dobra exige logaritmos. A regra dos 72 dá uma boa aproximação para taxas entre cerca de 2% e 20% por período. O número 72 é usado porque é próximo do valor exato e tem muitos divisores: 2, 3, 4, 6, 8, 9, 12.

O matemático Luca Pacioli mencionou a regra em sua Summa de arithmetica, de 1494, sem explicá-la, o que sugere que ela já era conhecida por comerciantes.

A mesma conta mostra o efeito da inflação. Com inflação de 4% ao ano, os preços dobram em cerca de 18 anos — ou seja, o dinheiro parado perde metade do poder de compra nesse período. E mostra o perigo de dívidas caras: no cheque especial ou no cartão, com juros mensais altos, a dívida pode dobrar em poucos meses. A regra funciona para qualquer período, desde que a taxa e o prazo estejam na mesma unidade.', 'Uma calculadora de juros compostos, como a da SEC americana no site Investor.gov, confirma: R$ 10 mil a 8% ao ano viram cerca de R$ 20 mil em 9 anos, como a regra prevê.', null, null, 'Compound Interest Calculator — Investor.gov', 'contas-rapidas', 1, 'rascunho'
from public.sources s where s.title = 'Compound Interest Calculator' and s.author is not distinct from 'Investor.gov (SEC)'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'din-calculadora-cidadao', s.id, 'ideia', 'O Banco Central tem uma calculadora gratuita que mostra quanto um valor antigo vale hoje', 'Quanto seria hoje o salário que seus pais ganhavam em 1995? Ou o preço de um carro de 2010? A Calculadora do Cidadão, do Banco Central, corrige valores pela inflação e calcula juros de financiamentos e aplicações. É uma das ferramentas mais úteis e menos conhecidas para decisões de dinheiro.', 'Use a calculadora para corrigir pela inflação o valor do seu aluguel ou salário de cinco anos atrás. Se o seu salário não acompanhou, você ganha menos hoje, mesmo que o número tenha subido.', 'A Calculadora do Cidadão permite corrigir valores por vários índices, como o IPCA, que mede a inflação oficial, o IGP-M, usado em muitos contratos de aluguel, e a taxa Selic. Basta informar o valor, a data inicial e a final.

Isso ajuda a evitar a ilusão monetária, a tendência de pensar em valores nominais em vez de reais. Um aumento de 5% parece bom, mas, se a inflação do período foi de 6%, o poder de compra caiu. Da mesma forma, um imóvel comprado por R$ 200 mil e vendido anos depois por R$ 300 mil pode ter dado prejuízo real, dependendo da inflação.

A ferramenta também simula financiamentos com prestações fixas: informando o valor, o número de parcelas e a prestação, ela calcula a taxa de juros embutida. É uma forma rápida de descobrir quanto de juros uma loja está cobrando numa compra parcelada.', 'Ao renovar um aluguel, use a calculadora para conferir se o reajuste pedido corresponde ao índice previsto no contrato.', null, null, 'Calculadora do Cidadão — Banco Central do Brasil', 'contas-rapidas', 2, 'rascunho'
from public.sources s where s.title = 'Calculadora do Cidadão' and s.author is not distinct from 'Banco Central do Brasil'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'din-sem-juros-desconto', s.id, 'ideia', '“Dez vezes sem juros” às vezes tem juros: se a loja dá desconto à vista, eles estão embutidos na parcela', 'Desde 2017, a lei permite que lojas cobrem preços diferentes conforme a forma de pagamento. Se um produto custa R$ 1.000 em 10 vezes “sem juros” ou R$ 900 à vista, as parcelas embutem juros de cerca de 2% ao mês — algo como 26% ao ano. Perguntar pelo desconto à vista é uma das negociações mais fáceis que existem.', 'Antes de parcelar, pergunte: “e à vista, qual o preço?”. Se houver desconto, compare com o que seu dinheiro renderia aplicado durante os meses das parcelas.', 'A Lei 13.455, de 2017, autorizou a diferenciação de preços em função do prazo ou do meio de pagamento. Antes, havia entendimento de que cobrar mais no cartão era abusivo, e muitas lojas embutiam o custo das taxas e do parcelamento no preço de todos.

O raciocínio financeiro é simples. Se você pode pagar R$ 900 hoje ou dez parcelas de R$ 100, a pergunta é: qual taxa de juros faz dez parcelas de R$ 100 valerem R$ 900 hoje? A resposta é perto de 2% ao mês. Se seu dinheiro rende menos que isso numa aplicação, pagar à vista é melhor. Se rende mais, parcelar pode compensar.

Quando não há desconto à vista, o parcelamento sem juros de verdade costuma ser vantajoso para quem tem disciplina: o dinheiro fica aplicado rendendo enquanto as parcelas são pagas. O risco está em acumular muitas parcelas e perder o controle do orçamento dos meses seguintes.', 'Uma geladeira anunciada em 12 vezes de R$ 250 (R$ 3.000) que sai por R$ 2.640 à vista tem, embutidos nas parcelas, juros próximos de 2% ao mês.', null, null, 'Lei nº 13.455, de 26 de junho de 2017', 'contas-rapidas', 3, 'rascunho'
from public.sources s where s.title = 'Lei nº 13.455, de 26 de junho de 2017' and s.author is not distinct from 'Planalto — Presidência da República'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'car-cinto-tres-pontos', s.id, 'curiosidade', 'A Volvo patenteou o cinto de segurança de três pontos em 1959 — e liberou a invenção para todas as montadoras', 'O engenheiro sueco Nils Bohlin, que antes projetava assentos ejetáveis para aviões, criou o cinto que cruza o peito e o quadril, preso num ponto baixo ao lado do banco. A Volvo registrou a patente, mas permitiu que qualquer fabricante a usasse. A própria empresa estima que o cinto já salvou mais de um milhão de vidas.', 'Use o cinto também no banco de trás, mesmo em trajetos curtos. Num choque, quem está atrás sem cinto é projetado para a frente com uma força várias vezes maior que o próprio peso — e pode atingir quem está na frente.', 'Os cintos antigos prendiam só o quadril, como os de avião, e em batidas fortes podiam causar lesões graves no abdômen e na coluna. Bohlin desenhou um sistema em forma de V, com uma faixa diagonal sobre o peito e outra sobre o quadril, que distribui a força da desaceleração pelas partes mais fortes do corpo: ossos da bacia e do tórax.

O cinto também precisava ser fácil de usar com uma só mão, ou as pessoas não o colocariam. A Volvo instalou o modelo em seus carros a partir de 1959 e, em vez de cobrar licenças, abriu a patente para outras empresas, considerando que se tratava de uma questão de segurança pública.

No Brasil, o Código de Trânsito de 1997 tornou o uso obrigatório para todos os ocupantes, em todas as vias. Estudos de segurança viária indicam que o cinto reduz de forma importante o risco de morte em colisões, especialmente para quem está nos bancos da frente.', 'Em batidas a apenas 50 km/h, um passageiro de 70 kg sem cinto pode ser lançado contra o painel ou o banco da frente com uma força equivalente a várias toneladas.', null, null, 'US Patent 3,043,625 (1962)', 'carro-moderno', 1, 'rascunho'
from public.sources s where s.title = 'Safety belt — US Patent 3,043,625' and s.author is not distinct from 'Nils Bohlin'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'car-airbag', s.id, 'curiosidade', 'O airbag infla em poucas dezenas de milissegundos — mais rápido que um piscar de olhos — e já começa a murchar em seguida', 'Sensores detectam uma desaceleração brusca e disparam uma pequena carga química que produz gás e enche a bolsa quase instantaneamente. Ela amortece o impacto e logo esvazia por furos laterais, para não sufocar nem prender o ocupante. No Brasil, o airbag frontal é obrigatório em todos os carros novos desde 2014.', 'Mantenha pelo menos 25 centímetros entre o peito e o volante e nunca leve crianças no banco da frente. O airbag infla com tanta força que pode ferir quem está perto demais.', 'O airbag é chamado de sistema suplementar de retenção, porque foi feito para funcionar junto com o cinto, não no lugar dele. Num choque frontal, o cinto segura o corpo, e a bolsa protege a cabeça e o peito de bater no volante ou no painel.

Quando os sensores identificam uma colisão acima de certa intensidade, um ignitor aciona um propelente químico. A reação gera rapidamente um grande volume de gás, geralmente nitrogênio, que infla a bolsa de náilon. Todo o processo, da detecção à bolsa cheia, acontece em algumas dezenas de milésimos de segundo. O pó branco que aparece depois costuma ser amido ou talco usado para a bolsa não grudar dobrada.

A Lei 11.910, de 2009, determinou que airbags frontais para motorista e passageiro fossem obrigatórios em todos os veículos novos fabricados no Brasil, em etapas, até 2014. Carros modernos têm também airbags laterais e de cortina.', 'Uma criança no banco da frente pode ser gravemente ferida pela força do airbag mesmo numa batida leve — por isso a recomendação é que fique no banco de trás até os 10 anos.', null, null, 'Lei nº 11.910, de 18 de março de 2009', 'carro-moderno', 2, 'rascunho'
from public.sources s where s.title = 'Lei nº 11.910, de 18 de março de 2009' and s.author is not distinct from 'Planalto — Presidência da República'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'car-eletrico-arrancada', s.id, 'curiosidade', 'Carros elétricos arrancam tão rápido porque o motor entrega força máxima desde a rotação zero', 'Um motor a combustão precisa ganhar rotação para entregar sua força, e por isso usa câmbio com várias marchas. O motor elétrico tem torque máximo praticamente desde a partida e funciona bem numa faixa enorme de rotações. Por isso a maioria dos elétricos tem uma só marcha — e uma arrancada que impressiona.', 'Se dirigir um elétrico, acelere com suavidade no começo: a resposta é instantânea e pode surpreender. E use a frenagem regenerativa, que recupera energia ao tirar o pé do acelerador.', 'Num motor a combustão, a força nasce das explosões nos cilindros, e ela é pequena em baixas rotações. O câmbio multiplica essa força nas primeiras marchas e permite velocidade nas últimas. O motor elétrico funciona por campos magnéticos: assim que a corrente passa, ele gira com força total, sem precisar ganhar rotação.

Além disso, o elétrico desperdiça muito menos energia. Segundo o Departamento de Energia dos Estados Unidos, a maior parte da energia elétrica que chega à bateria vira movimento nas rodas, enquanto um motor a gasolina aproveita só uma fração da energia do combustível — o resto vira calor no motor e no escapamento.

As desvantagens estão em outros pontos: custo das baterias, tempo de recarga, autonomia em viagens longas e a infraestrutura de carregamento, ainda limitada em muitas regiões do Brasil. A origem da eletricidade também conta: num país com muita energia hidrelétrica e eólica, como o Brasil, o ganho ambiental tende a ser maior.', 'Muitos sedãs familiares elétricos chegam a 100 km/h em menos de 6 segundos, uma marca que antes era típica de carros esportivos a combustão.', null, null, 'How Do All-Electric Cars Work?', 'carro-moderno', 3, 'rascunho'
from public.sources s where s.title = 'How Do All-Electric Cars Work?' and s.author is not distinct from 'Alternative Fuels Data Center (Departamento de Energia dos EUA)'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'esto-zenao-naufragio', s.id, 'curiosidade', 'O estoicismo começou com um naufrágio: um comerciante perdeu sua carga e encontrou a filosofia numa livraria', 'Por volta de 300 a.C., Zenão de Cítio, mercador de púrpura, naufragou perto de Atenas. Na cidade, sentou-se numa banca de livros e começou a ler sobre Sócrates. Encantado, perguntou onde encontrar homens assim. O livreiro apontou o filósofo Crates, que passava: “Siga aquele homem”. Zenão diria depois que fez uma boa viagem quando naufragou.', 'Pense numa perda ou fracasso que, olhando hoje, abriu um caminho melhor. Use essa lembrança na próxima vez que algo der errado: o naufrágio de agora pode ser a livraria de amanhã.', 'Zenão nasceu em Cítio, na ilha de Chipre, e era comerciante. Segundo Diógenes Laércio, o navio que trazia sua carga de púrpura da Fenícia afundou perto do porto do Pireu. Ele chegou a Atenas com cerca de 30 anos e, numa livraria, leu as Memoráveis, de Xenofonte, sobre Sócrates.

Crates era um filósofo cínico, que pregava a vida simples e o desprezo pelas convenções. Zenão, tímido, tinha vergonha das atitudes provocativas dos cínicos. Para curá-lo, conta-se que Crates lhe deu uma panela de sopa de lentilhas para carregar pelas ruas e, quando viu Zenão tentando escondê-la, quebrou-a com o bastão. A sopa escorreu pelas pernas do discípulo, que fugiu, e Crates gritou que ele não tinha feito nada de mal.

Depois de estudar com vários mestres por cerca de 20 anos, Zenão passou a ensinar num pórtico pintado de Atenas, a Stoa Poikile. Daí vem o nome estoicismo: a filosofia do pórtico.', 'Diógenes Laércio registra versões diferentes da história — numa delas, nem houve naufrágio. Ainda assim, a frase de Zenão virou um lema estoico sobre transformar perdas.', null, 'Agora vejo que fiz uma viagem próspera quando naufraguei.', 'Vidas dos filósofos ilustres, livro VII', 'estoicos-no-dia-a-dia', 1, 'rascunho'
from public.sources s where s.title = 'Vidas e doutrinas dos filósofos ilustres' and s.author is not distinct from 'Diógenes Laércio'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'esto-seneca-ira', s.id, 'ideia', 'Sêneca escreveu um livro inteiro sobre a raiva — e o remédio principal que ele deu foi esperar', 'No tratado Sobre a ira, Sêneca descreve a raiva como uma loucura breve e diz que o maior remédio é a demora. Os primeiros impulsos são fortes, mas perdem força se a gente não age no calor do momento. Ele também recomendava revisar o dia toda noite, como um juiz gentil de si mesmo.', 'Quando sentir raiva, adie qualquer resposta — mensagem, e-mail, discussão — por pelo menos uma hora, ou até o dia seguinte. Escreva o que diria, mas não envie. Releia com calma depois.', 'Sêneca escreveu Sobre a ira para o irmão Novato, por volta dos anos 40 d.C. Ele argumenta que a raiva não é útil nem mesmo na guerra ou na justiça: ela é cega, desproporcional e muitas vezes atinge inocentes. Descreve os sinais físicos — rosto vermelho, olhos em chamas, voz alterada — como os de um louco.

Para os estoicos, a raiva nasce de um julgamento: alguém me fez mal e merece punição. Sêneca distingue o primeiro choque, involuntário, do consentimento que damos depois. O primeiro não controlamos; o segundo, sim. Daí a importância do tempo: a demora permite que o julgamento seja revisto antes que a raiva vire ação.

No terceiro livro, ele conta que, toda noite, depois que a luz era apagada, revisava o próprio dia: que mal evitei? Em que falhei? Onde posso melhorar? A prática, herdada do filósofo Séxtio, é parecida com os exames de consciência de várias tradições religiosas.', 'Muitos aplicativos de e-mail têm a opção de atrasar o envio por alguns segundos ou minutos. Usar esse recurso é uma versão moderna do conselho de Sêneca.', null, 'O maior remédio para a ira é a demora.', 'Sobre a ira, livro II', 'estoicos-no-dia-a-dia', 2, 'rascunho'
from public.sources s where s.title = 'Minor Dialogues (Of Anger)' and s.author is not distinct from 'Sêneca (trad. Aubrey Stewart)'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'esto-vista-de-cima', s.id, 'ideia', 'Marco Aurélio se imaginava olhando o mundo do alto — e astronautas relatam a mesma mudança de perspectiva', 'Nas Meditações, o imperador propõe um exercício: olhar de cima para as multidões, as festas, as viagens, os nascimentos e as mortes, e perceber como cada preocupação fica pequena nesse quadro. Quase 1.800 anos depois, astronautas que viram a Terra do espaço descreveram algo parecido, chamado de efeito de visão geral.', 'Quando um problema parecer enorme, feche os olhos e “suba”: veja a si mesmo na sala, depois a casa, o bairro, a cidade, o país, a Terra. Depois volte e pergunte qual o tamanho real daquilo.', 'Os estoicos praticavam exercícios de imaginação para mudar a forma de ver os problemas. Um deles, chamado pelos estudiosos de “visão de cima”, aparece em vários trechos de Marco Aurélio. Ele se imagina observando os rebanhos humanos, os exércitos, as cidades inteiras, e lembra que tudo isso é passageiro e pequeno diante da imensidão do tempo e do cosmos.

O objetivo não era desprezar a vida, mas colocar as coisas em proporção. Ofensas, ambições e medos perdem parte do peso quando vistos de longe. Ao mesmo tempo, o exercício reforçava a ideia estoica de que todos os seres humanos fazem parte de uma mesma comunidade.

Em 1987, o escritor Frank White reuniu relatos de astronautas e chamou de efeito de visão geral a mudança de perspectiva que muitos sentiram ao ver a Terra inteira: uma bolinha frágil, sem fronteiras visíveis. Vários disseram ter voltado com menos paciência para brigas mesquinhas e mais vontade de cuidar do planeta.', 'Pesquisas sobre o “distanciamento de si” mostram efeito semelhante: pensar num problema na terceira pessoa (“o que o João deveria fazer?”) ajuda a reduzir a emoção e a raciocinar melhor.', null, 'Olha do alto os incontáveis rebanhos dos homens, suas incontáveis cerimônias, suas viagens de todo tipo, em tempestade e em calmaria, e as diferenças entre os que nascem, convivem e morrem.', 'Meditações, IX, 30', 'estoicos-no-dia-a-dia', 3, 'rascunho'
from public.sources s where s.title = 'Meditações' and s.author is not distinct from 'Marco Aurélio'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'hab-monitorar-progresso', s.id, 'ideia', 'Anotar o progresso ajuda a chegar à meta — e ajuda ainda mais quando você registra no papel ou conta para alguém', 'Uma meta-análise de 2016 reuniu 138 estudos com quase 20 mil pessoas que tinham metas como perder peso, fazer exercício ou economizar. Quem foi incentivado a monitorar o próprio progresso teve mais sucesso. O efeito foi maior quando o registro era físico, escrito ou em aplicativo, e quando era compartilhado.', 'Escolha uma meta e marque num calendário de parede cada dia em que avançou. Não quebrar a sequência de marcações vira um incentivo visível. Se quiser reforçar, mostre o calendário a alguém de confiança.', 'Benjamin Harkin, Thomas Webb e colegas analisaram experimentos em que um grupo era estimulado a acompanhar seu progresso e outro não. Em média, monitorar aumentou a chance de atingir a meta. O efeito apareceu em áreas variadas, de dieta a pressão arterial.

Dois detalhes chamaram a atenção. Primeiro, registrar fisicamente — anotar, fotografar, usar um aplicativo — funcionou melhor do que só pensar no progresso. Segundo, tornar o progresso público, mostrando a outras pessoas, aumentou o efeito.

Monitorar funciona porque revela a distância entre onde estamos e onde queremos chegar, o que ajuda a ajustar o esforço. Também combate um viés comum: tendemos a lembrar dos dias bons e esquecer os ruins, superestimando nosso progresso. O registro corrige a memória. A ressalva é que o monitoramento deve ser simples, ou vira mais uma tarefa abandonada.', 'Pessoas que anotam todos os gastos por um mês costumam se espantar com o total de pequenas despesas — e cortam algumas sem esforço, só por vê-las escritas.', null, null, 'Psychological Bulletin, 142(2), 2016', 'habitos-que-duram', 1, 'rascunho'
from public.sources s where s.title = 'Does monitoring goal progress promote goal attainment? A meta-analysis of the experimental evidence' and s.author is not distinct from 'Benjamin Harkin et al.'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'hab-ser-eleitor', s.id, 'ideia', 'Perguntar “quão importante é ser um eleitor?” levou mais gente às urnas do que “quão importante é votar?”', 'Num estudo de 2011 nos Estados Unidos, eleitores registrados responderam a uma pesquisa antes da eleição. Para metade, a pergunta usava o verbo (votar); para a outra metade, o substantivo (ser um eleitor). O segundo grupo compareceu mais às urnas, segundo os registros oficiais. Falar de identidade mobilizou mais do que falar de ação.', 'Troque “eu preciso correr” por “eu sou alguém que corre” e “tenho que ler” por “sou um leitor”. Pequenas mudanças de frase ajudam a ligar o hábito a quem você quer ser.', 'Christopher Bryan, Gregory Walton, Todd Rogers e Carol Dweck partiram da ideia de que as pessoas querem ver a si mesmas de forma positiva. Ser “um eleitor” descreve uma identidade valorizada; “votar” é só uma ação. Ao enquadrar o voto como expressão de quem a pessoa é, a participação pode se tornar mais atraente.

Nos experimentos, feitos em eleições na Califórnia e em Nova Jersey, o comparecimento dos participantes foi verificado nos registros públicos. O grupo da versão com substantivo votou bem mais, com diferenças de mais de dez pontos percentuais. O mesmo grupo de pesquisadores também mostrou que pedir às pessoas que não fossem “trapaceiras”, em vez de pedir que não “trapaceassem”, reduziu trapaças num jogo.

As réplicas posteriores encontraram efeitos menores e mais variáveis, o que é comum em psicologia. Mas a ideia de associar hábitos à identidade aparece em muitos programas de mudança de comportamento.', 'Quem para de fumar e diz “eu não fumo” costuma resistir melhor às ofertas de cigarro do que quem diz “estou tentando parar”.', null, null, 'PNAS, 108(31), 2011', 'habitos-que-duram', 2, 'rascunho'
from public.sources s where s.title = 'Motivating voter turnout by invoking the self' and s.author is not distinct from 'Christopher Bryan, Gregory Walton, Todd Rogers e Carol Dweck'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'hab-contrato-compromisso', s.id, 'curiosidade', 'Fumantes que apostaram o próprio dinheiro em parar de fumar tiveram mais sucesso — e quem perdia doava o valor', 'Nas Filipinas, um banco ofereceu a fumantes uma conta especial: eles depositavam dinheiro por seis meses e, se um teste de urina comprovasse que tinham parado, recebiam tudo de volta. Se não, o dinheiro ia para caridade. Quem recebeu a oferta teve mais chance de estar sem fumar após seis meses e até num teste surpresa um ano depois.', 'Crie um compromisso com custo real: combine com um amigo que, se você não cumprir sua meta da semana, vai pagar um almoço para ele. O medo de perder costuma motivar mais do que a promessa de ganhar.', 'Xavier Giné, Dean Karlan e Jonathan Zinman testaram o programa CARES em Mindanao. Cerca de 11% dos fumantes convidados abriram a conta. Mesmo assim, o grupo que recebeu a oferta teve índices de abandono do cigarro alguns pontos percentuais maiores do que o grupo de comparação, tanto no teste de seis meses quanto no teste surpresa de doze meses.

A ideia vem da economia comportamental. Sabemos o que é melhor para nós no longo prazo, mas, no momento da tentação, preferimos o prazer imediato. Um contrato de compromisso amarra o nosso “eu do futuro”, criando um custo para ceder. É a mesma lógica de Ulisses, que pediu para ser amarrado ao mastro para ouvir as sereias sem se jogar ao mar.

Há sites e aplicativos que funcionam assim, permitindo apostar dinheiro em metas, com um juiz escolhido pela pessoa. O ponto delicado é a adesão: muitos fogem de se comprometer, justamente por saber que talvez não consigam.', 'Pagar a academia por um ano inteiro, em vez de mês a mês, é um contrato de compromisso disfarçado — embora estudos mostrem que muita gente paga e não vai.', null, null, 'American Economic Journal: Applied Economics, 2(4), 2010', 'habitos-que-duram', 3, 'rascunho'
from public.sources s where s.title = 'Put Your Money Where Your Butt Is: A Commitment Contract for Smoking Cessation' and s.author is not distinct from 'Xavier Giné, Dean Karlan e Jonathan Zinman'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'neg-primeira-oferta', s.id, 'ideia', 'Em negociações, quem faz a primeira oferta costuma sair ganhando — porque ela vira a âncora da conversa', 'Em experimentos de 2001, negociadores que fizeram a primeira proposta tenderam a fechar acordos mais favoráveis para si. A primeira oferta puxa toda a discussão para perto dela. A boa notícia: quem recebe a oferta pode neutralizar a âncora pensando no próprio alvo ou nas alternativas do outro lado.', 'Antes de negociar salário ou preço, pesquise valores de referência e faça você a primeira proposta, ambiciosa mas justificável. Se o outro lado ancorar primeiro, volte a atenção para os seus números antes de responder.', 'Adam Galinsky e Thomas Mussweiler fizeram simulações de compra e venda entre estudantes de administração. Em média, o lado que fazia a primeira oferta conseguia um preço final melhor. A oferta inicial funcionava como âncora: as contrapropostas e o acordo ficavam mais próximos dela do que seria de esperar.

Eles também testaram antídotos. Quando o negociador que recebia a primeira oferta era orientado a pensar no preço-alvo que queria alcançar, ou nas alternativas e limites do outro lado, a vantagem de quem ancorou diminuía ou desaparecia. Concentrar-se nos próprios objetivos protege contra a âncora alheia.

Há exceções. Se você não tem ideia do valor de mercado, ancorar primeiro pode sair caro: uma oferta baixa demais, num salário por exemplo, pode deixar dinheiro na mesa. Por isso a recomendação é ancorar quando se tem boa informação e deixar o outro falar primeiro quando não se tem.', 'Num brechó ou feira, o vendedor que diz o preço primeiro define o ponto de partida. Quem pergunta “quanto você pagaria?” está tentando fazer o cliente ancorar.', null, null, 'Journal of Personality and Social Psychology, 81(4), 2001', 'negociar-melhor', 1, 'rascunho'
from public.sources s where s.title = 'First offers as anchors: The role of perspective-taking and negotiator focus' and s.author is not distinct from 'Adam Galinsky e Thomas Mussweiler'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'neg-oferta-precisa', s.id, 'curiosidade', 'Pedir R$ 4.850 em vez de R$ 5.000 fez a contraproposta vir mais perto do valor pedido', 'Num estudo de 2013, pessoas negociaram itens como carros usados e joias. Quando a primeira oferta era um número preciso, a contraproposta do outro lado ficou mais próxima dela do que quando era um número redondo. Números precisos passam a impressão de que quem fez a oferta pesquisou e sabe o valor.', 'Ao pedir um preço ou salário, use um número específico baseado numa conta real — e esteja pronto para explicar de onde ele veio. A precisão só convence se for crível.', 'Malia Mason, Alice Lee, Elizabeth Wiley e Daniel Ames, da Universidade Columbia, fizeram experimentos com participantes que recebiam uma oferta inicial e propunham uma contraoferta. Ofertas redondas, como 2.000 dólares, geravam contrapropostas mais distantes. Ofertas precisas, como 1.865 ou 2.135, geravam ajustes menores.

Nas perguntas finais, os participantes avaliaram que quem fez ofertas precisas tinha mais conhecimento sobre o valor do item. Um número redondo parece um chute; um número específico sugere cálculo. Por isso as pessoas ficaram menos dispostas a fazer contrapropostas agressivas.

Os pesquisadores também analisaram dados reais de vendas de imóveis e encontraram padrão semelhante: casas anunciadas com preços precisos tenderam a ser vendidas mais perto do preço pedido. A técnica tem limites: em situações em que o outro lado sabe bem os valores de mercado, a precisão sem justificativa pode parecer manipulação.', 'Um orçamento de reforma de R$ 18.740, com itens detalhados, costuma ser negociado com menos desconto do que um de “uns R$ 20 mil”.', null, null, 'Journal of Experimental Social Psychology, 49(4), 2013', 'negociar-melhor', 2, 'rascunho'
from public.sources s where s.title = 'Precise offers are potent anchors: Conciliatory counteroffers and attributions of knowledge in negotiations' and s.author is not distinct from 'Malia Mason et al.'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'neg-batna', s.id, 'ideia', 'Seu poder numa negociação depende menos da conversa e mais do que você fará se ela falhar', 'Em 1981, pesquisadores do Projeto de Negociação de Harvard popularizaram uma sigla: BATNA, a melhor alternativa a um acordo negociado. Se você tem outra boa proposta de emprego, negocia o salário com calma. Se não tem nenhuma, qualquer oferta parece necessária. Fortalecer a alternativa é fortalecer a posição.', 'Antes de qualquer negociação importante, escreva: o que eu faço se não houver acordo? Depois tente melhorar essa alternativa — outra cotação, outra vaga, outro fornecedor — antes de sentar à mesa.', 'No livro Como chegar ao sim, Roger Fisher e William Ury propõem uma negociação baseada em interesses, não em posições. Em vez de discutir quem cede mais, as partes procuram entender o que cada uma realmente precisa e criar opções que atendam a ambas.

O conceito de BATNA ajuda a decidir quando aceitar e quando recusar. Um acordo só vale a pena se for melhor do que a sua melhor alternativa. Sem saber qual é essa alternativa, a pessoa corre dois riscos: aceitar algo pior do que poderia obter em outro lugar, ou recusar algo bom por orgulho.

Os autores também recomendam pensar na alternativa do outro lado. Se o comprador não tem outros fornecedores, sua posição é mais forte do que parece. Mas a negociação não precisa ser um cabo de guerra: entender as alternativas dos dois lados ajuda a encontrar o espaço em que um acordo faz sentido para ambos.', 'Quem vende o carro para uma concessionária sem ter pesquisado quanto conseguiria vendendo diretamente aceita a primeira oferta, porque não sabe qual é sua alternativa.', null, null, 'Getting to Yes (1981)', 'negociar-melhor', 3, 'rascunho'
from public.sources s where s.title = 'Getting to Yes: Negotiating Agreement Without Giving In' and s.author is not distinct from 'Roger Fisher e William Ury'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'lin-bilinguismo-demencia', s.id, 'curiosidade', 'Num estudo canadense, pacientes bilíngues apresentaram sintomas de demência cerca de quatro anos mais tarde', 'Pesquisadores de Toronto analisaram prontuários de 184 pacientes de uma clínica de memória. Os que tinham usado duas línguas ao longo da vida mostraram os primeiros sintomas de demência, em média, cerca de quatro anos depois dos monolíngues. A hipótese é que alternar línguas exercita o cérebro como uma academia.', 'Nunca é tarde para estudar outra língua. Mesmo que os benefícios contra a demência ainda sejam debatidos, aprender algo novo e desafiador é um dos melhores exercícios mentais disponíveis.', 'Ellen Bialystok, Fergus Craik e Morris Freedman compararam a idade em que os primeiros sintomas de demência apareceram. Os bilíngues tinham, em média, cerca de 75 anos; os monolíngues, cerca de 71. A diferença se manteve mesmo considerando escolaridade e outros fatores medidos.

A explicação proposta é a reserva cognitiva. Quem fala duas línguas precisa o tempo todo controlar qual usar e inibir a outra. Esse controle exercitaria redes cerebrais de atenção e funções executivas. Com isso, o cérebro conseguiria compensar os danos da doença por mais tempo antes que os sintomas aparecessem — o que não significa que a doença em si seja evitada.

Pesquisas posteriores tiveram resultados mistos: alguns estudos encontraram atrasos semelhantes; outros, nenhuma diferença. A discussão inclui fatores difíceis de controlar, como imigração, renda e cultura. O consenso atual é que o bilinguismo pode contribuir, mas não é uma vacina contra a demência.', 'Em famílias de imigrantes no Brasil, avós que alternam entre o italiano, o japonês ou o alemão e o português fazem esse exercício mental todos os dias.', null, null, 'Neuropsychologia, 45(2), 2007', 'lingua-molda-mente', 1, 'rascunho'
from public.sources s where s.title = 'Bilingualism as a protection against the onset of symptoms of dementia' and s.author is not distinct from 'Ellen Bialystok, Fergus Craik e Morris Freedman'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'lin-piraha-numeros', s.id, 'curiosidade', 'Os Pirahã, povo da Amazônia, não têm palavras para números exatos — e isso muda como lidam com quantidades', 'A língua pirahã, falada às margens do rio Maici, no Amazonas, tem palavras para “pouco” e “muito”, mas não para “um”, “dois” ou “dez”. Em testes de 2008, os Pirahã igualaram quantidades com facilidade quando os objetos estavam à vista. Mas, quando precisavam lembrar quantidades exatas, erravam com frequência acima de três.', 'Tente contar algo grande — como os degraus de uma escada longa — sem usar números, só com marcas mentais. Você vai perceber como os números são uma ferramenta inventada que nos ajuda a pensar.', 'O linguista Daniel Everett viveu por décadas com os Pirahã e descreveu sua língua, que tem poucos sons e uma gramática muito particular. Michael Frank, Everett, Evelina Fedorenko e Edward Gibson testaram como os Pirahã lidavam com quantidades.

Quando podiam ver uma fileira de carretéis e precisavam montar outra com a mesma quantidade de balões ao lado, acertavam mesmo com números grandes, usando correspondência um a um. Mas, quando os objetos eram escondidos ou a tarefa exigia lembrar a quantidade, o desempenho caía para quantidades maiores. Sem palavras para números exatos, era difícil guardar a informação na memória.

Os autores concluíram que os números funcionam como uma tecnologia cognitiva: uma invenção cultural que permite registrar e comparar quantidades exatas. Os Pirahã não são incapazes de aprender números; eles simplesmente não tinham essa ferramenta, assim como outras culturas não tinham escrita.', 'Pastores antigos contavam ovelhas com pedrinhas, uma para cada animal — exatamente a correspondência um a um que os Pirahã usam quando os objetos estão à vista.', null, null, 'Cognition, 108(3), 2008', 'lingua-molda-mente', 2, 'rascunho'
from public.sources s where s.title = 'Number as a cognitive technology: Evidence from Pirahã language and cognition' and s.author is not distinct from 'Michael Frank et al.'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'lin-azuis-russos', s.id, 'curiosidade', 'Falantes de russo, que têm duas palavras obrigatórias para azul, distinguem certos tons mais rápido', 'Em russo, não existe uma palavra geral para azul: há goluboy, o azul-claro, e siniy, o azul-escuro, tratados como cores diferentes. Num estudo de 2007, russos foram mais rápidos em distinguir dois azuis quando eles caíam em categorias diferentes. Falantes de inglês não mostraram essa vantagem.', 'Aprenda nomes de cores mais precisos — turquesa, petróleo, anil, cobalto — e repare em quantos tons novos você começa a perceber. Ter a palavra ajuda a ver a diferença.', 'Jonathan Winawer, Nathan Witthoft, Michael Frank e colegas mostraram aos participantes três quadrados azuis e pediram que indicassem, o mais rápido possível, qual dos dois de baixo era igual ao de cima. Quando um quadrado era goluboy e o outro siniy, os russos responderam mais depressa do que quando os dois estavam na mesma categoria.

Na tarefa com uma interferência verbal — memorizar uma sequência de números enquanto comparavam as cores —, a vantagem dos russos desapareceu. Já uma interferência espacial não teve o mesmo efeito. Isso sugere que a linguagem participa ativamente da percepção no momento da tarefa.

O estudo faz parte do debate sobre a hipótese de Sapir-Whorf, a ideia de que a língua influencia o pensamento. A versão forte, de que a língua determina o que conseguimos pensar, foi abandonada. Mas experimentos como este mostram efeitos sutis: as categorias da nossa língua podem acelerar ou dificultar certas distinções.', 'Pintores, designers e enólogos, que aprendem vocabulários especializados, costumam perceber diferenças que leigos não notam — em parte porque têm nomes para elas.', null, null, 'PNAS, 104(19), 2007', 'lingua-molda-mente', 3, 'rascunho'
from public.sources s where s.title = 'Russian blues reveal effects of language on color discrimination' and s.author is not distinct from 'Jonathan Winawer et al.'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'dia-qwerty', s.id, 'curiosidade', 'O teclado QWERTY foi desenhado para máquinas de escrever do século XIX — e sobreviveu a todas elas', 'Christopher Latham Sholes desenvolveu nos anos 1870 a máquina de escrever vendida pela Remington, e foi ajustando a ordem das teclas até chegar a algo próximo do QWERTY. A explicação popular diz que o objetivo era deixar os datilógrafos lentos para as hastes não travarem. A história real é mais complicada e ainda debatida.', 'Se você digita olhando para o teclado, reserve 10 minutos por dia para um curso gratuito de digitação com os dez dedos. Em algumas semanas, a velocidade e o conforto mudam muito.', 'As primeiras máquinas de Sholes tinham teclas em ordem alfabética. Com o uso, ele percebeu que certas combinações de letras frequentes, quando digitadas rápido, faziam as hastes metálicas colidirem e travarem. Separar alguns pares comuns ajudava a evitar isso. A patente de 1878 já mostra um arranjo muito parecido com o atual.

Os pesquisadores japoneses Koichi e Motoko Yasuoka argumentaram que telegrafistas, entre os primeiros grandes usuários das máquinas, influenciaram a disposição para facilitar a transcrição do código Morse. A versão de que o QWERTY foi feito para “deixar o datilógrafo lento” é considerada simplista.

Nos anos 1930, August Dvorak criou um teclado alternativo, supostamente muito mais rápido. Estudos posteriores encontraram vantagens pequenas, e o custo de reaprender manteve o QWERTY dominante. O caso virou exemplo, em economia, de como um padrão se perpetua porque todos já o usam, mesmo quando as razões originais desaparecem.', 'No teclado do celular, onde não há hastes para travar, seguimos usando QWERTY. É a força do hábito coletivo — e o motivo de a palavra “typewriter” caber toda na primeira linha do teclado.', null, null, 'US Patent 207,559 (1878)', 'por-que-e-assim', 1, 'rascunho'
from public.sources s where s.title = 'Improvement in type-writing machines — US Patent 207,559' and s.author is not distinct from 'Christopher Latham Sholes'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'dia-teclado-telefone', s.id, 'curiosidade', 'Por que o teclado do celular começa com 1 em cima e o da calculadora com 7? A Bell testou dezenas de opções', 'Calculadoras herdaram a disposição das máquinas de somar, com 7, 8 e 9 no alto. Quando a empresa americana Bell projetou os telefones de teclas, nos anos 1950, testou com voluntários vários arranjos — em círculo, em linhas, em escada. O formato com 1, 2 e 3 no alto foi o mais rápido e com menos erros.', 'Repare que, no teclado numérico do computador, o 7 está em cima, e no celular, o 1. Se você erra muito ao digitar números no computador, treinar o teclado numérico lateral pode economizar tempo.', 'Os telefones de disco exigiam girar uma roda para cada número. A Bell queria telefones de teclas, mais rápidos, e precisava escolher a disposição. Richard Deininger, psicólogo dos Laboratórios Bell, relatou em 1960 estudos com centenas de pessoas usando diferentes arranjos de dez teclas.

Os participantes discaram números com cada protótipo, e os pesquisadores mediram velocidade, erros e preferências. A disposição em três fileiras de três, com o zero embaixo, teve o melhor desempenho geral. A ordem de cima para baixo, começando pelo 1, pareceu mais natural para pessoas que leem da esquerda para a direita e de cima para baixo.

As calculadoras e máquinas de somar já usavam a outra ordem, que vinha de teclados mecânicos antigos. A Bell não seguiu esse padrão. O resultado é que convivemos até hoje com dois teclados numéricos invertidos, e os caixas eletrônicos seguiram o modelo do telefone.', 'O asterisco e o jogo da velha (#) foram adicionados ao teclado do telefone nos anos 1960 para funções especiais — e o # ganhou nova fama décadas depois nas redes sociais.', null, null, 'Bell System Technical Journal, 39(4), 1960', 'por-que-e-assim', 2, 'rascunho'
from public.sources s where s.title = 'Human Factors Engineering Studies of the Design and Use of Pushbutton Telephone Sets' and s.author is not distinct from 'Richard Deininger'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'dia-horario-verao', s.id, 'curiosidade', 'O Brasil acabou com o horário de verão em 2019 porque o pico de consumo de energia mudou de horário', 'O horário de verão foi criado para aproveitar a luz do fim do dia e reduzir o uso de energia no começo da noite, quando todos acendiam lâmpadas ao chegar em casa. Com o tempo, o maior consumo passou para a tarde, por causa do ar-condicionado. A economia ficou pequena, e o governo o extinguiu por decreto em 2019.', 'Independentemente do relógio oficial, seu corpo responde à luz. Tome sol pela manhã e reduza telas e luz forte à noite para manter o relógio biológico em ordem.', 'A ideia é antiga. Em 1784, Benjamin Franklin escreveu uma carta satírica sugerindo que os parisienses acordassem mais cedo para economizar velas. O horário de verão foi adotado de fato durante a Primeira Guerra Mundial, para poupar carvão. No Brasil, foi usado pela primeira vez em 1931 e, de forma regular, em boa parte dos anos desde 1985, nas regiões Sul, Sudeste e Centro-Oeste.

A mudança do padrão de consumo reduziu o benefício. Com eletrodomésticos mais eficientes e lâmpadas de LED, a iluminação passou a pesar menos, e o ar-condicionado deslocou o pico para o meio da tarde, quando o horário de verão não ajuda. O Ministério de Minas e Energia avaliou que a economia tinha se tornado pequena.

O Decreto 9.772, de 2019, encerrou a prática. Pesquisas sobre o sono também pesaram no debate: a mudança de uma hora atrapalha o relógio biológico de muita gente nos primeiros dias, com relatos de cansaço e aumento de acidentes.', 'Países perto da linha do Equador quase não usam horário de verão: lá, a duração do dia muda pouco ao longo do ano, e não há luz extra para aproveitar.', null, null, 'Decreto nº 9.772, de 25 de abril de 2019', 'por-que-e-assim', 3, 'rascunho'
from public.sources s where s.title = 'Decreto nº 9.772, de 25 de abril de 2019' and s.author is not distinct from 'Planalto — Presidência da República'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'filo-quarto-chines', s.id, 'pergunta', 'Um homem trancado numa sala responde perguntas em chinês seguindo um manual, sem entender nada — ele sabe chinês?', 'Em 1980, o filósofo John Searle propôs o “quarto chinês”: alguém que não sabe chinês recebe por uma fresta perguntas escritas e, consultando um enorme livro de regras, devolve respostas perfeitas. De fora, parece um falante nativo. Searle argumenta que computadores fazem o mesmo: manipulam símbolos, mas não entendem.', 'Na próxima conversa com um assistente de inteligência artificial, pergunte-se: o que significaria, de fato, ele “entender” o que diz? E como eu sei que outra pessoa entende?', 'Searle escreveu o argumento em resposta a pesquisadores que diziam que um computador com o programa certo teria, literalmente, uma mente. Ele imaginou a si mesmo no quarto: as regras dizem apenas que, ao ver tais rabiscos, deve devolver tais outros. Ele segue as instruções à risca e responde corretamente, mas para ele os símbolos não significam nada.

A conclusão de Searle é que sintaxe — a manipulação de símbolos por regras — não basta para semântica, o significado. Um programa, por mais sofisticado, só manipularia símbolos. Entender exigiria algo mais, ligado às propriedades do cérebro biológico.

As respostas foram muitas. A mais famosa, a “resposta do sistema”, diz que quem entende chinês não é o homem, mas o sistema inteiro: homem, livro e sala. Searle respondeu que o homem poderia decorar o livro e continuaria sem entender. Com o surgimento de modelos de linguagem que conversam com fluência, o debate voltou com força, e não há consenso.', 'Um estudante que decora respostas de prova sem entender a matéria pode tirar boa nota. O professor, de fora, não consegue distinguir — a menos que faça uma pergunta inesperada.', 'Se o quarto chinês respondesse bem a qualquer pergunta, inclusive sobre si mesmo, que tipo de prova te convenceria de que há (ou não há) compreensão ali dentro?', null, 'Behavioral and Brain Sciences, 3(3), 1980', 'experimentos-mentais', 1, 'rascunho'
from public.sources s where s.title = 'Minds, brains, and programs' and s.author is not distinct from 'John Searle'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'filo-dilema-bonde', s.id, 'ideia', 'Desviar um bonde para salvar cinco e matar um parece aceitável a muitos — empurrar alguém para o mesmo fim, quase ninguém aceita', 'Em 1967, a filósofa Philippa Foot imaginou um bonde desgovernado indo na direção de cinco pessoas. Você pode puxar uma alavanca e desviá-lo para um trilho onde há uma só. Depois, Judith Jarvis Thomson criou a variação da passarela: para parar o bonde, seria preciso empurrar um homem pesado. O resultado é o mesmo, mas a reação das pessoas muda radicalmente.', 'Quando uma decisão difícil envolver custos para alguém, pergunte não só “qual o resultado?”, mas também “como eu chego até ele?”. A forma como agimos importa para nossa intuição moral — e para os outros.', 'Foot usou o exemplo para discutir a doutrina do duplo efeito: a diferença entre causar um mal como meio para um fim e causar um mal como efeito colateral previsto. Na alavanca, a morte de uma pessoa é efeito colateral do desvio. Na passarela, a pessoa empurrada é usada como meio para parar o bonde.

Pesquisas com milhares de pessoas mostram um padrão estável: a maioria aceita puxar a alavanca e a maioria recusa empurrar o homem. Estudos de neuroimagem, como os de Joshua Greene, sugeriram que o caso pessoal, de contato físico, ativa mais regiões ligadas à emoção, enquanto o impessoal favorece o cálculo.

O dilema saiu da filosofia e entrou na tecnologia. O projeto Moral Machine, do MIT, coletou milhões de respostas de pessoas de mais de 200 países sobre como carros autônomos deveriam agir em acidentes inevitáveis, revelando diferenças culturais importantes.', 'Médicos enfrentam versões reais do problema: num pronto-socorro lotado, escolher quem atender primeiro é decidir onde estão os “trilhos” — mas segundo regras públicas de triagem, não por impulso.', null, null, 'The Problem of Abortion and the Doctrine of the Double Effect (1967)', 'experimentos-mentais', 2, 'rascunho'
from public.sources s where s.title = 'The Problem of Abortion and the Doctrine of the Double Effect' and s.author is not distinct from 'Philippa Foot'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'filo-maquina-experiencias', s.id, 'ideia', 'Você se ligaria a uma máquina que simula a vida perfeita para sempre? A maioria diz que não — e isso revela o que valorizamos', 'Em 1974, o filósofo Robert Nozick propôs: imagine uma máquina que, ligada ao seu cérebro, faz você viver qualquer experiência desejada — sucesso, amor, aventuras — com total realismo. Você não saberia que está nela. Se só o prazer importasse, todos aceitariam. Mas quase ninguém aceita.', 'Pense em uma atividade que você faz só pela sensação imediata — rolar redes sociais, por exemplo. Compare com algo que exige esforço, mas que você realmente quer ter feito. Onde está o seu tempo?', 'Nozick apresentou a máquina de experiências no livro Anarquia, Estado e Utopia como um argumento contra o hedonismo, a ideia de que o bem-estar consiste apenas em sensações agradáveis. Se recusamos a máquina, é porque valorizamos outras coisas.

Ele listou três. Queremos fazer certas coisas, e não só ter a experiência de fazê-las. Queremos ser um certo tipo de pessoa — corajosa, gentil, sábia —, e alguém boiando num tanque não é ninguém. E queremos contato com a realidade, com algo mais profundo do que uma simulação criada por outros.

O argumento tem críticas. O filósofo Felipe De Brigard inverteu a pergunta: se você descobrisse que já está na máquina, sairia para uma vida real mais difícil? Muitos dizem que não, o que sugere que parte da recusa vem do apego ao que já conhecemos. Ainda assim, o experimento continua sendo uma ferramenta poderosa para pensar sobre redes sociais, games e realidade virtual.', 'Um vídeo de alguém escalando uma montanha pode ser lindo, mas poucos alpinistas trocariam a escalada real, com frio e cansaço, pela experiência perfeita de assistir.', null, null, 'Anarchy, State, and Utopia (1974)', 'experimentos-mentais', 3, 'rascunho'
from public.sources s where s.title = 'Anarchy, State, and Utopia' and s.author is not distinct from 'Robert Nozick'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'fe-filho-prodigo', s.id, 'ideia', 'Na parábola do filho pródigo, o pai corre para abraçar o filho — e quem fica de fora da festa é o irmão que nunca saiu de casa', 'Jesus conta de um filho que pede a herança antecipada, gasta tudo e, passando fome, volta para casa ensaiando um pedido de desculpas. O pai o vê de longe, corre e o abraça antes do discurso terminar. O irmão mais velho, obediente, se recusa a entrar na festa. A história tem dois filhos perdidos.', 'Pense em alguém que errou com você e voltou. Você está agindo como o pai, que acolhe, ou como o irmão mais velho, que guarda a conta? Dê um passo, mesmo pequeno, na direção do perdão.', 'A parábola está no capítulo 15 do Evangelho de Lucas, junto com as da ovelha perdida e da moeda perdida. Pedir a herança com o pai vivo era, na cultura da época, quase como desejar sua morte. O filho mais novo gasta tudo numa terra distante e acaba cuidando de porcos, animais impuros para os judeus, desejando a comida deles.

O detalhe do pai correndo é marcante: um homem respeitável daquela época não correria em público. Ele interrompe o discurso do filho e manda trazer a melhor roupa, um anel e sandálias, sinais de que ele é recebido como filho, não como empregado.

O irmão mais velho reclama: sempre obedeceu e nunca ganhou uma festa. O pai responde que tudo o que tem é dele, mas era preciso celebrar o retorno do irmão. A história termina sem dizer se ele entrou. Muitos leitores veem aí o centro da parábola: o ressentimento de quem “faz tudo certo” também afasta da casa.', 'O pintor Rembrandt, no fim da vida, pintou O retorno do filho pródigo: as mãos do pai sobre as costas do filho ajoelhado, e o irmão mais velho de pé, observando à distância.', null, 'Quando ele ainda estava longe, o pai o viu, encheu-se de compaixão, correu, lançou-se ao seu pescoço e o beijou.', 'Lucas 15,20', 'parabolas-que-ensinam', 1, 'rascunho'
from public.sources s where s.title = 'Bíblia — Evangelho de Lucas' and s.author is not distinct from null
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'fe-parabola-talentos', s.id, 'ideia', 'A palavra “talento” como dom vem de uma parábola — e nela o erro do servo foi ter medo de arriscar', 'Um senhor viaja e confia moedas de grande valor, chamadas talentos, a três servos: cinco, dois e um. Os dois primeiros investem e dobram o valor. O terceiro, com medo, enterra o seu e devolve intacto. É justamente ele que é repreendido. Da parábola veio o sentido de talento como capacidade pessoal.', 'Escolha uma habilidade que você tem e anda “enterrada” por medo de errar ou de se expor. Faça esta semana um pequeno uso público dela: um texto, uma aula, uma ajuda a alguém.', 'A parábola está no Evangelho de Mateus, capítulo 25. Um talento era uma unidade de peso e de dinheiro muito alta, equivalente a muitos anos de salário de um trabalhador. Mesmo o servo que recebeu um só talento tinha uma fortuna nas mãos.

Os dois primeiros servos recebem a mesma resposta do senhor: “Muito bem, servo bom e fiel; foste fiel no pouco, sobre o muito te colocarei”. O terceiro explica que teve medo e escondeu o talento na terra. O senhor o chama de mau e preguiçoso e diz que ele poderia, ao menos, ter depositado o dinheiro com os banqueiros para render juros.

Na tradição cristã, a parábola fala da responsabilidade com os dons recebidos de Deus. Na Idade Média, o termo grego talanton passou a designar as aptidões de cada pessoa. A lição atravessa religiões e culturas: o medo de perder pode levar a não usar nada do que se tem.', 'Alguém que canta bem mas só canta no chuveiro, por medo de críticas, está enterrando seu talento — e o mundo fica sem ouvir essa voz.', null, 'Fiquei com medo e escondi o teu talento na terra. Aqui está o que te pertence.', 'Mateus 25,25', 'parabolas-que-ensinam', 2, 'rascunho'
from public.sources s where s.title = 'Bíblia — Evangelho de Mateus' and s.author is not distinct from null
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'fe-oferta-viuva', s.id, 'ideia', 'Duas moedinhas valeram mais do que as grandes doações dos ricos: a oferta da viúva pobre', 'No templo de Jerusalém, Jesus observa pessoas depositando ofertas. Muitos ricos colocam grandes quantias. Uma viúva pobre coloca duas pequenas moedas de cobre, as menores que existiam. Jesus diz aos discípulos que ela deu mais do que todos: eles deram do que sobrava; ela deu tudo o que tinha para viver.', 'Não espere ficar rico para ser generoso. Doe hoje algo proporcional ao que você tem — tempo, atenção, dinheiro — e repare que o valor do gesto não está no tamanho.', 'O episódio aparece no Evangelho de Marcos, capítulo 12, e em Lucas, capítulo 21. As moedas citadas eram leptos, as de menor valor em circulação na Judeia. Juntas, valiam uma fração mínima do salário de um dia de trabalho.

A cena vem logo depois de Jesus criticar escribas que gostavam de ser cumprimentados em público e de ocupar os primeiros lugares, mas exploravam viúvas. O contraste é proposital: a generosidade não se mede pelo valor absoluto, mas pelo quanto custa a quem dá.

Pesquisas sobre doação mostram algo parecido: em vários países, famílias de renda mais baixa doam, proporcionalmente à renda, tanto quanto ou mais do que famílias ricas. Tradições religiosas diferentes valorizam a mesma ideia. No judaísmo, a tsedacá é dever de todos, inclusive dos pobres; no islã, o zakat é uma porcentagem do que se tem, não um valor fixo.', 'Uma pessoa que trabalha a semana toda e passa a tarde de sábado ajudando numa campanha de doação de alimentos pode estar dando mais do que quem assina um cheque grande sem sentir falta.', null, 'Esta viúva pobre deu mais do que todos os outros. Eles deram do que lhes sobrava; ela, da sua pobreza, deu tudo o que tinha para viver.', 'Marcos 12,43-44', 'parabolas-que-ensinam', 3, 'rascunho'
from public.sources s where s.title = 'Bíblia — Evangelho de Marcos' and s.author is not distinct from null
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'psi-efeito-halo', s.id, 'ideia', 'Quando gostamos de alguém, até o sotaque dele parece mais bonito — o efeito halo', 'Num estudo de 1977, estudantes viram um professor com sotaque belga em duas versões: simpático ou frio. Quem viu a versão simpática achou mais agradáveis a aparência, os gestos e até o sotaque dele. E os estudantes negaram que a simpatia tivesse influenciado — alguns acharam que era o contrário.', 'Ao avaliar alguém — numa entrevista, numa compra, numa eleição —, separe as características e avalie cada uma por vez. Escrever notas separadas ajuda a evitar que uma qualidade contamine as outras.', 'O psicólogo Edward Thorndike deu nome ao fenômeno em 1920. Analisando avaliações que oficiais do exército faziam de soldados, percebeu que as notas de características diferentes — físico, inteligência, liderança, lealdade — andavam juntas demais. Uma boa impressão geral parecia iluminar todo o resto, como uma auréola.

Richard Nisbett e Timothy Wilson mostraram, décadas depois, que o efeito acontece sem percebermos. No experimento, o mesmo professor respondia a perguntas de forma calorosa ou rígida. A impressão geral mudou a avaliação de aspectos que não tinham nada a ver com o comportamento, como a aparência física. E os participantes estavam convictos de que seus julgamentos eram independentes.

O efeito halo aparece em toda parte: pessoas bonitas são vistas como mais competentes, marcas famosas parecem melhores em produtos novos, e um bom primeiro dia de trabalho colore as avaliações de meses. Também existe o efeito contrário, às vezes chamado de efeito chifre.', 'Um produto lançado por uma marca que você adora parece bom antes mesmo de você testá-lo — e um defeito nele tende a ser visto como exceção.', null, null, 'Journal of Personality and Social Psychology, 35(4), 1977', 'atalhos-da-percepcao', 1, 'rascunho'
from public.sources s where s.title = 'The halo effect: Evidence for unconscious alteration of judgments' and s.author is not distinct from 'Richard Nisbett e Timothy Wilson'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'psi-efeito-forer', s.id, 'curiosidade', 'Um professor deu a todos os alunos a mesma “análise de personalidade” — e eles a acharam incrivelmente precisa', 'Em 1948, o psicólogo Bertram Forer aplicou um teste de personalidade e, dias depois, entregou a cada aluno um perfil supostamente individual. Todos receberam o mesmo texto, montado com frases de livros de astrologia. Em média, os alunos deram nota acima de 4 numa escala de 0 a 5 para a precisão do perfil.', 'Ao ler um horóscopo ou resultado de teste online, pergunte: essa frase serviria para quase qualquer pessoa? Troque mentalmente o seu signo ou nome pelo de outro e veja se continua “acertando”.', 'O texto de Forer incluía frases como: você tem grande necessidade de que os outros gostem de você; às vezes é extrovertido e sociável, outras vezes introvertido e reservado; tem uma grande capacidade não aproveitada. Frases assim são vagas, positivas e aplicáveis a quase todos.

Os alunos avaliaram o perfil como muito preciso, sem perceber que era igual para todos. Quando Forer revelou o truque, a turma entendeu na prática como é fácil ser convencido. O psicólogo Paul Meehl depois chamou o fenômeno de efeito Barnum, em referência ao empresário de circo que prometia ter algo para todos.

O efeito ajuda a entender o sucesso de horóscopos, leituras de cartas e muitos testes de personalidade sem base científica. Ele é mais forte quando a descrição é positiva, quando a pessoa acredita que ela foi feita sob medida e quando vem de uma fonte percebida como autoridade.', 'Uma frase como “você é exigente consigo mesmo e às vezes duvida se tomou a decisão certa” parece pessoal — mas descreve praticamente qualquer adulto.', null, null, 'Journal of Abnormal and Social Psychology, 44(1), 1949', 'atalhos-da-percepcao', 2, 'rascunho'
from public.sources s where s.title = 'The fallacy of personal validation: A classroom demonstration of gullibility' and s.author is not distinct from 'Bertram Forer'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'psi-enquadramento-carne', s.id, 'curiosidade', 'Carne “75% magra” pareceu mais saborosa e menos gordurosa do que carne “com 25% de gordura” — e era a mesma', 'Num estudo de 1988, pessoas avaliaram carne moída descrita de dois jeitos: 75% magra ou 25% gordura. Antes de provar, a versão “magra” foi julgada melhor em qualidade, sabor e menos gordurosa. Depois de provar, a diferença diminuiu, mas continuou. A forma de apresentar a informação mudou a percepção.', 'Quando receber um número importante — chance de sucesso de um tratamento, rendimento de um investimento —, reformule-o pelo lado oposto: “90% de sobrevivência” também é “10% de mortalidade”. Decida olhando os dois.', 'Irwin Levin e Gary Gaeth estudaram o efeito de enquadramento de atributos: a mesma característica descrita pelo lado positivo ou negativo. Rótulos positivos ativam associações positivas, que colorem toda a avaliação. Provar a carne trouxe informação real e reduziu o efeito, mas não o eliminou.

O enquadramento aparece em decisões muito mais sérias. Num estudo clássico, médicos e pacientes preferiram com mais frequência uma cirurgia quando os resultados foram apresentados como taxa de sobrevivência do que como taxa de mortalidade, embora os números fossem equivalentes.

Amos Tversky e Daniel Kahneman mostraram, em 1981, que até escolhas entre programas de saúde pública se invertiam conforme o problema era descrito em vidas salvas ou em vidas perdidas. Nenhuma descrição é neutra. Saber disso não elimina o efeito, mas permite procurar ativamente o outro lado da moeda.', 'Um iogurte “com 95% sem gordura” e outro “com 5% de gordura” têm exatamente a mesma composição. O marketing quase sempre escolhe a primeira frase.', null, null, 'Journal of Consumer Research, 15(3), 1988', 'atalhos-da-percepcao', 3, 'rascunho'
from public.sources s where s.title = 'How Consumers are Affected by the Framing of Attribute Information Before and After Consuming the Product' and s.author is not distinct from 'Irwin Levin e Gary Gaeth'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'mig-andorinha-artica', s.id, 'curiosidade', 'A andorinha-do-ártico voa cerca de 70 mil quilômetros por ano — numa vida, o equivalente a ir e voltar da Lua três vezes', 'Em 2010, pesquisadores colocaram minúsculos geolocalizadores em andorinhas-do-ártico na Groenlândia e na Islândia. Elas migraram até a Antártida e voltaram, percorrendo em média cerca de 70.900 km por ano. Como vivem mais de 30 anos, uma ave pode voar mais de 2 milhões de quilômetros na vida.', 'Use a andorinha como lembrete de que o caminho mais curto nem sempre é o mais eficiente. Ela faz curvas enormes para aproveitar os ventos — às vezes, o desvio certo poupa energia.', 'Carsten Egevang e colegas usaram aparelhos de 1,4 grama presos às patas das aves, que registram a luz do dia e permitem calcular a posição aproximada. Ao recuperar os aparelhos no ano seguinte, reconstruíram a rota completa.

As andorinhas não voaram em linha reta. Seguiram um caminho em forma de S pelo Atlântico, aproveitando os sistemas de vento globais, e pararam por semanas numa área do Atlântico Norte rica em alimento, para engordar antes de seguir viagem. Parte das aves desceu pela costa da África e parte pela da América do Sul, passando ao largo do Brasil.

Como passam o verão do Ártico e o verão da Antártida, as andorinhas-do-ártico provavelmente veem mais luz do dia por ano do que qualquer outro animal. Elas pesam pouco mais de 100 gramas — menos que um celular.', 'Estudos posteriores, com aparelhos ainda menores, registraram andorinhas holandesas que voaram mais de 90 mil quilômetros num ano, o recorde de migração conhecido.', null, null, 'PNAS, 107(5), 2010', 'migracoes-incriveis', 1, 'rascunho'
from public.sources s where s.title = 'Tracking of Arctic terns Sterna paradisaea reveals longest animal migration' and s.author is not distinct from 'Carsten Egevang et al.'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'mig-enguias-sargacos', s.id, 'curiosidade', 'Ninguém jamais viu uma enguia europeia se reproduzir na natureza — e até Freud procurou, sem sucesso, os órgãos sexuais delas', 'As enguias que vivem em rios da Europa nascem, ao que tudo indica, no Mar dos Sargaços, perto do Caribe, a mais de 5 mil km. Em 2016, cientistas marcaram enguias com transmissores via satélite e acompanharam parte da viagem de volta. Mas o momento da desova nunca foi observado.', 'Lembre das enguias quando achar que a ciência “já sabe tudo” sobre algo comum. Um peixe vendido em feiras há séculos ainda guarda um dos grandes mistérios da biologia.', 'Aristóteles achava que as enguias nasciam da lama, porque nunca se viam ovos nem filhotes. Em 1876, o jovem Sigmund Freud, antes da psicanálise, dissecou centenas de enguias em Trieste procurando testículos, sem encontrá-los. Só no começo do século XX o dinamarquês Johannes Schmidt, coletando larvas no Atlântico por anos, percebeu que elas ficavam menores quanto mais perto do Mar dos Sargaços.

As larvas, transparentes e em forma de folha, são levadas pelas correntes até a Europa, onde viram enguias jovens e sobem os rios. Vivem ali por anos ou décadas. Quando amadurecem, mudam de cor e de corpo e partem de volta para o mar.

David Righton e colegas marcaram mais de 700 enguias com transmissores. Elas nadavam fundo durante o dia, a centenas de metros, e subiam à noite, talvez para fugir de predadores. A viagem parecia lenta: algumas provavelmente levariam mais de um ano para chegar ao local de desova.', 'A enguia europeia está criticamente ameaçada. Como não se reproduz em cativeiro, toda enguia consumida veio da natureza, capturada ainda jovem.', null, null, 'Science Advances, 2(10), 2016', 'migracoes-incriveis', 2, 'rascunho'
from public.sources s where s.title = 'Empirical observations of the spawning migration of European eels: The long and dangerous road to the Sargasso Sea' and s.author is not distinct from 'David Righton et al.'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'mig-monarca-geracoes', s.id, 'curiosidade', 'Nenhuma borboleta-monarca faz a viagem de ida e volta — são precisas quatro gerações para completar o ciclo', 'Todo outono, milhões de borboletas-monarcas voam do Canadá e dos Estados Unidos até florestas nas montanhas do México, até cerca de 4 mil km. Essa geração vive cerca de oito meses. Na primavera, elas começam a voltar, mas morrem no caminho. Filhas, netas e bisnetas, que vivem poucas semanas, completam o trajeto.', 'Pense em um projeto que você começou e que talvez outras pessoas terminem — filhos, colegas, alunos. Como a monarca, às vezes nosso papel é levar a jornada até a metade e confiar na próxima geração.', 'As monarcas do leste da América do Norte passam o inverno agrupadas aos milhões em bosques de abetos em Michoacán, no México, onde o frio é suficiente para economizar energia sem congelar. Essa geração migratória entra numa espécie de pausa reprodutiva, que permite viver muito mais do que as borboletas de verão.

Como uma borboleta que nunca fez a viagem encontra o caminho? Steven Reppert e Jacobus de Roode resumiram o que se sabe: as monarcas usam o sol como bússola, corrigindo a direção ao longo do dia com relógios biológicos que ficam, surpreendentemente, nas antenas. Também parecem usar o campo magnético da Terra em dias nublados.

O destino final não é aprendido: está nos genes e nos sinais do ambiente, como a duração dos dias e a temperatura. As populações caíram muito nas últimas décadas, por perda das plantas de que as lagartas se alimentam, uso de herbicidas, desmatamento e mudanças climáticas.', 'Quando cientistas cobriram as antenas de monarcas com tinta escura, elas perderam a capacidade de manter a direção certa — sinal de que os “relógios” das antenas são essenciais para a navegação.', null, null, 'Current Biology, 28(17), 2018', 'migracoes-incriveis', 3, 'rascunho'
from public.sources s where s.title = 'Demystifying Monarch Butterfly Migration' and s.author is not distinct from 'Steven Reppert e Jacobus de Roode'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'net-primeira-mensagem-lo', s.id, 'curiosidade', 'A primeira mensagem da internet foi “LO” — o sistema travou antes de terminar a palavra “LOGIN”', 'Em 29 de outubro de 1969, um estudante no laboratório de Leonard Kleinrock, na Universidade da Califórnia em Los Angeles, tentou acessar um computador no Instituto de Pesquisa de Stanford pela recém-criada ARPANET. Digitou “L”, depois “O”, e o sistema caiu. Uma hora depois, a conexão funcionou. A rede que viraria a internet tinha nascido.', 'Quando um projeto novo falhar na primeira tentativa, lembre do “LO”: até a internet começou com uma queda. O importante é registrar o que aconteceu e tentar de novo.', 'A ARPANET foi financiada pela agência de pesquisa do Departamento de Defesa dos Estados Unidos para conectar computadores de universidades e centros de pesquisa, permitindo compartilhar recursos caros. Usava uma ideia então nova, a comutação de pacotes: as mensagens eram quebradas em pedaços que viajavam pela rede e eram remontados no destino.

No fim de 1969, a rede tinha quatro nós: UCLA, o Instituto de Pesquisa de Stanford, a Universidade da Califórnia em Santa Bárbara e a Universidade de Utah. Kleinrock costuma contar a história do “LO” com bom humor, como se a rede tivesse dito “lo and behold” — algo como “eis que”.

Nos anos 1970, Vint Cerf e Bob Kahn desenvolveram o TCP/IP, o conjunto de protocolos que permite que redes diferentes conversem entre si. Em 1º de janeiro de 1983, a ARPANET adotou o TCP/IP, data considerada por muitos como o nascimento da internet moderna.', 'Cada vez que você abre um site, o conteúdo chega quebrado em milhares de pacotes, que podem ter seguido caminhos diferentes — a mesma ideia testada em 1969.', null, null, 'A Brief History of the Internet', 'internet-por-dentro', 1, 'rascunho'
from public.sources s where s.title = 'A Brief History of the Internet' and s.author is not distinct from 'Barry Leiner et al. (Internet Society)'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'net-email-arroba', s.id, 'curiosidade', 'O @ entrou nos e-mails porque era o único símbolo do teclado que ninguém usava em nomes', 'Em 1971, o engenheiro Ray Tomlinson, da empresa BBN, criou um jeito de mandar mensagens entre usuários de computadores diferentes na ARPANET. Precisava separar o nome da pessoa do nome do computador. Escolheu o @, que em inglês se lê “at”, “em”: usuário em tal máquina. Ele nem lembrava o conteúdo da primeira mensagem.', 'Antes de enviar um e-mail importante, confira o endereço depois do @: golpes de phishing costumam usar domínios quase iguais aos verdadeiros, com uma letra trocada.', 'Já existiam programas para deixar mensagens para outros usuários do mesmo computador. Tomlinson combinou um deles com um programa de transferência de arquivos entre máquinas. Os primeiros testes foram entre dois computadores lado a lado, conectados pela rede.

Em entrevistas, ele contou que a primeira mensagem era provavelmente algo sem sentido, como as letras da primeira linha do teclado, e que não imaginava a importância do que fazia. Ele também disse que escolheu o @ por ser curto, ter o significado certo e não aparecer em nomes de pessoas ou de computadores.

O e-mail rapidamente virou o uso mais popular da ARPANET. No Brasil, o símbolo ganhou o nome de arroba, uma antiga unidade de peso usada no comércio de gado e de produtos agrícolas, porque era assim que ele aparecia em registros comerciais na língua espanhola e portuguesa.', 'Em italiano, o @ é chamado de “chiocciola”, caracol; em holandês, “apenstaartje”, rabinho de macaco. Cada língua deu seu apelido ao símbolo que Tomlinson popularizou.', null, null, 'IEEE Annals of the History of Computing, 38(2), 2016', 'internet-por-dentro', 2, 'rascunho'
from public.sources s where s.title = 'Interviews: Raymond Tomlinson: Email Pioneer, Part 1' and s.author is not distinct from 'IEEE Annals of the History of Computing'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'net-www-vago', s.id, 'curiosidade', 'O chefe de Tim Berners-Lee anotou na proposta da web: “Vago, mas empolgante” — e deixou ele continuar', 'Em março de 1989, Tim Berners-Lee, físico e programador do CERN, na Suíça, propôs um sistema para ligar documentos por links e facilitar o acesso à informação no laboratório. Seu chefe, Mike Sendall, escreveu na capa: “Vago, mas empolgante...”. Nascia a World Wide Web. Em 1993, o CERN liberou a tecnologia para uso livre.', 'Quando receber uma ideia vaga de alguém da sua equipe, faça como Sendall: aponte o que falta, mas dê espaço para ela amadurecer. Muitas grandes ideias começam mal explicadas.', 'O CERN reunia milhares de cientistas de vários países, com computadores incompatíveis e documentos espalhados. Berners-Lee propôs um sistema de hipertexto: documentos com links que levam a outros documentos, em qualquer computador da rede. A proposta se chamava Gestão da Informação: uma proposta.

No ano seguinte, ele criou os componentes básicos que usamos até hoje: a linguagem HTML, para escrever páginas; o protocolo HTTP, para transferi-las; e os endereços URL. Também escreveu o primeiro navegador e o primeiro servidor, num computador NeXT. O primeiro site, explicando o próprio projeto, entrou no ar em 1991.

É comum confundir web e internet. A internet é a rede de computadores, criada décadas antes. A web é um serviço que roda sobre ela, como o e-mail. A decisão do CERN de abrir a tecnologia sem cobrar royalties, em 30 de abril de 1993, foi decisiva para que a web se espalhasse pelo mundo.', 'O primeiro site da história, info.cern.ch, foi restaurado pelo CERN e ainda pode ser visitado, com seu visual de texto puro e links azuis.', null, null, 'Information Management: A Proposal (1989)', 'internet-por-dentro', 3, 'rascunho'
from public.sources s where s.title = 'Information Management: A Proposal' and s.author is not distinct from 'Tim Berners-Lee'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'car-pneu-frio', s.id, 'ideia', 'Calibre os pneus frios: depois de rodar, o ar esquenta, a pressão sobe e o calibrador mente', 'O ar dentro do pneu obedece à lei dos gases: quando esquenta, a pressão aumenta. Depois de alguns quilômetros, o pneu pode marcar 2 ou 3 libras a mais do que frio. Se você calibrar nesse momento e esvaziar até o valor indicado, vai rodar com o pneu murcho. Em dias frios, acontece o contrário.', 'Calibre a cada 15 dias, de preferência pela manhã ou após rodar menos de 3 km, usando o valor da etiqueta na porta ou no manual do carro — não o número máximo gravado no pneu.', 'A lei dos gases ideais diz que, num volume quase constante como o do pneu, a pressão é proporcional à temperatura absoluta. Uma variação de 10 graus muda a pressão em alguns por cento, o que equivale a cerca de 1 a 2 libras por polegada quadrada num pneu de carro. Rodando, o atrito com o asfalto e a flexão da borracha aquecem o pneu bem mais do que isso.

O valor recomendado pelo fabricante considera o pneu frio. Pneu abaixo da pressão certa se deforma mais, aquece mais, gasta mais nas bordas, aumenta o consumo de combustível e piora a frenagem e a estabilidade em curvas. Pneu cheio demais gasta no centro e reduz a aderência.

O número gravado na lateral do pneu indica a pressão máxima que ele suporta, não a ideal para o seu carro. A recomendação certa costuma estar numa etiqueta na coluna da porta do motorista, na tampa do tanque ou no manual, muitas vezes com valores diferentes para carro vazio e carregado.', 'Quem calibra o pneu no posto no fim de uma viagem longa, com o pneu quente, e tira ar até chegar ao número da etiqueta, acorda no dia seguinte com os pneus abaixo do recomendado.', null, null, 'Capítulo 13.3 — A lei dos gases ideais', 'carro-e-fisica', 1, 'rascunho'
from public.sources s where s.title = 'College Physics 2e' and s.author is not distinct from 'OpenStax'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'car-curva-velocidade', s.id, 'ideia', 'Na curva, o dobro de velocidade exige quatro vezes mais aderência dos pneus', 'O carro, por inércia, tende a seguir em linha reta. Na curva, quem o obriga a virar é o atrito entre os pneus e o asfalto. A força necessária cresce com o quadrado da velocidade: a 80 km/h, é preciso quatro vezes mais aderência do que a 40 km/h na mesma curva. Com chuva ou areia, essa aderência despenca.', 'Reduza a velocidade antes de entrar na curva, não no meio dela. Frear com o carro já inclinado divide a aderência dos pneus entre frear e virar — e pode ser o que falta para derrapar.', 'Para fazer um objeto se mover em círculo, é preciso uma força apontando para o centro da curva, chamada força centrípeta. A física mostra que ela é proporcional à massa, ao quadrado da velocidade e inversamente proporcional ao raio da curva. Curvas fechadas e velocidades altas exigem forças grandes.

Num carro, essa força vem quase toda do atrito dos pneus com o chão. Há um limite máximo de atrito, que depende dos pneus e da superfície. Em asfalto seco, ele é alto; em pista molhada, com óleo, areia ou folhas, pode cair pela metade ou menos. Quando a força necessária passa do limite, o carro sai pela tangente.

A sensação de ser “jogado para fora” na curva é a inércia do corpo tentando seguir reto. Por isso estradas têm curvas inclinadas, que ajudam a direcionar o carro, e placas de velocidade máxima recomendada, calculadas para condições normais.', 'Uma curva que você faz tranquilamente a 60 km/h em dia seco pode se tornar perigosa à mesma velocidade num dia de chuva forte, com os pneus gastos.', null, null, 'Capítulo 6.3 — Força centrípeta', 'carro-e-fisica', 2, 'rascunho'
from public.sources s where s.title = 'College Physics 2e' and s.author is not distinct from 'OpenStax'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'car-distancia-frenagem', s.id, 'ideia', 'A 120 km/h, o carro precisa de cerca de quatro vezes mais espaço para frear do que a 60 km/h', 'A energia de movimento cresce com o quadrado da velocidade, e os freios precisam dissipá-la. Dobrar a velocidade quadruplica a distância de frenagem. E antes de frear existe o tempo de reação: em cerca de um segundo, a 120 km/h, o carro já percorre mais de 33 metros antes mesmo de você pisar no pedal.', 'Mantenha a regra dos dois segundos: escolha um ponto fixo, como uma placa, e conte “mil e um, mil e dois” depois que o carro da frente passar por ele. Na chuva, conte até quatro.', 'A distância total de parada tem duas partes. A primeira é a de reação: o tempo entre perceber o perigo e pisar no freio, em geral entre 0,75 e 1,5 segundo, durante o qual o carro segue na mesma velocidade. A 60 km/h, isso dá cerca de 17 metros por segundo; a 120 km/h, cerca de 33.

A segunda é a distância de frenagem propriamente dita. Os freios transformam a energia cinética do carro em calor. Como essa energia é proporcional ao quadrado da velocidade, o dobro de velocidade exige quatro vezes mais trabalho dos freios e, com a mesma força de frenagem, quatro vezes mais distância.

Somando as duas partes, a distância de parada a 120 km/h pode passar de 100 metros em pista seca, bem mais do que o dobro da necessária a 60 km/h. Pista molhada, pneus gastos, carro carregado e distração aumentam tudo. É por isso que pequenos excessos de velocidade fazem grande diferença em acidentes.', 'A diferença entre 50 e 60 km/h numa rua parece pequena, mas a 60 km/h o carro ainda estará em alta velocidade no ponto em que, a 50, já teria parado.', null, null, 'Capítulo 7.2 — Energia cinética e o teorema trabalho-energia', 'carro-e-fisica', 3, 'rascunho'
from public.sources s where s.title = 'College Physics 2e' and s.author is not distinct from 'OpenStax'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'esp-mao-quente', s.id, 'curiosidade', 'Por 30 anos, a “mão quente” no basquete foi considerada ilusão — até descobrirem um erro sutil na própria pesquisa', 'Em 1985, um estudo famoso concluiu que jogadores que acertam vários arremessos seguidos não têm mais chance de acertar o próximo: a “mão quente” seria um engano da mente. Em 2018, dois economistas mostraram que a análise original tinha um viés matemático escondido. Corrigida a conta, a mão quente aparece — pequena, mas real.', 'Desconfie de padrões em sequências curtas, mas também de quem diz que todo padrão é ilusão. Antes de concluir, pergunte: quantos casos eu tenho, e como eles foram contados?', 'Thomas Gilovich, Robert Vallone e Amos Tversky analisaram arremessos do Philadelphia 76ers, lances livres do Boston Celtics e um experimento com jogadores universitários. A taxa de acerto depois de acertos seguidos não era maior do que depois de erros. Como torcedores e jogadores acreditavam firmemente na mão quente, o estudo virou o exemplo clássico de como enxergamos padrões no acaso.

Joshua Miller e Adam Sanjurjo perceberam um problema. Numa sequência finita de jogadas, se você olha só as jogadas que vêm logo depois de três acertos, a proporção esperada de acertos é menor do que a média do jogador, mesmo que tudo seja aleatório. Ou seja, encontrar “a mesma taxa” já era sinal de um aumento real.

Ao reanalisar os dados com a correção, eles encontraram um efeito de mão quente. A lição é dupla: as pessoas exageram padrões no acaso, mas os cientistas também podem errar ao tentar provar isso.', 'Se você joga uma moeda 4 vezes e anota o que sai logo depois de cada cara, a média de caras nessas posições fica abaixo de 50% — um resultado contraintuitivo que derrubou parte de um estudo clássico.', null, null, 'Econometrica, 86(6), 2018', 'esporte-e-mente', 1, 'rascunho'
from public.sources s where s.title = 'Surprised by the Hot Hand Fallacy? A Truth in the Law of Small Numbers' and s.author is not distinct from 'Joshua Miller e Adam Sanjurjo'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'esp-goleiro-pula', s.id, 'ideia', 'Goleiros quase sempre pulam no pênalti, embora ficar no meio pegue mais bolas — o viés da ação', 'Um estudo de 2007 analisou quase 300 pênaltis em ligas de elite. Cerca de um terço das cobranças ia para o centro, mas os goleiros ficaram parados só em torno de 6% das vezes. Quando ficaram, defenderam bem mais. Por que pular? Porque tomar um gol parado parece pior do que tomar um gol tentando.', 'Diante de um problema, pergunte se agir é realmente melhor do que esperar. Às vezes a vontade de “fazer alguma coisa” — mexer nos investimentos, trocar de médico, refazer o plano — é só o viés da ação.', 'Michael Bar-Eli, Ofer Azar e colegas registraram para onde iam os chutes e para onde pulavam os goleiros. A distribuição dos chutes era relativamente equilibrada entre esquerda, centro e direita. A dos goleiros, não: quase todos pulavam para um dos lados. Segundo os dados, a melhor estratégia seria ficar no centro com mais frequência.

Os autores explicam com a teoria da norma: um resultado ruim dói mais quando vem de uma escolha que foge do padrão. Como o normal é pular, o goleiro que fica parado e leva o gol parece ter falhado, enquanto o que pula para o lado errado “fez o que podia”. Numa pesquisa com goleiros profissionais, eles disseram que se sentiriam pior levando o gol parado.

O viés da ação aparece em muitas áreas: investidores que compram e vendem demais, médicos que pedem exames desnecessários, gestores que mudam estratégias a cada trimestre. Agir dá sensação de controle, mesmo quando não melhora o resultado.', 'Quem vende todas as ações num dia de queda forte, só para “fazer alguma coisa”, muitas vezes perde a recuperação dos dias seguintes.', null, null, 'Journal of Economic Psychology, 28(5), 2007', 'esporte-e-mente', 2, 'rascunho'
from public.sources s where s.title = 'Action bias among elite soccer goalkeepers: The case of penalty kicks' and s.author is not distinct from 'Michael Bar-Eli et al.'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'esp-cor-vermelha', s.id, 'curiosidade', 'Nas Olimpíadas de 2004, lutadores sorteados para usar vermelho venceram mais do que os de azul', 'No boxe, no taekwondo e nas lutas olímpicas, a cor do uniforme é definida por sorteio. Pesquisadores britânicos analisaram as lutas de Atenas 2004 e viram que os atletas de vermelho ganharam com mais frequência, principalmente nos combates equilibrados. A explicação ainda é debatida: efeito no atleta, no adversário ou no árbitro.', 'Ao analisar um resultado, procure fatores “invisíveis” que podem ter pesado — cor, ordem, horário, posição. Pequenas vantagens só aparecem quando os competidores estão muito equilibrados.', 'Russell Hill e Robert Barton, da Universidade de Durham, aproveitaram um experimento natural: o sorteio das cores garantia que os atletas de vermelho e azul fossem, em média, igualmente bons. Mesmo assim, o vermelho venceu na maioria das categorias. Nos confrontos desiguais, a diferença sumia, porque o melhor atleta vencia de qualquer jeito. Nos equilibrados, a cor parecia decidir.

Os autores sugeriram uma explicação evolutiva: em vários animais, o vermelho está ligado à testosterona e à dominância, e pode intimidar rivais. Estudos posteriores ofereceram outra hipótese: os árbitros. Num experimento, juízes de taekwondo assistiram aos mesmos vídeos com as cores dos uniformes trocadas digitalmente e deram mais pontos ao lutador de vermelho.

Outros pesquisadores não encontraram o efeito em todos os esportes, e ele pode ser menor do que o estudo original sugeria. Mas o caso mostra como detalhes aparentemente neutros podem influenciar disputas apertadas.', 'No judô, por um tempo, os atletas usavam quimonos branco e azul. Estudos sobre essa diferença também encontraram pequenas vantagens, depois discutidas e contestadas.', null, null, 'Nature, 435, 2005', 'esporte-e-mente', 3, 'rascunho'
from public.sources s where s.title = 'Red enhances human performance in contests' and s.author is not distinct from 'Russell Hill e Robert Barton'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'coop-tragedia-comuns', s.id, 'ideia', 'Se cada pastor põe mais uma vaca no pasto comum, todos ganham um pouco — até o pasto acabar', 'Em 1968, o biólogo Garrett Hardin descreveu a “tragédia dos comuns”: quando um recurso é de todos, cada pessoa ganha sozinha com o uso extra, mas o prejuízo é dividido entre todos. A soma de decisões individualmente racionais leva à destruição coletiva. A lógica explica pesca predatória, trânsito e poluição.', 'Observe um recurso compartilhado na sua vida — a geladeira do escritório, o grupo da família, o condomínio. Que regra simples e combinada entre todos evitaria a “tragédia”?', 'Hardin usou o exemplo de pastores medievais com um pasto comum. Para cada pastor, colocar mais um animal traz todo o lucro daquele animal, enquanto o custo do pasto mais gasto é dividido entre todos. Então cada um acrescenta mais um, e mais um, até o pasto ser destruído. Ninguém age de má-fé; a armadilha está na estrutura.

O mesmo raciocínio vale para a pesca em alto-mar, a poluição do ar, o uso de antibióticos e o desmatamento. Cada indivíduo, empresa ou país tem incentivo para usar um pouco mais e esperar que os outros se contenham.

Hardin defendia duas saídas: privatizar o recurso ou regulá-lo pelo governo. O artigo também trazia posições polêmicas sobre controle populacional, hoje muito criticadas. E, como mostraria a cientista política Elinor Ostrom, havia uma terceira via que ele ignorou: comunidades que se organizam sozinhas.', 'Numa represa onde todos pescam sem limite, os peixes ficam cada vez menores e mais raros, até que a pesca deixa de compensar para todos.', null, null, 'Science, 162(3859), 1968', 'cooperar-ou-nao', 1, 'rascunho'
from public.sources s where s.title = 'The Tragedy of the Commons' and s.author is not distinct from 'Garrett Hardin'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'coop-ostrom', s.id, 'ideia', 'A primeira mulher a ganhar o Nobel de Economia provou que comunidades cuidam bem de bens comuns — sem governo nem dono', 'Elinor Ostrom estudou pastos nos Alpes suíços, florestas no Japão e canais de irrigação na Espanha administrados pelos próprios moradores há séculos. Mostrou que a tragédia dos comuns não é inevitável: grupos que criam suas próprias regras, se fiscalizam e resolvem conflitos conseguem usar recursos sem destruí-los.', 'Se você participa de um grupo que divide algo — condomínio, horta, time —, proponha regras criadas por todos, com fiscalização simples e punições pequenas e crescentes. Funciona melhor do que regras impostas de fora.', 'No livro Governando os comuns, de 1990, Ostrom reuniu estudos de campo do mundo inteiro. Na aldeia suíça de Törbel, os moradores administram pastos de montanha comunitários desde a Idade Média, com regras sobre quantos animais cada família pode levar. Em Valência, na Espanha, o Tribunal das Águas, que resolve disputas sobre irrigação, se reúne às quintas-feiras há séculos, diante da catedral.

Ela identificou princípios comuns aos casos bem-sucedidos: limites claros de quem pode usar o recurso, regras adaptadas à realidade local, participação dos usuários na criação das regras, monitoramento feito pelos próprios usuários, punições graduais, formas baratas de resolver conflitos e reconhecimento das regras pelas autoridades externas.

Em 2009, Ostrom recebeu o Nobel de Ciências Econômicas, a primeira mulher a ganhar o prêmio. Seu trabalho mudou a forma como governos e ONGs lidam com florestas, pesca e água, valorizando o conhecimento das comunidades locais.', 'Acordos de pesca em lagos da Amazônia, em que comunidades ribeirinhas definem épocas e cotas para o pirarucu, ajudaram a recuperar populações do peixe em várias áreas.', null, null, 'Governing the Commons (1990); Prêmio Nobel de Ciências Econômicas, 2009', 'cooperar-ou-nao', 2, 'rascunho'
from public.sources s where s.title = 'Elinor Ostrom — Facts' and s.author is not distinct from 'NobelPrize.org'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'coop-olho-por-olho', s.id, 'ideia', 'Num torneio de estratégias de computador, venceu a mais simples: começar cooperando e depois copiar o outro', 'Em 1980, o cientista político Robert Axelrod convidou especialistas a enviar programas para um torneio do dilema do prisioneiro repetido, em que cooperar é bom para todos, mas trair dá vantagem imediata. O vencedor foi o “olho por olho”, de Anatol Rapoport: coopere na primeira rodada e depois faça o que o outro fez na anterior.', 'Nas relações de longo prazo, siga as quatro qualidades do vencedor: seja o primeiro a cooperar, reaja quando for prejudicado, perdoe rápido quando o outro voltar a cooperar e seja previsível.', 'No dilema do prisioneiro, dois jogadores escolhem cooperar ou trair. Se ambos cooperam, ganham bem. Se um trai e o outro coopera, o traidor ganha muito e o outro perde. Se ambos traem, os dois ganham pouco. Numa só rodada, trair parece a escolha racional. Mas, quando o jogo se repete muitas vezes, a história muda.

Axelrod fez dois torneios. Programas complexos, alguns muito espertos, competiram entre si. O olho por olho, com apenas algumas linhas de código, venceu os dois. Ele nunca ganhava de nenhum oponente individualmente, mas acumulava os melhores resultados porque estimulava a cooperação.

Axelrod e o biólogo William Hamilton publicaram em 1981 uma análise sobre a evolução da cooperação. Axelrod também citou as tréguas informais nas trincheiras da Primeira Guerra Mundial, em que soldados inimigos evitavam atirar para matar, desde que o outro lado fizesse o mesmo — cooperação nascida da repetição.', 'Vizinhos que se ajudam há anos funcionam como o olho por olho: emprestam, recebem de volta, e uma falha ocasional é perdoada se a relação continuar boa.', null, null, 'Science, 211(4489), 1981', 'cooperar-ou-nao', 3, 'rascunho'
from public.sources s where s.title = 'The Evolution of Cooperation' and s.author is not distinct from 'Robert Axelrod e William Hamilton'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'cine-efeito-kuleshov', s.id, 'curiosidade', 'O mesmo rosto neutro parece faminto, triste ou apaixonado dependendo da cena que vem antes — o efeito Kuleshov', 'Nos anos 1910 e 1920, o cineasta russo Lev Kuleshov teria montado o mesmo close inexpressivo de um ator após imagens de um prato de sopa, de uma criança num caixão e de uma mulher deitada. O público elogiou a atuação: fome, luto, desejo. O rosto era sempre o mesmo. Em 2016, pesquisadores testaram a ideia com vídeos modernos e encontraram o efeito.', 'Quando ver um vídeo curto de alguém “reagindo” a algo, lembre: a edição pode criar emoções que não estavam lá. Procure o contexto completo antes de julgar.', 'Kuleshov foi um dos fundadores da escola soviética de montagem. Para ele, o sentido de um filme não estava em cada plano isolado, mas na combinação entre eles. O experimento original se perdeu, e o que sabemos vem principalmente dos relatos de seu aluno, o diretor Vsevolod Pudovkin, que talvez tenha embelezado a história.

Daniel Barratt e colegas, na Dinamarca, mostraram a voluntários sequências com rostos neutros intercalados com cenas de comida, de situações tristes ou de cenas românticas. As pessoas atribuíram aos rostos emoções coerentes com o contexto e avaliaram expressões neutras como mais intensas quando vinham depois de cenas emocionais.

O efeito virou base da linguagem do cinema e da televisão. Diretores usam planos de reação para dirigir a interpretação do público. Também é usado — às vezes de forma enganosa — em telejornais, propagandas e vídeos de redes sociais.', 'Em programas de reality show, editores podem colocar o rosto de um participante logo depois da fala de outro, criando a impressão de uma reação que aconteceu em outro momento.', null, null, 'Perception, 45(8), 2016', 'cinema-e-mente', 1, 'rascunho'
from public.sources s where s.title = 'Does the Kuleshov Effect Really Exist? Revisiting a Classic Film Experiment on Facial Expressions and Emotional Contexts' and s.author is not distinct from 'Daniel Barratt et al.'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'cine-trem-lumiere', s.id, 'curiosidade', 'Plateias fugindo em pânico do trem dos irmãos Lumière? Historiadores não encontraram nenhum registro disso na época', 'Conta-se que, nas primeiras exibições do filme “A chegada de um trem à estação de La Ciotat”, em 1896, o público se levantou apavorado achando que o trem sairia da tela. O historiador Martin Loiperdinger procurou relatos da época e não achou nenhum caso de pânico. Ele chamou a história de “mito fundador do cinema”.', 'Quando uma história for boa demais — “o público fugiu”, “ninguém acreditava”, “ele disse tal frase” —, procure a fonte original. Muitas anedotas famosas surgiram décadas depois do fato.', 'Os irmãos Auguste e Louis Lumière apresentaram seu cinematógrafo em Paris, em dezembro de 1895. O filme do trem, com menos de um minuto, mostra uma locomotiva chegando na diagonal em direção à câmera. Ele não estava na primeira sessão, mas logo se tornou um dos mais exibidos.

Loiperdinger analisou jornais, cartas e programas das primeiras exibições. Encontrou espectadores impressionados com o realismo, comentários sobre a sensação de movimento e muita curiosidade técnica. Mas nenhuma descrição contemporânea de gente gritando ou correndo. As versões dramáticas aparecem mais tarde, repetidas em livros e documentários.

Por que o mito pegou? Ele resume bem algo verdadeiro: o cinema foi uma experiência nova e poderosa. E reforça a ideia, cara a muitos, de que o público antigo era ingênuo. Mas as pessoas do fim do século XIX já conheciam fotografias, lanternas mágicas e brinquedos ópticos e sabiam que estavam vendo uma projeção.', 'Uma reação de espanto parecida acontece hoje com experiências de realidade virtual: as pessoas se assustam e recuam por reflexo, mesmo sabendo que nada vai atingi-las.', null, null, 'The Moving Image, 4(1), 2004', 'cinema-e-mente', 2, 'rascunho'
from public.sources s where s.title = 'Lumière''s Arrival of the Train: Cinema''s Founding Myth' and s.author is not distinct from 'Martin Loiperdinger'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'cine-muybridge-cavalo', s.id, 'curiosidade', 'Pintores retrataram cavalos galopando errado por séculos — até que 12 câmeras em 1878 mostraram as quatro patas no ar', 'O magnata Leland Stanford queria saber se um cavalo a galope tira as quatro patas do chão ao mesmo tempo. O fotógrafo Eadweard Muybridge enfileirou 12 câmeras acionadas por fios ao longo da pista. As fotos mostraram que sim — mas com as patas recolhidas sob o corpo, não esticadas para frente e para trás como nos quadros.', 'Quando todos “sabem” como algo funciona, procure um jeito de observar diretamente. Gravar em câmera lenta com o celular revela detalhes que o olho nunca percebe.', 'Na pintura, era comum mostrar cavalos em pleno galope com as pernas da frente estendidas para frente e as de trás para trás, como um cavalinho de balanço. O olho humano não consegue perceber o movimento das patas em alta velocidade, e os artistas seguiam a convenção.

Muybridge desenvolveu obturadores rápidos para a época e, em 1878, numa fazenda em Palo Alto, fotografou a égua Sallie Gardner galopando. A sequência, publicada como O cavalo em movimento, mostrou o instante em que as quatro patas estão no ar, todas encolhidas. A descoberta mudou a forma de pintar cavalos.

Muybridge depois inventou o zoopraxiscópio, que projetava imagens em sequência para criar a ilusão de movimento, um precursor do cinema. Também fotografou milhares de sequências de pessoas e animais. Sua vida teve um episódio sombrio: em 1874, matou o amante da esposa e foi absolvido pelo júri, num julgamento muito noticiado.', 'Vídeos em câmera lenta de gotas caindo, beija-flores voando ou atletas correndo continuam a tradição de Muybridge: revelar o que acontece rápido demais para o olho.', null, null, 'The Horse in Motion (1878)', 'cinema-e-mente', 3, 'rascunho'
from public.sources s where s.title = 'The Horse in Motion' and s.author is not distinct from 'Eadweard Muybridge'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'fel-dinheiro-75-mil', s.id, 'curiosidade', 'Um estudo famoso dizia que a felicidade parava de subir acima de certa renda — anos depois, o próprio autor ajudou a corrigi-lo', 'Em 2010, Daniel Kahneman e Angus Deaton analisaram 450 mil respostas e concluíram que o bem-estar emocional crescia com a renda até cerca de 75 mil dólares anuais e depois se estabilizava. Em 2021, outro pesquisador encontrou o contrário. Em vez de brigar, os dois lados fizeram um estudo juntos, publicado em 2023.', 'Diante de pesquisas que se contradizem, procure se houve uma colaboração ou revisão posterior. Ciência boa muitas vezes avança quando os rivais combinam como testar a divergência.', 'Kahneman e Deaton separaram dois tipos de bem-estar: a avaliação da vida, quando a pessoa pensa em quão boa está sua vida, e o bem-estar emocional, as emoções do dia a dia. A avaliação da vida continuava subindo com a renda. O bem-estar emocional, segundo os dados, se estabilizava a partir de certo ponto.

Matthew Killingsworth, usando um aplicativo que perguntava às pessoas como se sentiam em momentos aleatórios, não encontrou esse platô. Os pesquisadores decidiram fazer uma colaboração adversarial: juntos, com a mediação de Barbara Mellers, reanalisaram os dados.

A conclusão de 2023 reconciliou os achados. Para a maioria das pessoas, a felicidade continua crescendo com a renda, sem platô visível. Mas, entre os 20% mais infelizes, ela para de subir a partir de certo ponto: há sofrimentos que dinheiro não resolve. O estudo é hoje citado como modelo de como cientistas podem resolver discordâncias.', 'Para quem está com contas atrasadas, um aumento de salário muda a vida. Para quem está em luto ou depressão, a mesma quantia pode fazer pouca diferença no humor.', null, null, 'PNAS, 120(10), 2023', 'dinheiro-e-felicidade', 1, 'rascunho'
from public.sources s where s.title = 'Income and emotional well-being: A conflict resolved' and s.author is not distinct from 'Matthew Killingsworth, Daniel Kahneman e Barbara Mellers'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'fel-comprar-tempo', s.id, 'ideia', 'Gastar dinheiro para se livrar de tarefas chatas deixou as pessoas mais felizes do que comprar objetos', 'Num estudo de 2017 com mais de 6 mil pessoas em quatro países, quem pagava para economizar tempo — faxina, entregas, consertos — relatava mais satisfação com a vida, em todas as faixas de renda. Num experimento, gastar 40 dólares em algo que poupava tempo melhorou o humor do dia mais do que gastar em um objeto.', 'Liste as tarefas que mais drenam seu tempo e humor. Veja se alguma pode ser terceirizada, trocada com alguém ou simplificada. Às vezes, o melhor investimento é comprar uma hora livre.', 'Ashley Whillans, Elizabeth Dunn e colegas partiram de uma observação: com o aumento da renda, muitas pessoas sentem mais falta de tempo, não menos. Elas pesquisaram adultos nos Estados Unidos, no Canadá, na Dinamarca e na Holanda, incluindo milionários.

Quem gastava dinheiro com compras que poupavam tempo tinha maior satisfação com a vida, mesmo considerando a renda. No experimento, feito em Vancouver, os participantes receberam 40 dólares em dois fins de semana: num, deviam gastar com algo que economizasse tempo; no outro, com um bem material. Relataram mais emoções positivas e menos pressão de tempo após o gasto com tempo.

Apesar disso, poucas pessoas usavam o dinheiro assim. Numa amostra, a maioria disse que não gastava nada para comprar tempo, mesmo podendo. Os autores sugerem que a culpa e a sensação de que deveríamos fazer tudo sozinhos atrapalham uma escolha que tende a trazer bem-estar.', 'Pedir as compras do mês por entrega e usar as duas horas economizadas para passear com a família costuma valer mais para o humor do que um eletrônico novo do mesmo preço.', null, null, 'PNAS, 114(32), 2017', 'dinheiro-e-felicidade', 2, 'rascunho'
from public.sources s where s.title = 'Buying time promotes happiness' and s.author is not distinct from 'Ashley Whillans et al.'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'fel-avaliacao-vs-emocao', s.id, 'ideia', 'Quão feliz você está e quão satisfeito você é com a vida são perguntas diferentes — e o dinheiro afeta cada uma de um jeito', 'Psicólogos separam o bem-estar emocional, o humor do dia a dia, da avaliação da vida, o julgamento geral sobre como ela vai. Mais renda melhora claramente a avaliação da vida. O humor diário depende mais de saúde, relações, sono e de como o tempo é gasto — e menos do saldo bancário.', 'À noite, faça as duas perguntas a si mesmo: como me senti hoje? E como avalio minha vida em geral? As respostas diferentes mostram onde agir: no dia a dia ou nos grandes rumos.', 'No estudo de 2010, Daniel Kahneman e Angus Deaton usaram dados de uma grande pesquisa nos Estados Unidos. A avaliação da vida foi medida pela escada de Cantril: a pessoa imagina uma escada de 0 a 10, onde 10 é a melhor vida possível, e diz em que degrau está. O bem-estar emocional foi medido por perguntas sobre o dia anterior: sorriu muito? Sentiu preocupação, tristeza, estresse?

A avaliação da vida acompanhou a renda de forma consistente: cada aumento proporcional na renda trazia um aumento parecido no degrau. As emoções do dia a dia também melhoravam com a renda, principalmente ao sair da pobreza. Fatores como doença, solidão e cuidar de outras pessoas pesavam muito nas emoções, em qualquer faixa de renda.

A distinção ajuda a entender resultados aparentemente contraditórios: pessoas de países ricos tendem a dar notas mais altas à vida, mas o humor no dia a dia depende muito do que fazemos com as horas e com quem as passamos.', 'Alguém pode se dizer muito satisfeito com a carreira e as conquistas e, ao mesmo tempo, passar a maioria dos dias estressado, porque o trabalho ocupa todas as horas.', null, null, 'PNAS, 107(38), 2010', 'dinheiro-e-felicidade', 3, 'rascunho'
from public.sources s where s.title = 'High income improves evaluation of life but not emotional well-being' and s.author is not distinct from 'Daniel Kahneman e Angus Deaton'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'corpo-pressao-12-8', s.id, 'ideia', '“12 por 8” significa 120 e 80 milímetros de mercúrio — e o primeiro número é o do coração apertando', 'A pressão arterial tem dois números. O maior, a sistólica, é a força do sangue quando o coração se contrai. O menor, a diastólica, é a pressão quando ele relaxa. A unidade vem dos antigos aparelhos de coluna de mercúrio. No Brasil, a diretriz de 2020 considera hipertensão a partir de 14 por 9 em medidas repetidas.', 'Meça a pressão pelo menos uma vez por ano, mesmo se você se sente bem — a hipertensão costuma não dar sintomas. Farmácias e unidades de saúde fazem a medida gratuitamente.', 'Em 1896, o médico italiano Scipione Riva-Rocci criou o esfigmomanômetro de braçadeira, que comprime a artéria do braço e mede, numa coluna de mercúrio, a pressão necessária para interromper o fluxo. Em 1905, o russo Nikolai Korotkoff descobriu que, ouvindo com um estetoscópio enquanto a braçadeira esvazia, aparecem sons que marcam a pressão máxima e a mínima.

Os médicos brasileiros costumam falar em centímetros de mercúrio: “12 por 8” equivale a 120 por 80 milímetros. A pressão varia ao longo do dia e sobe com estresse, café, exercício e até com o nervosismo do consultório, por isso o diagnóstico exige várias medidas.

A hipertensão danifica aos poucos artérias, coração, rins e cérebro e é um dos principais fatores de risco para infarto e AVC. As Diretrizes Brasileiras de Hipertensão Arterial de 2020 recomendam reduzir o sal, manter o peso, praticar atividade física, moderar o álcool e, quando necessário, usar medicamentos.', 'Uma pessoa pode ter pressão de 15 por 10 por anos sem sentir nada — e só descobrir depois de um derrame. Por isso a hipertensão é chamada de assassina silenciosa.', null, null, 'Arquivos Brasileiros de Cardiologia, 116(3), 2021', 'numeros-do-corpo', 1, 'rascunho'
from public.sources s where s.title = 'Diretrizes Brasileiras de Hipertensão Arterial – 2020' and s.author is not distinct from 'Sociedade Brasileira de Cardiologia et al.'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'corpo-imc-quetelet', s.id, 'curiosidade', 'O IMC foi criado por um astrônomo nos anos 1830 para estudar populações — não para avaliar o corpo de uma pessoa', 'O belga Adolphe Quetelet queria descrever o “homem médio” com estatística e notou que, em adultos, o peso cresce mais ou menos com o quadrado da altura. Em 1972, o fisiologista Ancel Keys mostrou que esse índice era o melhor indicador simples para estudos populacionais e o batizou de índice de massa corporal.', 'Use o IMC como ponto de partida, não como veredito. Meça também a circunferência da cintura: gordura acumulada na barriga está mais associada a riscos de saúde do que o peso total.', 'Quetelet era astrônomo e matemático e foi um dos pioneiros da estatística social. Medindo milhares de pessoas, buscava padrões de altura, peso, nascimentos e até crimes. O índice que leva seu nome — peso em quilos dividido pela altura em metros ao quadrado — era uma forma de comparar grupos.

Ancel Keys e colegas compararam vários índices de peso em mais de 7 mil homens de diferentes países e concluíram que o de Quetelet era o que melhor se relacionava com a gordura corporal medida por métodos mais complexos. Mas Keys alertou que ele servia para populações, não para diagnóstico individual.

O IMC tem limitações conhecidas: não distingue músculo de gordura, não mostra onde a gordura está e varia conforme idade, sexo e origem étnica. Um atleta musculoso pode ter IMC de sobrepeso; uma pessoa magra com gordura abdominal pode ter IMC normal e risco metabólico elevado. Por isso, médicos combinam o IMC com outras medidas.', 'Muitos jogadores de rúgbi e fisiculturistas têm IMC na faixa de obesidade, embora tenham pouquíssima gordura corporal.', null, null, 'Journal of Chronic Diseases, 25(6-7), 1972', 'numeros-do-corpo', 2, 'rascunho'
from public.sources s where s.title = 'Indices of relative weight and obesity' and s.author is not distinct from 'Ancel Keys et al.'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'corpo-37-graus', s.id, 'curiosidade', 'A temperatura “normal” de 37 °C é do século XIX — a média dos humanos de hoje parece ter caído', 'Em 1851, o médico alemão Carl Wunderlich mediu milhares de pacientes e estabeleceu 37 °C como temperatura normal. Em 2020, pesquisadores de Stanford compararam registros de soldados da Guerra Civil americana com dados modernos e concluíram que a temperatura média vem caindo, ficando hoje perto de 36,6 °C.', 'Conheça sua temperatura habitual medindo-a algumas vezes quando estiver bem, sempre no mesmo horário e local do corpo. Assim você saberá o que é febre para você.', 'Wunderlich fez um trabalho enorme para a época, com centenas de milhares de medições em pacientes de Leipzig, usando termômetros nas axilas. O valor de 37 °C virou referência no mundo inteiro e continua nos livros.

Myroslava Protsiv, Julie Parsonnet e colegas analisaram três conjuntos de dados dos Estados Unidos: veteranos da Guerra Civil, medidos entre 1860 e 1940; uma pesquisa nacional dos anos 1970; e pacientes de Stanford de 2007 a 2017. Encontraram uma queda de cerca de 0,03 °C por década de nascimento, que não se explicava só por diferenças nos termômetros.

Os autores sugerem que a queda reflete mudanças no corpo: menos infecções crônicas, como tuberculose e problemas dentários, e menos inflamação, além de casas com temperatura mais controlada. Um estudo com indígenas Tsimane, na Bolívia, também encontrou queda rápida nas últimas décadas. A temperatura normal, portanto, é uma faixa, que varia entre pessoas e ao longo do dia.', 'A temperatura corporal costuma ser mais baixa de madrugada e mais alta no fim da tarde, com diferenças de até meio grau num mesmo dia.', null, null, 'eLife, 9, 2020', 'numeros-do-corpo', 3, 'rascunho'
from public.sources s where s.title = 'Decreasing human body temperature in the United States since the Industrial Revolution' and s.author is not distinct from 'Myroslava Protsiv et al.'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'mus-stradivarius-cego', s.id, 'curiosidade', 'Violinistas experientes, de olhos vendados, preferiram violinos novos a Stradivarius de milhões de dólares', 'Num teste de 2010, durante uma competição internacional, 21 violinistas tocaram violinos antigos — incluindo dois Stradivarius — e violinos modernos, usando óculos que impediam de ver o instrumento. A maioria não conseguiu distinguir os antigos dos novos, e o instrumento mais escolhido foi um violino novo.', 'Antes de pagar muito mais por algo de grife — vinho, fone, roupa —, faça um teste cego em casa. Às vezes você descobre que o que paga é o nome, não a diferença.', 'Antonio Stradivari construiu violinos em Cremona, na Itália, entre o fim do século XVII e 1737. Seus instrumentos são considerados por muitos os melhores já feitos, e alguns foram vendidos por mais de 15 milhões de dólares. Teorias tentaram explicar o segredo: a madeira de um período frio, vernizes especiais, tratamentos químicos.

Claudia Fritz, Joseph Curtin e colegas fizeram o teste num quarto de hotel em Indianápolis, com violinistas que participavam de um importante concurso. Para evitar pistas, os instrumentos receberam um leve perfume e os participantes usaram óculos de solda. Eles tocaram e escolheram seu favorito. A preferência pelos antigos não apareceu.

Estudos seguintes, com solistas renomados em Paris e com plateias ouvindo de longe, encontraram resultados parecidos: violinos novos de alta qualidade foram preferidos com frequência igual ou maior. Isso não significa que os Stradivarius sejam ruins — são excelentes —, mas que a diferença é bem menor do que a fama e o preço sugerem.', 'Em testes cegos com vinhos, especialistas às vezes dão notas diferentes ao mesmo vinho servido duas vezes — e notas mais altas quando ouvem que a garrafa é cara.', null, null, 'PNAS, 109(3), 2012', 'musica-e-instrumentos', 1, 'rascunho'
from public.sources s where s.title = 'Player preferences among new and old violins' and s.author is not distinct from 'Claudia Fritz et al.'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'mus-la-440', s.id, 'curiosidade', 'Até o século XX, o “lá” de uma orquestra podia soar bem diferente de uma cidade para outra', 'Hoje, a nota lá central é afinada em 440 vibrações por segundo na maior parte do mundo. Mas, por séculos, cada cidade, igreja ou fabricante de órgãos tinha seu padrão, com variações que chegavam a quase um semitom. Uma conferência internacional em 1939 propôs os 440 Hz, depois adotados como norma ISO.', 'Baixe um afinador gratuito no celular e toque uma nota num instrumento ou cante. Veja quantas vibrações por segundo ela tem — e como uma pequena diferença já soa “desafinada” para o ouvido treinado.', 'O som de uma nota é uma vibração com certa frequência, medida em hertz, ou ciclos por segundo. A escala musical define as relações entre as notas, mas não diz qual deve ser a altura de partida. Sem padrão, músicos e construtores escolhiam valores diferentes. Registros mostram afinações de órgãos e diapasões que iam de cerca de 400 a mais de 460 Hz.

Isso trazia problemas práticos. Cantores reclamavam quando as orquestras subiam a afinação para soar mais brilhantes, e instrumentos de sopro feitos para uma cidade não combinavam com os de outra. A França adotou oficialmente 435 Hz em 1859. Em 1939, uma conferência em Londres recomendou 440 Hz, valor confirmado depois pela Organização Internacional de Normalização.

Ainda há variação: muitas orquestras europeias afinam em 442 ou 443 Hz, e grupos de música antiga usam afinações mais baixas, como 415 Hz. Teorias da internet sobre poderes especiais de 432 Hz não têm base científica.', 'Quando uma orquestra se prepara, o oboísta toca um lá e todos os outros músicos ajustam seus instrumentos por ele — é o último momento antes de o maestro entrar.', null, null, 'ISO 16:1975 — Acoustics: Standard tuning frequency', 'musica-e-instrumentos', 2, 'rascunho'
from public.sources s where s.title = 'ISO 16:1975 — Acoustics: Standard tuning frequency (Standard musical pitch)' and s.author is not distinct from 'International Organization for Standardization'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'mus-cravo-bem-temperado', s.id, 'curiosidade', 'Bach escreveu peças em todas as 24 tonalidades para mostrar uma ideia nova: afinar o teclado para tocar em qualquer tom', 'Nos sistemas de afinação antigos, algumas tonalidades soavam lindas e outras, desafinadas. Para provar que um teclado bem temperado permitia tocar em todas, Johann Sebastian Bach compôs em 1722 O cravo bem temperado: um prelúdio e uma fuga em cada uma das 24 tonalidades maiores e menores.', 'Ouça o Prelúdio em Dó maior, a primeira peça do Cravo bem temperado. É curto, famoso e mostra como Bach transforma um padrão simples de acordes numa pequena viagem harmônica.', 'A física dos intervalos musicais cria um problema. Intervalos “puros”, com proporções simples de frequência, como 3 para 2 na quinta, não se encaixam perfeitamente quando se dá a volta completa pelas 12 notas. Sobra uma pequena diferença, a coma pitagórica. Sistemas antigos de afinação escolhiam deixar algumas tonalidades perfeitas e outras bem ásperas.

Temperar significa distribuir esse erro entre as notas. No temperamento igual, usado hoje, a oitava é dividida em 12 semitons exatamente iguais, cada um com razão de frequência igual à raiz duodécima de 2. Nenhum intervalo é perfeitamente puro, mas todos os tons soam igualmente bem. O príncipe chinês Zhu Zaiyu, em 1584, e o matemático flamengo Simon Stevin calcularam esse sistema de forma independente.

Historiadores discutem se Bach usava exatamente o temperamento igual ou uma afinação “bem temperada” com pequenas diferenças entre os tons. De qualquer modo, a obra mostrou na prática a liberdade de compor e modular por todas as tonalidades.', 'Um teclado eletrônico ou piano moderno vem afinado em temperamento igual. Por isso, você pode tocar a mesma música em qualquer tom, só mudando a posição dos dedos.', null, null, 'Das Wohltemperierte Klavier, BWV 846–869 (1722)', 'musica-e-instrumentos', 3, 'rascunho'
from public.sources s where s.title = 'O cravo bem temperado (Das Wohltemperierte Klavier), livro I' and s.author is not distinct from 'Johann Sebastian Bach'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'nat-formigas-agricultoras', s.id, 'curiosidade', 'As saúvas não comem as folhas que carregam: elas são agricultoras há milhões de anos', 'Aquela fila de formigas levando pedaços de folha não está levando comida. As saúvas mastigam as folhas para adubar uma horta de fungos dentro do formigueiro, e é o fungo que alimenta a colônia. Formigas cultivam fungos há dezenas de milhões de anos, muito antes de qualquer humano plantar um grão.', 'Quando uma solução parecer moderna, procure se a natureza já testou algo parecido. Rotação, adubo e controle de pragas foram inventados muitas vezes antes de nós.', 'As formigas da tribo Attini, que inclui as saúvas (Atta) e as quenquéns (Acromyrmex), dependem de um fungo cultivado. As operárias cortam folhas, levam para câmaras subterrâneas, picam o material em pedaços minúsculos e o usam como substrato. O fungo cresce e produz estruturas ricas em nutrientes que alimentam as larvas e a rainha.

Um estudo genético de Ted Schultz e Seán Brady comparou dezenas de espécies e reconstruiu a história dessa agricultura: ela surgiu há cerca de 50 milhões de anos e passou por várias transições, até chegar às cortadeiras de folhas, que são as agricultoras mais sofisticadas. Quando uma rainha nova sai para fundar uma colônia, leva um pedacinho do fungo na boca, como quem leva sementes na mudança.

A horta tem até controle de pragas: muitas operárias carregam no corpo bactérias que produzem antibióticos contra um fungo parasita. É agricultura com divisão de trabalho, adubo e defensivo, tudo sem cérebro central.', 'Um único formigueiro grande de saúva pode ter milhões de operárias e câmaras de fungo espalhadas por vários metros de profundidade — por isso elas são uma das maiores pragas da agricultura brasileira.', null, null, 'PNAS, 105(14), 2008', 'insetos-construtores', 1, 'rascunho'
from public.sources s where s.title = 'Major evolutionary transitions in ant agriculture' and s.author is not distinct from 'Ted R. Schultz e Seán G. Brady'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'nat-cupinzeiros-caatinga', s.id, 'curiosidade', 'No sertão do Brasil existe uma obra de cupins do tamanho da Grã-Bretanha, com quase 4 mil anos', 'No interior do Nordeste, cerca de 200 milhões de montes de terra se espalham por uma área do tamanho da Grã-Bretanha, todos a uma distância regular uns dos outros. Não são túmulos nem construções humanas: são a terra retirada por cupins ao cavar túneis. Alguns têm quase 4 mil anos e continuam ali.', 'Pequenas ações repetidas por muito tempo geram resultados que ninguém consegue ignorar. Pense em qual hábito seu, mantido por anos, deixaria uma marca visível.', 'Os montes ficam na caatinga e eram conhecidos pelos moradores, mas ficavam escondidos pela vegetação. Quando parte da área foi desmatada para pastagem, imagens de satélite revelaram o padrão: montes de cerca de 2,5 metros de altura e 9 de diâmetro, separados por uns 20 metros, cobrindo aproximadamente 230 mil quilômetros quadrados.

A equipe de Stephen Martin e Roy Funch estudou os montes e mostrou que eles não são ninhos. São o entulho de uma rede gigantesca de túneis cavados pela espécie Syntermes dirus para chegar às folhas caídas sem se expor ao sol e aos predadores. O volume de terra movida é de cerca de 10 quilômetros cúbicos, algo como 4 mil grandes pirâmides de Gizé.

A datação do solo indicou montes com idades entre cerca de 690 e 3.820 anos. O espaçamento regular parece surgir porque colônias vizinhas evitam invadir o território umas das outras.', 'Vista do alto, a paisagem parece um tecido com bolinhas em padrão regular — e cada bolinha é o “resto de obra” de cupins que trabalharam ali por séculos.', null, null, 'Current Biology, 28(22), 2018', 'insetos-construtores', 2, 'rascunho'
from public.sources s where s.title = 'A vast 4,000-year-old spatial pattern of termite mounds' and s.author is not distinct from 'Stephen J. Martin, Roy R. Funch e outros'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'nat-formigas-jangada', s.id, 'curiosidade', 'Quando a água sobe, as formigas-de-fogo viram um barco feito delas mesmas', 'As lava-pés, formigas nativas da América do Sul, sobrevivem a enchentes de um jeito espantoso: milhares se agarram umas às outras e formam uma jangada viva que flutua por dias. As de baixo prendem bolhas de ar entre os pelos, o que deixa a jangada à prova d''água. A rainha e as larvas ficam no meio, protegidas.', 'Em crise, a pergunta útil não é “quem salva quem”, mas “como cada um pode ser parte da estrutura”. Distribua o peso antes que alguém afunde sozinho.', 'Nathan Mlot, Craig Tovey e David Hu, engenheiros do Instituto de Tecnologia da Geórgia, jogaram colônias de formigas-de-fogo (Solenopsis invicta) na água e filmaram o que acontecia. Em cerca de dois minutos, as formigas formavam uma panqueca flutuante. Nenhuma formiga dá ordens: cada uma segue regras simples, como andar sobre as outras até achar um lugar livre na borda e então se agarrar.

O segredo da flutuação é físico. Os pelos minúsculos do corpo das formigas prendem ar, e quando elas se juntam, o conjunto repele a água muito melhor do que uma formiga sozinha. As que ficam por baixo não se afogam porque respiram as bolhas presas.

Essa estratégia evoluiu nas várzeas da América do Sul, onde as cheias são comuns. Hoje a espécie é invasora nos Estados Unidos e em outros países, em parte porque consegue atravessar enchentes que matariam outros insetos.', 'Se você empurra a jangada para baixo da água com um palito, ela volta à superfície quase seca — como um tecido impermeável feito de corpos.', null, null, 'PNAS, 108(19), 2011', 'insetos-construtores', 3, 'rascunho'
from public.sources s where s.title = 'Fire ants self-assemble into waterproof rafts to survive floods' and s.author is not distinct from 'Nathan J. Mlot, Craig A. Tovey e David L. Hu'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'hab-falacia-planejamento', s.id, 'ideia', 'Você sempre acha que vai terminar antes. Existe um nome — e um antídoto — para isso', 'Num estudo clássico, estudantes previram terminar a monografia em cerca de 34 dias; levaram, em média, 55. Mesmo sabendo que já se atrasaram antes, as pessoas imaginam o próximo projeto correndo como no melhor cenário. É a falácia do planejamento. O antídoto é simples: olhe quanto tempo projetos parecidos levaram de verdade.', 'Antes de dar um prazo, responda: “Da última vez que fiz algo parecido, quanto tempo levou?”. Use esse número, não a sua sensação, e acrescente uma folga.', 'Roger Buehler, Dale Griffin e Michael Ross pediram a estudantes de psicologia que estimassem quando terminariam a monografia. Pediram também uma previsão para o caso de “tudo dar errado”. Menos da metade terminou até a data que havia previsto, e muitos passaram até do prazo do pior cenário.

Os pesquisadores descobriram por quê: ao planejar, as pessoas imaginam o futuro passo a passo e quase não pensam nos atrasos do passado. Quando lembram deles, tratam como exceções (“daquela vez fiquei doente”), sem perceber que sempre aparece alguma exceção. Curiosamente, ao estimar o prazo de outra pessoa, somos mais realistas.

Daniel Kahneman chamou o antídoto de “visão de fora”: em vez de imaginar o seu caso, compare com uma classe de casos parecidos. Reformas, obras públicas e softwares costumam atrasar; partir da média real do grupo corrige boa parte do otimismo.', 'Se suas três últimas mudanças de casa levaram duas semanas para ficar arrumadas, não planeje a próxima para um fim de semana — reserve as duas semanas desde o início.', null, null, 'Journal of Personality and Social Psychology, 67(3), 1994', 'tempo-e-futuro', 1, 'rascunho'
from public.sources s where s.title = 'Exploring the "planning fallacy": Why people underestimate their task completion time' and s.author is not distinct from 'Roger Buehler, Dale Griffin e Michael Ross'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'hab-encontrar-eu-futuro', s.id, 'curiosidade', 'Ver o próprio rosto envelhecido fez pessoas guardarem mais dinheiro para a aposentadoria', 'Para o cérebro, o “eu daqui a 30 anos” parece quase um estranho, e é difícil se sacrificar por um estranho. Num experimento, pessoas que viram uma imagem digital do próprio rosto envelhecido separaram mais que o dobro de dinheiro para a aposentadoria do que as que viram o rosto atual.', 'Escreva uma carta para você mesmo daqui a 20 anos, ou imagine em detalhes um dia comum da sua vida nessa idade. Depois decida quanto poupar.', 'Hal Hershfield e colegas partiram de uma descoberta curiosa: quando pensamos no nosso eu futuro, o cérebro reage de um jeito parecido com quando pensamos em outra pessoa. Quanto mais distante esse eu parece, mais fácil é gastar hoje e deixar a conta para “ele”.

No estudo, participantes entravam num ambiente de realidade virtual e se viam num espelho. Para metade, o avatar tinha o rosto atual; para a outra metade, o rosto envelhecido digitalmente. Depois, recebiam uma quantia hipotética de mil dólares para dividir entre gastos imediatos e uma conta de aposentadoria. Quem tinha visto o rosto idoso guardou, em média, mais que o dobro.

A ideia virou ferramenta: empresas de previdência passaram a mostrar fotos envelhecidas nos aplicativos. O mecanismo não é mágico; ele só torna concreto alguém que, sem imagem, fica abstrato demais para ganhar a disputa com o prazer de agora.', 'Em vez de “guardar para a aposentadoria”, pense: “estou pagando o aluguel da versão de mim que vai ter 70 anos”. A pessoa fica mais real que o plano.', null, null, 'Journal of Marketing Research, 48(SPL), 2011', 'tempo-e-futuro', 2, 'rascunho'
from public.sources s where s.title = 'Increasing Saving Behavior Through Age-Progressed Renderings of the Future Self' and s.author is not distinct from 'Hal E. Hershfield, Daniel G. Goldstein e outros'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'hab-sim-agora-droga-depois', s.id, 'pergunta', 'Por que você aceita compromissos daqui a um mês que nunca aceitaria para amanhã?', 'Convite para palestrar daqui a dois meses? “Claro!” Para amanhã? “Impossível, estou lotado.” Pesquisas mostram que acreditamos que o futuro terá mais tempo livre que o presente, embora não pensemos o mesmo sobre dinheiro. Quando o dia chega, a agenda está tão cheia quanto hoje — e vem o arrependimento.', 'Antes de aceitar algo distante, faça o teste: “Eu aceitaria isso se fosse na semana que vem?”. Se a resposta for não, provavelmente a resposta certa também é não.', 'Gal Zauberman e John Lynch compararam como as pessoas avaliam investimentos futuros de tempo e de dinheiro. Ao pensar em gastar dinheiro no futuro, elas são relativamente realistas: sabem que o orçamento do mês que vem será parecido com o deste. Com o tempo é diferente. As pessoas acreditam que daqui a algumas semanas terão mais folga, como se as tarefas fossem desaparecer.

Os pesquisadores chamaram esse efeito de “Sim… droga!”: dizemos sim com facilidade a compromissos distantes e depois lamentamos quando eles chegam. A ilusão vem de enxergar com detalhe as obrigações de hoje, enquanto as do futuro ainda não apareceram na agenda.

O resultado combina com a falácia do planejamento: o futuro parece vazio porque ainda não sabemos o que vai preenchê-lo. Saber disso ajuda a recusar com gentileza, a proteger blocos de tempo e a cobrar compromissos distantes como se fossem próximos.', 'Ao receber um convite para um evento daqui a três meses, imagine que ele será na próxima quinta-feira, com tudo o que você já tem marcado. A decisão muda?', 'Qual compromisso você aceitou meses atrás e hoje gostaria de não ter aceitado?', null, 'Journal of Experimental Psychology: General, 134(1), 2005', 'tempo-e-futuro', 3, 'rascunho'
from public.sources s where s.title = 'Resource Slack and Propensity to Discount Delayed Investments of Time Versus Money' and s.author is not distinct from 'Gal Zauberman e John G. Lynch Jr.'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'filo-kant-imperativo', s.id, 'ideia', 'O teste de Kant: e se todo mundo fizesse o que você está prestes a fazer?', 'Para saber se uma ação é correta, Kant propôs um teste rigoroso: transforme a regra da sua ação numa lei que todos seguiriam. Se o mundo resultante for impossível ou contraditório, a ação é errada. Mentir para conseguir um empréstimo, por exemplo, falha no teste: se todos mentissem, ninguém mais acreditaria em promessas.', 'Diante de um atalho tentador, pergunte: “Se todo mundo fizesse exatamente isso, o atalho ainda funcionaria?”. Se não, você está contando com a honestidade dos outros.', 'Em 1785, Immanuel Kant publicou a Fundamentação da Metafísica dos Costumes. Ele queria um princípio moral que não dependesse de consequências nem de sentimentos, mas da própria razão. Chamou-o de imperativo categórico: categórico porque vale sempre, e não “se você quiser tal coisa”.

O exemplo mais famoso é o da promessa falsa. Alguém precisa de dinheiro e pensa em prometer devolver, sabendo que não vai. Se essa regra valesse para todos, as promessas perderiam o sentido, e a própria mentira deixaria de funcionar. A ação só dá certo porque os outros não fazem o mesmo, e isso revela que ela é injusta.

Kant deu outra formulação: tratar a humanidade, em você e nos outros, sempre como um fim, e nunca apenas como um meio. Usar alguém só como ferramenta, mesmo com bons resultados, desrespeita sua dignidade.', 'Furar a fila só funciona porque os outros respeitam a fila. Se todos furassem, não haveria fila nenhuma para furar — e o teste de Kant mostra o problema.', null, 'Age como se a máxima da tua ação devesse tornar-se, por tua vontade, uma lei universal da natureza.', 'Fundamentação da Metafísica dos Costumes, seção II (1785)', 'filosofos-modernos', 1, 'rascunho'
from public.sources s where s.title = 'Fundamentação da Metafísica dos Costumes' and s.author is not distinct from 'Immanuel Kant'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'filo-hume-ser-dever', s.id, 'ideia', 'Do “é” não sai um “deve”: o salto escondido que Hume encontrou nos argumentos', 'David Hume notou um truque comum: o autor descreve como as coisas são e, de repente, conclui como elas devem ser, sem explicar a passagem. “É natural, logo é certo.” “Sempre foi assim, logo deve continuar.” Para Hume, fatos sozinhos não bastam para criar uma obrigação. Falta sempre uma premissa sobre valores.', 'Quando alguém disser “é assim, então deve ser assim”, pergunte: “Qual é o valor que você está supondo no meio do caminho?”. Muitas discussões se resolvem aí.', 'No Tratado da Natureza Humana, de 1739–1740, Hume escreveu uma observação curta que virou um dos problemas centrais da ética. Ele percebeu que, em muitos sistemas morais, o autor fala por um tempo de fatos — sobre Deus, sobre a sociedade, sobre a natureza humana — e de repente as frases passam a usar “deve” e “não deve”. A mudança é imperceptível, mas muda tudo.

O ponto é lógico: uma conclusão não pode conter algo que as premissas não contêm. Se todas as premissas descrevem fatos, a conclusão também só pode descrever fatos. Para chegar a um “deve”, é preciso uma premissa de valor, mesmo que escondida.

Isso não quer dizer que fatos não importam. Saber que o cigarro causa câncer é essencial para decidir parar de fumar. Mas a decisão depende também de um valor, como “quero viver mais”. Tornar esse valor visível melhora qualquer debate.', '“Animais comem uns aos outros, então não há problema em comer animais.” Pode até ser defensável, mas o argumento precisa de um valor extra — porque animais também fazem coisas que ninguém acha certas.', null, 'De repente fico surpreso ao descobrir que, em vez das cópulas habituais das proposições, é e não é, não encontro nenhuma proposição que não esteja ligada a um deve ou um não deve.', 'Tratado da Natureza Humana, livro III, parte I, seção I (1739–1740)', 'filosofos-modernos', 2, 'rascunho'
from public.sources s where s.title = 'Tratado da Natureza Humana' and s.author is not distinct from 'David Hume'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'filo-mill-dano', s.id, 'ideia', 'A regra de Mill: sua liberdade só pode ser limitada para evitar dano aos outros', 'Em 1859, John Stuart Mill propôs um critério simples para quando a sociedade pode interferir na vida de alguém: só para impedir dano a outras pessoas. O próprio bem do indivíduo não basta. Podemos aconselhar, argumentar e insistir, mas não obrigar um adulto a fazer algo só porque seria melhor para ele.', 'Antes de impor uma regra a alguém, pergunte: “Isso protege outra pessoa ou só reflete o que eu acho melhor para ele?”. No segundo caso, troque a ordem por uma conversa.', 'Sobre a Liberdade foi escrito por Mill com grande colaboração de sua esposa, Harriet Taylor. O livro se preocupa menos com reis e mais com uma tirania nova: a da maioria e da opinião pública, que pode sufocar quem pensa ou vive diferente.

O princípio do dano separa dois tipos de razões. Impedir que alguém fira, engane ou prejudique terceiros é legítimo. Já forçar alguém a ser mais saudável, mais religioso ou mais sensato “para o próprio bem” não é: nesse terreno, o indivíduo é soberano sobre o próprio corpo e a própria mente. Mill defendia também a liberdade de expressão, porque até opiniões erradas ajudam a testar e a entender as certas.

O princípio continua no centro de debates atuais, de leis sobre cinto de segurança a regras de redes sociais. A dificuldade está em definir o que conta como dano, e é aí que as discussões ficam interessantes.', 'Proibir alguém de fumar dentro de um ônibus protege os outros passageiros; proibir alguém de fumar sozinho em casa já seria, para Mill, proteger a pessoa contra si mesma.', null, 'O único propósito pelo qual o poder pode ser legitimamente exercido sobre qualquer membro de uma comunidade civilizada, contra a sua vontade, é impedir dano aos outros.', 'Sobre a Liberdade, capítulo I (1859)', 'filosofos-modernos', 3, 'rascunho'
from public.sources s where s.title = 'Sobre a Liberdade' and s.author is not distinct from 'John Stuart Mill'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'car-diesel-sem-vela', s.id, 'curiosidade', 'O motor diesel não tem vela de ignição: ele esmaga o ar até ficar quente o bastante para pegar fogo', 'No motor a gasolina, uma faísca acende a mistura. No diesel, não existe faísca. O pistão comprime o ar com tanta força que ele passa de 500 °C, e o combustível pega fogo sozinho assim que é injetado. Rudolf Diesel pediu a patente da ideia em 1892, na Alemanha, buscando um motor muito mais eficiente que os da época.', 'Às vezes a melhor solução elimina uma peça em vez de melhorá-la. Diante de um problema, pergunte: “E se esta parte simplesmente não existisse?”.', 'Quando o ar é comprimido rapidamente, ele esquenta; é o mesmo efeito que deixa quente a bomba de encher pneu de bicicleta. Diesel aproveitou isso ao extremo. Os motores diesel comprimem o ar a uma fração muito menor do volume original do que os motores a gasolina, e a temperatura sobe o suficiente para inflamar o combustível sem faísca.

A alta compressão é também o segredo da eficiência: o motor tira mais trabalho de cada gota de combustível. Por isso o diesel dominou caminhões, navios, tratores e geradores. Em compensação, precisa ser mais robusto e pesado para aguentar a pressão, e a queima produz mais óxidos de nitrogênio e fuligem, que exigem filtros e catalisadores.

Rudolf Diesel registrou a patente na Alemanha e depois em outros países, como os Estados Unidos, em 1895. Em 1913, desapareceu ao atravessar o Canal da Mancha num navio, e sua morte nunca foi totalmente explicada.', 'É por isso que, em dias muito frios, motores diesel antigos tinham dificuldade para pegar: o ar gelado não esquentava o suficiente, e eles usavam velas aquecedoras para ajudar na partida.', null, null, 'Patente US 542.846 (1895)', 'motores-que-mudaram', 1, 'rascunho'
from public.sources s where s.title = 'Method of and apparatus for converting heat into work' and s.author is not distinct from 'Rudolf Diesel'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'car-ford-qualquer-cor', s.id, 'curiosidade', '“Qualquer cor, desde que seja preto”: a frase de Henry Ford que explica a produção em massa', 'Em 1909, Henry Ford anunciou que faria um só modelo, o Model T, com chassi idêntico para todos. A famosa frase sobre a cor resume a aposta: menos opções, mais velocidade e preço menor. Com a linha de montagem móvel, de 1913, o tempo para montar um chassi caiu de mais de 12 horas para cerca de uma hora e meia.', 'Se você quer fazer mais com menos, comece cortando variações. Padronize o que se repete e guarde a criatividade para o que realmente muda.', 'Antes de Ford, carros eram montados quase como móveis de luxo: uma equipe trabalhava em volta de cada veículo. Ford e seus engenheiros inverteram a lógica. O carro passou a se mover numa esteira, e cada trabalhador fazia sempre a mesma tarefa, com as peças chegando até ele. Peças intercambiáveis, feitas com precisão, tornaram isso possível.

O efeito foi enorme. O Model T, lançado em 1908, ficou cada vez mais barato e se tornou o carro mais vendido do mundo por décadas. Em 1914 Ford passou a pagar 5 dólares por dia, quase o dobro do comum, para reduzir a rotatividade dos operários, que achavam o trabalho exaustivo e repetitivo.

A rigidez também foi sua fraqueza. Nos anos 1920, a General Motors passou a oferecer cores, modelos e mudanças anuais, e conquistou o público. Ford teve de fechar fábricas para lançar um carro novo.', 'Redes de fast-food usam a mesma lógica: cardápio curto, etapas padronizadas e cada funcionário numa estação. A variedade fica no molho, não no processo.', null, 'Qualquer cliente pode ter um carro pintado da cor que quiser, desde que seja preto.', 'My Life and Work, capítulo IV (1922)', 'motores-que-mudaram', 2, 'rascunho'
from public.sources s where s.title = 'My Life and Work' and s.author is not distinct from 'Henry Ford e Samuel Crowther'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'car-proalcool', s.id, 'curiosidade', 'Nos anos 1980, quase todo carro novo vendido no Brasil andava só a álcool', 'Depois do choque do petróleo, em 1973, o Brasil criou o Proálcool, em 1975, para trocar gasolina importada por etanol de cana. Deu tão certo que, em meados dos anos 1980, a grande maioria dos carros novos era movida a álcool. Depois veio uma crise de abastecimento, a confiança desabou, e a solução só voltou com o carro flex.', 'Antes de apostar tudo numa única opção, pergunte o que acontece se ela faltar. Flexibilidade costuma valer mais que a escolha perfeita.', 'Em 1973, os países exportadores de petróleo reduziram a oferta e o preço do barril disparou. O Brasil importava a maior parte do petróleo que consumia e viu a conta externa explodir. A resposta foi o Programa Nacional do Álcool, criado por decreto em novembro de 1975, com financiamento para destilarias e incentivo ao uso do etanol.

No começo, o álcool era misturado à gasolina. Com o segundo choque do petróleo, em 1979, chegaram os carros movidos só a etanol, e as vendas explodiram. Só que, no fim dos anos 1980, o preço do açúcar subiu, usinas preferiram produzir açúcar e faltou álcool nos postos. Quem tinha carro a álcool ficou sem combustível, e as vendas despencaram.

A lição veio em 2003, com o carro flex, capaz de usar qualquer mistura de gasolina e etanol. Hoje a maioria dos carros novos no Brasil é flex, e o motorista escolhe na bomba.', 'A regra prática que muitos usam no posto — etanol compensa se custar até cerca de 70% do preço da gasolina — vem do fato de o etanol render menos quilômetros por litro.', null, null, 'Decreto nº 76.593, de 14 de novembro de 1975', 'motores-que-mudaram', 3, 'rascunho'
from public.sources s where s.title = 'Decreto nº 76.593, de 14 de novembro de 1975 (institui o Programa Nacional do Álcool)' and s.author is not distinct from 'Presidência da República'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'arte-maos-rupestres', s.id, 'curiosidade', 'As mãos pintadas nas cavernas da pré-história eram, em grande parte, mãos de mulheres', 'Por décadas, imaginou-se que a arte das cavernas era obra de caçadores homens. Um arqueólogo mediu as mãos carimbadas nas paredes de cavernas na França e na Espanha, comparando o comprimento dos dedos, e concluiu que cerca de três quartos delas pertenciam a mulheres. A suposição tinha sido feita sem olhar os dados.', 'Quando uma história “óbvia” sobre o passado não tiver evidência, desconfie. Pergunte: “Como sabemos disso?” — e veja se alguém realmente mediu.', 'Os estêncis de mãos estão entre as imagens mais antigas da humanidade. Alguém apoiava a mão na rocha e soprava pigmento em volta, deixando a silhueta. Dean Snow, arqueólogo da Universidade Estadual da Pensilvânia, analisou 32 desses estêncis em oito cavernas da França e da Espanha.

Ele usou uma característica conhecida: em média, homens e mulheres têm proporções diferentes entre os dedos indicador e anelar e no tamanho da mão. Com um modelo baseado em mãos de pessoas atuais de origem europeia, ele classificou 24 dos 32 estêncis como femininos. O método tem margem de erro, e outros pesquisadores discutem os detalhes, mas o resultado desmontou a ideia de que só homens pintavam.

A descoberta é um lembrete de como projetamos o presente no passado. A imagem do caçador artista solitário dizia mais sobre quem escrevia a história do que sobre quem pintou as paredes.', 'Na Cueva de las Manos, na Argentina, centenas de mãos se sobrepõem numa parede — incluindo mãos pequenas, que provavelmente eram de crianças.', null, null, 'American Antiquity, 78(4), 2013', 'arte-das-cavernas', 1, 'rascunho'
from public.sources s where s.title = 'Sexual Dimorphism in European Upper Paleolithic Cave Art' and s.author is not distinct from 'Dean R. Snow'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'arte-serra-capivara', s.id, 'curiosidade', 'No Piauí está um dos maiores conjuntos de pinturas rupestres das Américas', 'O Parque Nacional da Serra da Capivara, no sul do Piauí, tem centenas de sítios arqueológicos com pinturas nas rochas: cenas de caça, danças, sexo, rituais e animais, alguns já extintos. Segundo a UNESCO, que o declarou Patrimônio Mundial em 1991, algumas pinturas têm mais de 25 mil anos. É um dos lugares que desafiam a história da chegada humana às Américas.', 'Antes de planejar uma viagem para ver arte antiga na Europa, olhe o mapa do Brasil. Muito do que procuramos lá fora tem equivalente — às vezes mais antigo — aqui.', 'O parque foi criado em 1979, depois de pesquisas lideradas pela arqueóloga Niède Guidon, que dedicou a vida à região. A UNESCO descreve mais de 300 sítios arqueológicos, a maioria com pinturas e gravuras, muitas delas em abrigos sob rochas de arenito.

As pinturas mostram a vida de grupos humanos com riqueza de detalhes: pessoas em fila, figuras em torno de árvores, caçadas a veados e capivaras. Algumas escavações produziram datações muito antigas, acima de 30 mil anos, que contrariam a teoria de que os humanos chegaram às Américas só há cerca de 13 mil anos. Essas datas ainda geram debate entre arqueólogos, e é justamente isso que torna o lugar tão importante.

O parque fica na caatinga, entre São Raimundo Nonato e cidades vizinhas, e tem um museu dedicado ao homem americano. Mesmo assim, recebe muito menos visitantes do que merece.', 'Uma das cenas mais famosas mostra figuras humanas em volta de uma árvore, como numa celebração — uma “fotografia” de um momento social com milhares de anos.', null, null, 'UNESCO, Patrimônio Mundial nº 606 (1991)', 'arte-das-cavernas', 2, 'rascunho'
from public.sources s where s.title = 'Serra da Capivara National Park' and s.author is not distinct from 'UNESCO World Heritage Centre'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();
insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status)
select 'arte-lascaux-respiracao', s.id, 'curiosidade', 'A caverna de Lascaux foi fechada ao público porque a respiração dos visitantes estava destruindo as pinturas', 'Em 1940, jovens franceses encontraram uma caverna com centenas de figuras de animais pintadas há cerca de 17 mil anos. Aberta ao público em 1948, Lascaux recebia mais de mil pessoas por dia. O gás carbônico, o calor e a umidade da respiração fizeram surgir fungos e manchas. Em 1963, ela foi fechada. Hoje, os visitantes veem réplicas.', 'O que é precioso pode ser destruído pelo próprio amor que recebe. Pense no que, na sua vida, precisa de menos uso e mais cuidado para durar.', 'A caverna fica no vale do Vézère, no sudoeste da França, e é o destaque de um conjunto de sítios pré-históricos que a UNESCO declarou Patrimônio Mundial em 1979. As paredes trazem cavalos, touros, cervos e figuras misteriosas, pintadas com pigmentos minerais e muita habilidade no uso do relevo da rocha.

Depois da abertura ao público, a multidão mudou o clima interno. A respiração aumentou o gás carbônico e a umidade, a iluminação favoreceu o crescimento de algas e fungos, e manchas verdes começaram a aparecer. O governo francês fechou a caverna em 1963. Mesmo assim, ela continuou sofrendo ataques de micro-organismos décadas depois, em parte por intervenções humanas mal planejadas.

A solução foi copiar. Lascaux II, uma réplica de parte da caverna, abriu em 1983. Hoje há réplicas ainda mais completas, como Lascaux IV, que permitem ver as pinturas sem colocar o original em risco.', 'O mesmo dilema aparece em praias, trilhas e museus: limitar visitantes, cobrar ingresso ou criar cópias são formas de proteger o que todos querem ver.', null, null, 'UNESCO, Patrimônio Mundial nº 85 (1979)', 'arte-das-cavernas', 3, 'rascunho'
from public.sources s where s.title = 'Prehistoric Sites and Decorated Caves of the Vézère Valley' and s.author is not distinct from 'UNESCO World Heritage Centre'
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, updated_at = now();

delete from public.idea_topics where idea_id in ('filo-vida-examinada', 'filo-caverna', 'filo-virtude-habito', 'esto-dicotomia-controle', 'esto-manha-marco-aurelio', 'esto-brevidade-vida', 'psi-taco-bola', 'psi-2-4-6', 'psi-se-entao', 'hist-gutenberg', 'hist-peste-salarios', 'hist-fusos-ferrovias', 'cien-semmelweis', 'cien-eratostenes', 'cien-penicilina', 'mec-alavanca', 'mec-engrenagens', 'mec-roda-atrito', 'car-quatro-tempos', 'car-cambio', 'car-freio-regenerativo', 'din-juros-compostos', 'din-inflacao', 'din-reserva-emergencia', 'neg-alfinetes', 'neg-vantagem-comparativa', 'neg-janela-quebrada', 'com-ethos-pathos-logos', 'com-rogers-parafrasear', 'com-piramide', 'hab-loop', 'hab-66-dias', 'hab-ambiente', 'fe-agostinho-inquieto', 'fe-pascal-quarto', 'fe-eclesiastes-tempo', 'sau-sono-memoria', 'sau-150-minutos', 'sau-caminhar-refeicao', 'nat-oxigenio-oceano', 'nat-polinizadores', 'nat-cores-outono', 'tec-pacotes', 'tec-gps-relatividade', 'tec-chave-publica', 'arte-perspectiva', 'arte-tubo-tinta', 'arte-van-gogh-voz', 'lin-arabe-portugues', 'lin-curva-esquecimento', 'lin-input-compreensivel', 'dia-gelo-flutua', 'dia-cebola-choro', 'dia-micro-ondas', 'psi-efeito-holofote', 'psi-aversao-perda', 'psi-efeito-ikea', 'hist-lind-escorbuto', 'hist-john-snow-bomba', 'hist-ano-sem-verao', 'cien-ceu-azul', 'cien-por-do-sol', 'cien-mar-salgado', 'din-efeito-diderot', 'din-ancoragem', 'din-experiencias-coisas', 'tec-qr-code-go', 'tec-bateria-litio', 'tec-wifi-micro-ondas', 'com-pico-fim', 'com-mera-exposicao', 'com-efeito-tropeco', 'esto-sofrer-imaginacao', 'esto-opinioes-perturbam', 'esto-obstaculo-caminho', 'fe-frankl-sentido', 'fe-gratidao-estudo', 'fe-ora-et-labora', 'arte-mona-lisa-roubo', 'arte-azul-ultramarino', 'arte-michelangelo-teto', 'lin-tupi-portugues', 'lin-ok-origem', 'lin-efeito-lingua-estrangeira', 'mec-asa-aviao', 'car-freio-abs', 'car-sulcos-pneu', 'sau-cafeina-meia-vida', 'sau-oito-copos', 'sau-respiracao-lenta', 'filo-navio-teseu', 'filo-navalha-ockham', 'filo-galinha-russell', 'neg-lei-parkinson', 'neg-principio-peter', 'neg-lei-goodhart-ratos', 'nat-polvo-tres-coracoes', 'nat-tardigrados-espaco', 'nat-corvos-ferramentas', 'hab-regra-dois-minutos', 'hab-custo-troca-tarefa', 'hab-pomodoro', 'cien-bacterias-corpo', 'cien-poeira-estrelas', 'cien-atomo-vazio', 'dia-pao-geladeira', 'dia-maca-escurece', 'dia-pipoca-estoura', 'hist-tordesilhas', 'hist-revolta-vacina', 'hist-brasilia-constituicao', 'com-efeito-ben-franklin', 'com-mito-mehrabian', 'com-historias-estatisticas', 'cien-luz-passado', 'cien-iss-16-nasceres', 'cien-voyager-disco', 'din-custo-afundado', 'din-efeito-chamariz', 'din-contabilidade-mental', 'sau-luz-manha', 'sau-cochilo-nasa', 'sau-quarto-fresco', 'mec-geladeira-calor', 'mec-panela-pressao', 'mec-ar-inverter', 'psi-marshmallow-revisto', 'psi-placebo-aberto', 'psi-dunning-kruger', 'hist-muralha-espaco', 'hist-vikings-chifres', 'hist-napoleao-altura', 'nat-danca-abelhas', 'nat-golfinhos-nomes', 'nat-elefantes-infrassom', 'tec-teste-turing', 'tec-lei-moore', 'tec-primeiro-bug', 'arte-arrepio-musica', 'arte-musica-chiclete', 'arte-efeito-mozart', 'lin-voce-vossa-merce', 'lin-cair-ficha', 'lin-salario-sal', 'filo-epicuro-prazer', 'filo-diogenes-sol', 'filo-montaigne-morrer', 'cien-jenner-vacina', 'cien-erradicacao-variola', 'cien-insulina-patente', 'neg-kodak-camera-digital', 'neg-toyota-andon', 'neg-velcro-carrapicho', 'nat-zebras-listras', 'nat-flamingos-rosa', 'nat-camaleao-cristais', 'tec-senha-longa', 'tec-dois-fatores', 'tec-engenharia-social', 'hab-recomeco', 'hab-tentacao-agrupada', 'hab-poupar-amanha', 'car-etanol-70', 'car-cidade-consumo', 'car-turbo', 'psi-asch-linhas', 'psi-efeito-espectador', 'psi-pigmaliao', 'nat-rios-voadores', 'nat-encontro-aguas', 'nat-pantanal-pulso', 'arte-machado-defunto', 'arte-quixote-moinhos', 'arte-23-abril', 'din-selic', 'din-plano-real-urv', 'din-rotativo-cartao', 'fe-salmo-lamento', 'fe-shabat-descanso', 'fe-meditacao-evidencia', 'mat-paradoxo-aniversario', 'mat-monty-hall', 'mat-lei-benford', 'avi-gimli-planador', 'avi-janelas-redondas', 'avi-altitude-cruzeiro', 'arte-monet-catarata', 'arte-degas-retina', 'arte-el-greco-astigmatismo', 'sau-passos-dia', 'sau-forca-preensao', 'sau-exercicio-depressao', 'esto-stockdale', 'esto-terapia-cognitiva', 'esto-marco-peste', 'lin-bebes-cidadaos-mundo', 'lin-bebes-tela-vs-pessoa', 'lin-turnos-conversa', 'nat-mimosa-memoria', 'nat-girassol-relogio', 'nat-plantas-ouvem-lagarta', 'bra-santos-dumont-14bis', 'bra-landell-moura', 'bra-urna-eletronica', 'mem-paciente-hm', 'mem-taxistas-londres', 'mem-efeito-teste', 'num-wald-avioes', 'num-paradoxo-simpson', 'num-nightingale-grafico', 'com-porque-langer', 'com-pe-na-porta', 'com-porta-na-cara', 'fe-bom-samaritano-pressa', 'fe-regra-de-ouro', 'fe-gastar-com-outros', 'din-pedras-yap', 'din-papel-moeda-china', 'din-pix-revolucao', 'sono-rem-descoberta', 'sono-limpeza-cerebro', 'sono-acordado-alcool', 'eng-tacoma-narrows', 'eng-torre-pisa', 'eng-dilatacao-eiffel', 'mat-favo-hexagonal', 'mat-fibonacci-girassol', 'mat-litoral-infinito', 'emo-sorriso-duchenne', 'emo-caneta-dentes', 'emo-pose-poder', 'terra-krakatoa-som', 'terra-wegener-deriva', 'terra-lisboa-1755', 'mito-estalar-dedos', 'mito-acucar-hiperatividade', 'mito-10-por-cento', 'fe-francisco-cantico', 'fe-teresa-nada-te-turbe', 'fe-noite-escura', 'cons-paradoxo-escolha', 'cons-preco-nove', 'cons-musica-mercado', 'obj-codigo-barras', 'obj-ziper', 'obj-post-it', 'lin-esperanto', 'lin-libras', 'lin-sinais-nicaragua', 'mar-challenger-deep', 'mar-bioluminescencia', 'mar-baleia-azul-coracao', 'ori-tao-agua', 'ori-zhuangzi-borboleta', 'ori-segunda-flecha', 'pet-caes-apontar', 'pet-olhar-ocitocina', 'pet-gatos-nome', 'ant-piramides-trabalhadores', 'ant-concreto-romano', 'ant-arquimedes-eureka', 'corpo-bocejo-contagioso', 'corpo-soluco-girino', 'corpo-espirro-sol', 'cor-purpura-tiro', 'cor-azul-prussia', 'cor-verde-arsenico', 'med-eter-1846', 'med-raio-x', 'med-estetoscopio', 'fis-arco-iris', 'fis-noite-escura-olbers', 'fis-choque-estatico', 'bra-corte-1808', 'bra-lei-aurea', 'bra-revolta-chibata', 'psi-ilusao-transparencia', 'psi-ponto-cego-vies', 'psi-falso-consenso', 'ceu-eclipse-sobral', 'ceu-plutao-rebaixado', 'ceu-halley-1910', 'din-regra-72', 'din-calculadora-cidadao', 'din-sem-juros-desconto', 'car-cinto-tres-pontos', 'car-airbag', 'car-eletrico-arrancada', 'esto-zenao-naufragio', 'esto-seneca-ira', 'esto-vista-de-cima', 'hab-monitorar-progresso', 'hab-ser-eleitor', 'hab-contrato-compromisso', 'neg-primeira-oferta', 'neg-oferta-precisa', 'neg-batna', 'lin-bilinguismo-demencia', 'lin-piraha-numeros', 'lin-azuis-russos', 'dia-qwerty', 'dia-teclado-telefone', 'dia-horario-verao', 'filo-quarto-chines', 'filo-dilema-bonde', 'filo-maquina-experiencias', 'fe-filho-prodigo', 'fe-parabola-talentos', 'fe-oferta-viuva', 'psi-efeito-halo', 'psi-efeito-forer', 'psi-enquadramento-carne', 'mig-andorinha-artica', 'mig-enguias-sargacos', 'mig-monarca-geracoes', 'net-primeira-mensagem-lo', 'net-email-arroba', 'net-www-vago', 'car-pneu-frio', 'car-curva-velocidade', 'car-distancia-frenagem', 'esp-mao-quente', 'esp-goleiro-pula', 'esp-cor-vermelha', 'coop-tragedia-comuns', 'coop-ostrom', 'coop-olho-por-olho', 'cine-efeito-kuleshov', 'cine-trem-lumiere', 'cine-muybridge-cavalo', 'fel-dinheiro-75-mil', 'fel-comprar-tempo', 'fel-avaliacao-vs-emocao', 'corpo-pressao-12-8', 'corpo-imc-quetelet', 'corpo-37-graus', 'mus-stradivarius-cego', 'mus-la-440', 'mus-cravo-bem-temperado', 'nat-formigas-agricultoras', 'nat-cupinzeiros-caatinga', 'nat-formigas-jangada', 'hab-falacia-planejamento', 'hab-encontrar-eu-futuro', 'hab-sim-agora-droga-depois', 'filo-kant-imperativo', 'filo-hume-ser-dever', 'filo-mill-dano', 'car-diesel-sem-vela', 'car-ford-qualquer-cor', 'car-proalcool', 'arte-maos-rupestres', 'arte-serra-capivara', 'arte-lascaux-respiracao');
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
  ('dia-micro-ondas', 'ciencia', 2),
  ('psi-efeito-holofote', 'psicologia', 0),
  ('psi-efeito-holofote', 'comunicacao', 1),
  ('psi-aversao-perda', 'psicologia', 0),
  ('psi-aversao-perda', 'dinheiro', 1),
  ('psi-aversao-perda', 'negocios', 2),
  ('psi-efeito-ikea', 'psicologia', 0),
  ('psi-efeito-ikea', 'negocios', 1),
  ('hist-lind-escorbuto', 'historia', 0),
  ('hist-lind-escorbuto', 'ciencia', 1),
  ('hist-lind-escorbuto', 'saude-do-corpo', 2),
  ('hist-john-snow-bomba', 'historia', 0),
  ('hist-john-snow-bomba', 'ciencia', 1),
  ('hist-john-snow-bomba', 'saude-do-corpo', 2),
  ('hist-ano-sem-verao', 'historia', 0),
  ('hist-ano-sem-verao', 'natureza', 1),
  ('hist-ano-sem-verao', 'arte', 2),
  ('cien-ceu-azul', 'ciencia', 0),
  ('cien-ceu-azul', 'natureza', 1),
  ('cien-ceu-azul', 'curiosidades-do-dia-a-dia', 2),
  ('cien-por-do-sol', 'ciencia', 0),
  ('cien-por-do-sol', 'natureza', 1),
  ('cien-mar-salgado', 'ciencia', 0),
  ('cien-mar-salgado', 'natureza', 1),
  ('cien-mar-salgado', 'curiosidades-do-dia-a-dia', 2),
  ('din-efeito-diderot', 'dinheiro', 0),
  ('din-efeito-diderot', 'filosofia', 1),
  ('din-efeito-diderot', 'habitos', 2),
  ('din-ancoragem', 'dinheiro', 0),
  ('din-ancoragem', 'psicologia', 1),
  ('din-ancoragem', 'negocios', 2),
  ('din-experiencias-coisas', 'dinheiro', 0),
  ('din-experiencias-coisas', 'psicologia', 1),
  ('tec-qr-code-go', 'tecnologia', 0),
  ('tec-qr-code-go', 'historia', 1),
  ('tec-qr-code-go', 'curiosidades-do-dia-a-dia', 2),
  ('tec-bateria-litio', 'tecnologia', 0),
  ('tec-bateria-litio', 'curiosidades-do-dia-a-dia', 1),
  ('tec-wifi-micro-ondas', 'tecnologia', 0),
  ('tec-wifi-micro-ondas', 'ciencia', 1),
  ('tec-wifi-micro-ondas', 'curiosidades-do-dia-a-dia', 2),
  ('com-pico-fim', 'comunicacao', 0),
  ('com-pico-fim', 'psicologia', 1),
  ('com-pico-fim', 'negocios', 2),
  ('com-mera-exposicao', 'comunicacao', 0),
  ('com-mera-exposicao', 'psicologia', 1),
  ('com-mera-exposicao', 'negocios', 2),
  ('com-efeito-tropeco', 'comunicacao', 0),
  ('com-efeito-tropeco', 'psicologia', 1),
  ('esto-sofrer-imaginacao', 'estoicismo', 0),
  ('esto-sofrer-imaginacao', 'psicologia', 1),
  ('esto-sofrer-imaginacao', 'filosofia', 2),
  ('esto-opinioes-perturbam', 'estoicismo', 0),
  ('esto-opinioes-perturbam', 'psicologia', 1),
  ('esto-opinioes-perturbam', 'filosofia', 2),
  ('esto-obstaculo-caminho', 'estoicismo', 0),
  ('esto-obstaculo-caminho', 'filosofia', 1),
  ('esto-obstaculo-caminho', 'habitos', 2),
  ('fe-frankl-sentido', 'fe-e-espiritualidade', 0),
  ('fe-frankl-sentido', 'psicologia', 1),
  ('fe-frankl-sentido', 'historia', 2),
  ('fe-gratidao-estudo', 'fe-e-espiritualidade', 0),
  ('fe-gratidao-estudo', 'psicologia', 1),
  ('fe-gratidao-estudo', 'habitos', 2),
  ('fe-ora-et-labora', 'fe-e-espiritualidade', 0),
  ('fe-ora-et-labora', 'habitos', 1),
  ('fe-ora-et-labora', 'historia', 2),
  ('arte-mona-lisa-roubo', 'arte', 0),
  ('arte-mona-lisa-roubo', 'historia', 1),
  ('arte-azul-ultramarino', 'arte', 0),
  ('arte-azul-ultramarino', 'historia', 1),
  ('arte-azul-ultramarino', 'ciencia', 2),
  ('arte-michelangelo-teto', 'arte', 0),
  ('arte-michelangelo-teto', 'historia', 1),
  ('lin-tupi-portugues', 'linguas', 0),
  ('lin-tupi-portugues', 'historia', 1),
  ('lin-ok-origem', 'linguas', 0),
  ('lin-ok-origem', 'historia', 1),
  ('lin-ok-origem', 'curiosidades-do-dia-a-dia', 2),
  ('lin-efeito-lingua-estrangeira', 'linguas', 0),
  ('lin-efeito-lingua-estrangeira', 'psicologia', 1),
  ('mec-asa-aviao', 'mecanica', 0),
  ('mec-asa-aviao', 'ciencia', 1),
  ('mec-asa-aviao', 'tecnologia', 2),
  ('car-freio-abs', 'carros-e-motores', 0),
  ('car-freio-abs', 'mecanica', 1),
  ('car-freio-abs', 'ciencia', 2),
  ('car-sulcos-pneu', 'carros-e-motores', 0),
  ('car-sulcos-pneu', 'mecanica', 1),
  ('sau-cafeina-meia-vida', 'saude-do-corpo', 0),
  ('sau-cafeina-meia-vida', 'ciencia', 1),
  ('sau-cafeina-meia-vida', 'habitos', 2),
  ('sau-oito-copos', 'saude-do-corpo', 0),
  ('sau-oito-copos', 'curiosidades-do-dia-a-dia', 1),
  ('sau-respiracao-lenta', 'saude-do-corpo', 0),
  ('sau-respiracao-lenta', 'psicologia', 1),
  ('sau-respiracao-lenta', 'habitos', 2),
  ('filo-navio-teseu', 'filosofia', 0),
  ('filo-navalha-ockham', 'filosofia', 0),
  ('filo-navalha-ockham', 'ciencia', 1),
  ('filo-galinha-russell', 'filosofia', 0),
  ('filo-galinha-russell', 'ciencia', 1),
  ('filo-galinha-russell', 'dinheiro', 2),
  ('neg-lei-parkinson', 'negocios', 0),
  ('neg-lei-parkinson', 'habitos', 1),
  ('neg-principio-peter', 'negocios', 0),
  ('neg-principio-peter', 'psicologia', 1),
  ('neg-lei-goodhart-ratos', 'negocios', 0),
  ('neg-lei-goodhart-ratos', 'historia', 1),
  ('neg-lei-goodhart-ratos', 'psicologia', 2),
  ('nat-polvo-tres-coracoes', 'natureza', 0),
  ('nat-polvo-tres-coracoes', 'ciencia', 1),
  ('nat-tardigrados-espaco', 'natureza', 0),
  ('nat-tardigrados-espaco', 'ciencia', 1),
  ('nat-corvos-ferramentas', 'natureza', 0),
  ('nat-corvos-ferramentas', 'ciencia', 1),
  ('hab-regra-dois-minutos', 'habitos', 0),
  ('hab-regra-dois-minutos', 'negocios', 1),
  ('hab-custo-troca-tarefa', 'habitos', 0),
  ('hab-custo-troca-tarefa', 'psicologia', 1),
  ('hab-pomodoro', 'habitos', 0),
  ('hab-pomodoro', 'negocios', 1),
  ('cien-bacterias-corpo', 'ciencia', 0),
  ('cien-bacterias-corpo', 'saude-do-corpo', 1),
  ('cien-poeira-estrelas', 'ciencia', 0),
  ('cien-poeira-estrelas', 'natureza', 1),
  ('cien-atomo-vazio', 'ciencia', 0),
  ('dia-pao-geladeira', 'curiosidades-do-dia-a-dia', 0),
  ('dia-pao-geladeira', 'ciencia', 1),
  ('dia-maca-escurece', 'curiosidades-do-dia-a-dia', 0),
  ('dia-maca-escurece', 'ciencia', 1),
  ('dia-maca-escurece', 'natureza', 2),
  ('dia-pipoca-estoura', 'curiosidades-do-dia-a-dia', 0),
  ('dia-pipoca-estoura', 'ciencia', 1),
  ('hist-tordesilhas', 'historia', 0),
  ('hist-revolta-vacina', 'historia', 0),
  ('hist-revolta-vacina', 'saude-do-corpo', 1),
  ('hist-revolta-vacina', 'ciencia', 2),
  ('hist-brasilia-constituicao', 'historia', 0),
  ('hist-brasilia-constituicao', 'arte', 1),
  ('com-efeito-ben-franklin', 'comunicacao', 0),
  ('com-efeito-ben-franklin', 'psicologia', 1),
  ('com-mito-mehrabian', 'comunicacao', 0),
  ('com-mito-mehrabian', 'psicologia', 1),
  ('com-historias-estatisticas', 'comunicacao', 0),
  ('com-historias-estatisticas', 'negocios', 1),
  ('cien-luz-passado', 'ciencia', 0),
  ('cien-luz-passado', 'natureza', 1),
  ('cien-iss-16-nasceres', 'ciencia', 0),
  ('cien-iss-16-nasceres', 'tecnologia', 1),
  ('cien-voyager-disco', 'ciencia', 0),
  ('cien-voyager-disco', 'tecnologia', 1),
  ('cien-voyager-disco', 'historia', 2),
  ('din-custo-afundado', 'dinheiro', 0),
  ('din-custo-afundado', 'psicologia', 1),
  ('din-custo-afundado', 'negocios', 2),
  ('din-efeito-chamariz', 'dinheiro', 0),
  ('din-efeito-chamariz', 'negocios', 1),
  ('din-efeito-chamariz', 'psicologia', 2),
  ('din-contabilidade-mental', 'dinheiro', 0),
  ('din-contabilidade-mental', 'psicologia', 1),
  ('sau-luz-manha', 'saude-do-corpo', 0),
  ('sau-luz-manha', 'habitos', 1),
  ('sau-luz-manha', 'ciencia', 2),
  ('sau-cochilo-nasa', 'saude-do-corpo', 0),
  ('sau-cochilo-nasa', 'habitos', 1),
  ('sau-cochilo-nasa', 'ciencia', 2),
  ('sau-quarto-fresco', 'saude-do-corpo', 0),
  ('sau-quarto-fresco', 'habitos', 1),
  ('mec-geladeira-calor', 'mecanica', 0),
  ('mec-geladeira-calor', 'ciencia', 1),
  ('mec-geladeira-calor', 'curiosidades-do-dia-a-dia', 2),
  ('mec-panela-pressao', 'mecanica', 0),
  ('mec-panela-pressao', 'ciencia', 1),
  ('mec-panela-pressao', 'curiosidades-do-dia-a-dia', 2),
  ('mec-ar-inverter', 'mecanica', 0),
  ('mec-ar-inverter', 'tecnologia', 1),
  ('mec-ar-inverter', 'dinheiro', 2),
  ('psi-marshmallow-revisto', 'psicologia', 0),
  ('psi-marshmallow-revisto', 'ciencia', 1),
  ('psi-placebo-aberto', 'psicologia', 0),
  ('psi-placebo-aberto', 'saude-do-corpo', 1),
  ('psi-placebo-aberto', 'ciencia', 2),
  ('psi-dunning-kruger', 'psicologia', 0),
  ('psi-dunning-kruger', 'habitos', 1),
  ('hist-muralha-espaco', 'historia', 0),
  ('hist-muralha-espaco', 'ciencia', 1),
  ('hist-muralha-espaco', 'curiosidades-do-dia-a-dia', 2),
  ('hist-vikings-chifres', 'historia', 0),
  ('hist-vikings-chifres', 'arte', 1),
  ('hist-napoleao-altura', 'historia', 0),
  ('hist-napoleao-altura', 'curiosidades-do-dia-a-dia', 1),
  ('nat-danca-abelhas', 'natureza', 0),
  ('nat-danca-abelhas', 'comunicacao', 1),
  ('nat-danca-abelhas', 'ciencia', 2),
  ('nat-golfinhos-nomes', 'natureza', 0),
  ('nat-golfinhos-nomes', 'comunicacao', 1),
  ('nat-golfinhos-nomes', 'ciencia', 2),
  ('nat-elefantes-infrassom', 'natureza', 0),
  ('nat-elefantes-infrassom', 'comunicacao', 1),
  ('nat-elefantes-infrassom', 'ciencia', 2),
  ('tec-teste-turing', 'tecnologia', 0),
  ('tec-teste-turing', 'filosofia', 1),
  ('tec-teste-turing', 'historia', 2),
  ('tec-lei-moore', 'tecnologia', 0),
  ('tec-lei-moore', 'negocios', 1),
  ('tec-lei-moore', 'historia', 2),
  ('tec-primeiro-bug', 'tecnologia', 0),
  ('tec-primeiro-bug', 'historia', 1),
  ('tec-primeiro-bug', 'curiosidades-do-dia-a-dia', 2),
  ('arte-arrepio-musica', 'arte', 0),
  ('arte-arrepio-musica', 'psicologia', 1),
  ('arte-arrepio-musica', 'ciencia', 2),
  ('arte-musica-chiclete', 'arte', 0),
  ('arte-musica-chiclete', 'psicologia', 1),
  ('arte-efeito-mozart', 'arte', 0),
  ('arte-efeito-mozart', 'psicologia', 1),
  ('arte-efeito-mozart', 'ciencia', 2),
  ('lin-voce-vossa-merce', 'linguas', 0),
  ('lin-voce-vossa-merce', 'historia', 1),
  ('lin-cair-ficha', 'linguas', 0),
  ('lin-cair-ficha', 'historia', 1),
  ('lin-cair-ficha', 'tecnologia', 2),
  ('lin-salario-sal', 'linguas', 0),
  ('lin-salario-sal', 'historia', 1),
  ('lin-salario-sal', 'dinheiro', 2),
  ('filo-epicuro-prazer', 'filosofia', 0),
  ('filo-epicuro-prazer', 'habitos', 1),
  ('filo-epicuro-prazer', 'dinheiro', 2),
  ('filo-diogenes-sol', 'filosofia', 0),
  ('filo-diogenes-sol', 'historia', 1),
  ('filo-montaigne-morrer', 'filosofia', 0),
  ('filo-montaigne-morrer', 'fe-e-espiritualidade', 1),
  ('cien-jenner-vacina', 'ciencia', 0),
  ('cien-jenner-vacina', 'saude-do-corpo', 1),
  ('cien-jenner-vacina', 'historia', 2),
  ('cien-erradicacao-variola', 'ciencia', 0),
  ('cien-erradicacao-variola', 'saude-do-corpo', 1),
  ('cien-erradicacao-variola', 'historia', 2),
  ('cien-insulina-patente', 'ciencia', 0),
  ('cien-insulina-patente', 'saude-do-corpo', 1),
  ('cien-insulina-patente', 'historia', 2),
  ('neg-kodak-camera-digital', 'negocios', 0),
  ('neg-kodak-camera-digital', 'tecnologia', 1),
  ('neg-kodak-camera-digital', 'historia', 2),
  ('neg-toyota-andon', 'negocios', 0),
  ('neg-toyota-andon', 'carros-e-motores', 1),
  ('neg-toyota-andon', 'comunicacao', 2),
  ('neg-velcro-carrapicho', 'negocios', 0),
  ('neg-velcro-carrapicho', 'natureza', 1),
  ('neg-velcro-carrapicho', 'tecnologia', 2),
  ('nat-zebras-listras', 'natureza', 0),
  ('nat-zebras-listras', 'ciencia', 1),
  ('nat-flamingos-rosa', 'natureza', 0),
  ('nat-flamingos-rosa', 'ciencia', 1),
  ('nat-flamingos-rosa', 'curiosidades-do-dia-a-dia', 2),
  ('nat-camaleao-cristais', 'natureza', 0),
  ('nat-camaleao-cristais', 'ciencia', 1),
  ('tec-senha-longa', 'tecnologia', 0),
  ('tec-senha-longa', 'curiosidades-do-dia-a-dia', 1),
  ('tec-dois-fatores', 'tecnologia', 0),
  ('tec-dois-fatores', 'curiosidades-do-dia-a-dia', 1),
  ('tec-engenharia-social', 'tecnologia', 0),
  ('tec-engenharia-social', 'psicologia', 1),
  ('tec-engenharia-social', 'dinheiro', 2),
  ('hab-recomeco', 'habitos', 0),
  ('hab-recomeco', 'psicologia', 1),
  ('hab-tentacao-agrupada', 'habitos', 0),
  ('hab-tentacao-agrupada', 'psicologia', 1),
  ('hab-poupar-amanha', 'habitos', 0),
  ('hab-poupar-amanha', 'dinheiro', 1),
  ('hab-poupar-amanha', 'psicologia', 2),
  ('car-etanol-70', 'carros-e-motores', 0),
  ('car-etanol-70', 'dinheiro', 1),
  ('car-cidade-consumo', 'carros-e-motores', 0),
  ('car-cidade-consumo', 'mecanica', 1),
  ('car-cidade-consumo', 'dinheiro', 2),
  ('car-turbo', 'carros-e-motores', 0),
  ('car-turbo', 'mecanica', 1),
  ('car-turbo', 'tecnologia', 2),
  ('psi-asch-linhas', 'psicologia', 0),
  ('psi-asch-linhas', 'comunicacao', 1),
  ('psi-asch-linhas', 'negocios', 2),
  ('psi-efeito-espectador', 'psicologia', 0),
  ('psi-efeito-espectador', 'comunicacao', 1),
  ('psi-pigmaliao', 'psicologia', 0),
  ('psi-pigmaliao', 'comunicacao', 1),
  ('psi-pigmaliao', 'negocios', 2),
  ('nat-rios-voadores', 'natureza', 0),
  ('nat-rios-voadores', 'ciencia', 1),
  ('nat-encontro-aguas', 'natureza', 0),
  ('nat-encontro-aguas', 'curiosidades-do-dia-a-dia', 1),
  ('nat-pantanal-pulso', 'natureza', 0),
  ('arte-machado-defunto', 'arte', 0),
  ('arte-machado-defunto', 'historia', 1),
  ('arte-machado-defunto', 'linguas', 2),
  ('arte-quixote-moinhos', 'arte', 0),
  ('arte-quixote-moinhos', 'linguas', 1),
  ('arte-quixote-moinhos', 'filosofia', 2),
  ('arte-23-abril', 'arte', 0),
  ('arte-23-abril', 'historia', 1),
  ('arte-23-abril', 'curiosidades-do-dia-a-dia', 2),
  ('din-selic', 'dinheiro', 0),
  ('din-selic', 'negocios', 1),
  ('din-plano-real-urv', 'dinheiro', 0),
  ('din-plano-real-urv', 'historia', 1),
  ('din-rotativo-cartao', 'dinheiro', 0),
  ('din-rotativo-cartao', 'habitos', 1),
  ('fe-salmo-lamento', 'fe-e-espiritualidade', 0),
  ('fe-salmo-lamento', 'psicologia', 1),
  ('fe-shabat-descanso', 'fe-e-espiritualidade', 0),
  ('fe-shabat-descanso', 'habitos', 1),
  ('fe-shabat-descanso', 'historia', 2),
  ('fe-meditacao-evidencia', 'fe-e-espiritualidade', 0),
  ('fe-meditacao-evidencia', 'saude-do-corpo', 1),
  ('fe-meditacao-evidencia', 'psicologia', 2),
  ('mat-paradoxo-aniversario', 'ciencia', 0),
  ('mat-paradoxo-aniversario', 'curiosidades-do-dia-a-dia', 1),
  ('mat-paradoxo-aniversario', 'psicologia', 2),
  ('mat-monty-hall', 'ciencia', 0),
  ('mat-monty-hall', 'psicologia', 1),
  ('mat-monty-hall', 'curiosidades-do-dia-a-dia', 2),
  ('mat-lei-benford', 'ciencia', 0),
  ('mat-lei-benford', 'dinheiro', 1),
  ('mat-lei-benford', 'negocios', 2),
  ('avi-gimli-planador', 'mecanica', 0),
  ('avi-gimli-planador', 'tecnologia', 1),
  ('avi-gimli-planador', 'historia', 2),
  ('avi-janelas-redondas', 'mecanica', 0),
  ('avi-janelas-redondas', 'tecnologia', 1),
  ('avi-janelas-redondas', 'historia', 2),
  ('avi-altitude-cruzeiro', 'mecanica', 0),
  ('avi-altitude-cruzeiro', 'ciencia', 1),
  ('avi-altitude-cruzeiro', 'curiosidades-do-dia-a-dia', 2),
  ('arte-monet-catarata', 'arte', 0),
  ('arte-monet-catarata', 'saude-do-corpo', 1),
  ('arte-monet-catarata', 'ciencia', 2),
  ('arte-degas-retina', 'arte', 0),
  ('arte-degas-retina', 'saude-do-corpo', 1),
  ('arte-el-greco-astigmatismo', 'arte', 0),
  ('arte-el-greco-astigmatismo', 'psicologia', 1),
  ('arte-el-greco-astigmatismo', 'ciencia', 2),
  ('sau-passos-dia', 'saude-do-corpo', 0),
  ('sau-passos-dia', 'habitos', 1),
  ('sau-forca-preensao', 'saude-do-corpo', 0),
  ('sau-forca-preensao', 'habitos', 1),
  ('sau-exercicio-depressao', 'saude-do-corpo', 0),
  ('sau-exercicio-depressao', 'psicologia', 1),
  ('sau-exercicio-depressao', 'habitos', 2),
  ('esto-stockdale', 'estoicismo', 0),
  ('esto-stockdale', 'filosofia', 1),
  ('esto-stockdale', 'psicologia', 2),
  ('esto-terapia-cognitiva', 'estoicismo', 0),
  ('esto-terapia-cognitiva', 'psicologia', 1),
  ('esto-terapia-cognitiva', 'filosofia', 2),
  ('esto-marco-peste', 'estoicismo', 0),
  ('esto-marco-peste', 'historia', 1),
  ('esto-marco-peste', 'filosofia', 2),
  ('lin-bebes-cidadaos-mundo', 'linguas', 0),
  ('lin-bebes-cidadaos-mundo', 'ciencia', 1),
  ('lin-bebes-cidadaos-mundo', 'psicologia', 2),
  ('lin-bebes-tela-vs-pessoa', 'linguas', 0),
  ('lin-bebes-tela-vs-pessoa', 'ciencia', 1),
  ('lin-bebes-tela-vs-pessoa', 'comunicacao', 2),
  ('lin-turnos-conversa', 'linguas', 0),
  ('lin-turnos-conversa', 'comunicacao', 1),
  ('lin-turnos-conversa', 'psicologia', 2),
  ('nat-mimosa-memoria', 'natureza', 0),
  ('nat-mimosa-memoria', 'ciencia', 1),
  ('nat-girassol-relogio', 'natureza', 0),
  ('nat-girassol-relogio', 'ciencia', 1),
  ('nat-plantas-ouvem-lagarta', 'natureza', 0),
  ('nat-plantas-ouvem-lagarta', 'ciencia', 1),
  ('bra-santos-dumont-14bis', 'historia', 0),
  ('bra-santos-dumont-14bis', 'tecnologia', 1),
  ('bra-santos-dumont-14bis', 'mecanica', 2),
  ('bra-landell-moura', 'historia', 0),
  ('bra-landell-moura', 'tecnologia', 1),
  ('bra-landell-moura', 'fe-e-espiritualidade', 2),
  ('bra-urna-eletronica', 'tecnologia', 0),
  ('bra-urna-eletronica', 'historia', 1),
  ('mem-paciente-hm', 'ciencia', 0),
  ('mem-paciente-hm', 'saude-do-corpo', 1),
  ('mem-paciente-hm', 'psicologia', 2),
  ('mem-taxistas-londres', 'ciencia', 0),
  ('mem-taxistas-londres', 'habitos', 1),
  ('mem-taxistas-londres', 'psicologia', 2),
  ('mem-efeito-teste', 'habitos', 0),
  ('mem-efeito-teste', 'psicologia', 1),
  ('mem-efeito-teste', 'linguas', 2),
  ('num-wald-avioes', 'psicologia', 0),
  ('num-wald-avioes', 'historia', 1),
  ('num-wald-avioes', 'ciencia', 2),
  ('num-paradoxo-simpson', 'ciencia', 0),
  ('num-paradoxo-simpson', 'psicologia', 1),
  ('num-paradoxo-simpson', 'negocios', 2),
  ('num-nightingale-grafico', 'historia', 0),
  ('num-nightingale-grafico', 'saude-do-corpo', 1),
  ('num-nightingale-grafico', 'comunicacao', 2),
  ('com-porque-langer', 'comunicacao', 0),
  ('com-porque-langer', 'psicologia', 1),
  ('com-pe-na-porta', 'comunicacao', 0),
  ('com-pe-na-porta', 'psicologia', 1),
  ('com-pe-na-porta', 'negocios', 2),
  ('com-porta-na-cara', 'comunicacao', 0),
  ('com-porta-na-cara', 'psicologia', 1),
  ('com-porta-na-cara', 'dinheiro', 2),
  ('fe-bom-samaritano-pressa', 'fe-e-espiritualidade', 0),
  ('fe-bom-samaritano-pressa', 'psicologia', 1),
  ('fe-bom-samaritano-pressa', 'habitos', 2),
  ('fe-regra-de-ouro', 'fe-e-espiritualidade', 0),
  ('fe-regra-de-ouro', 'filosofia', 1),
  ('fe-regra-de-ouro', 'comunicacao', 2),
  ('fe-gastar-com-outros', 'fe-e-espiritualidade', 0),
  ('fe-gastar-com-outros', 'dinheiro', 1),
  ('fe-gastar-com-outros', 'psicologia', 2),
  ('din-pedras-yap', 'dinheiro', 0),
  ('din-pedras-yap', 'historia', 1),
  ('din-pedras-yap', 'curiosidades-do-dia-a-dia', 2),
  ('din-papel-moeda-china', 'dinheiro', 0),
  ('din-papel-moeda-china', 'historia', 1),
  ('din-pix-revolucao', 'dinheiro', 0),
  ('din-pix-revolucao', 'tecnologia', 1),
  ('din-pix-revolucao', 'negocios', 2),
  ('sono-rem-descoberta', 'ciencia', 0),
  ('sono-rem-descoberta', 'saude-do-corpo', 1),
  ('sono-limpeza-cerebro', 'ciencia', 0),
  ('sono-limpeza-cerebro', 'saude-do-corpo', 1),
  ('sono-acordado-alcool', 'saude-do-corpo', 0),
  ('sono-acordado-alcool', 'carros-e-motores', 1),
  ('sono-acordado-alcool', 'habitos', 2),
  ('eng-tacoma-narrows', 'mecanica', 0),
  ('eng-tacoma-narrows', 'ciencia', 1),
  ('eng-tacoma-narrows', 'historia', 2),
  ('eng-torre-pisa', 'mecanica', 0),
  ('eng-torre-pisa', 'historia', 1),
  ('eng-torre-pisa', 'arte', 2),
  ('eng-dilatacao-eiffel', 'mecanica', 0),
  ('eng-dilatacao-eiffel', 'ciencia', 1),
  ('eng-dilatacao-eiffel', 'curiosidades-do-dia-a-dia', 2),
  ('mat-favo-hexagonal', 'ciencia', 0),
  ('mat-favo-hexagonal', 'natureza', 1),
  ('mat-fibonacci-girassol', 'ciencia', 0),
  ('mat-fibonacci-girassol', 'natureza', 1),
  ('mat-fibonacci-girassol', 'historia', 2),
  ('mat-litoral-infinito', 'ciencia', 0),
  ('mat-litoral-infinito', 'natureza', 1),
  ('mat-litoral-infinito', 'curiosidades-do-dia-a-dia', 2),
  ('emo-sorriso-duchenne', 'psicologia', 0),
  ('emo-sorriso-duchenne', 'comunicacao', 1),
  ('emo-sorriso-duchenne', 'saude-do-corpo', 2),
  ('emo-caneta-dentes', 'psicologia', 0),
  ('emo-caneta-dentes', 'ciencia', 1),
  ('emo-pose-poder', 'psicologia', 0),
  ('emo-pose-poder', 'comunicacao', 1),
  ('emo-pose-poder', 'ciencia', 2),
  ('terra-krakatoa-som', 'natureza', 0),
  ('terra-krakatoa-som', 'ciencia', 1),
  ('terra-krakatoa-som', 'historia', 2),
  ('terra-wegener-deriva', 'natureza', 0),
  ('terra-wegener-deriva', 'ciencia', 1),
  ('terra-wegener-deriva', 'historia', 2),
  ('terra-lisboa-1755', 'historia', 0),
  ('terra-lisboa-1755', 'filosofia', 1),
  ('terra-lisboa-1755', 'fe-e-espiritualidade', 2),
  ('mito-estalar-dedos', 'saude-do-corpo', 0),
  ('mito-estalar-dedos', 'ciencia', 1),
  ('mito-estalar-dedos', 'curiosidades-do-dia-a-dia', 2),
  ('mito-acucar-hiperatividade', 'saude-do-corpo', 0),
  ('mito-acucar-hiperatividade', 'psicologia', 1),
  ('mito-10-por-cento', 'ciencia', 0),
  ('mito-10-por-cento', 'saude-do-corpo', 1),
  ('mito-10-por-cento', 'psicologia', 2),
  ('fe-francisco-cantico', 'fe-e-espiritualidade', 0),
  ('fe-francisco-cantico', 'natureza', 1),
  ('fe-francisco-cantico', 'arte', 2),
  ('fe-teresa-nada-te-turbe', 'fe-e-espiritualidade', 0),
  ('fe-teresa-nada-te-turbe', 'psicologia', 1),
  ('fe-teresa-nada-te-turbe', 'historia', 2),
  ('fe-noite-escura', 'fe-e-espiritualidade', 0),
  ('fe-noite-escura', 'psicologia', 1),
  ('fe-noite-escura', 'arte', 2),
  ('cons-paradoxo-escolha', 'psicologia', 0),
  ('cons-paradoxo-escolha', 'negocios', 1),
  ('cons-paradoxo-escolha', 'dinheiro', 2),
  ('cons-preco-nove', 'dinheiro', 0),
  ('cons-preco-nove', 'psicologia', 1),
  ('cons-preco-nove', 'negocios', 2),
  ('cons-musica-mercado', 'negocios', 0),
  ('cons-musica-mercado', 'psicologia', 1),
  ('cons-musica-mercado', 'dinheiro', 2),
  ('obj-codigo-barras', 'tecnologia', 0),
  ('obj-codigo-barras', 'negocios', 1),
  ('obj-codigo-barras', 'curiosidades-do-dia-a-dia', 2),
  ('obj-ziper', 'tecnologia', 0),
  ('obj-ziper', 'mecanica', 1),
  ('obj-ziper', 'curiosidades-do-dia-a-dia', 2),
  ('obj-post-it', 'negocios', 0),
  ('obj-post-it', 'tecnologia', 1),
  ('obj-post-it', 'habitos', 2),
  ('lin-esperanto', 'linguas', 0),
  ('lin-esperanto', 'historia', 1),
  ('lin-esperanto', 'comunicacao', 2),
  ('lin-libras', 'linguas', 0),
  ('lin-libras', 'comunicacao', 1),
  ('lin-libras', 'historia', 2),
  ('lin-sinais-nicaragua', 'linguas', 0),
  ('lin-sinais-nicaragua', 'ciencia', 1),
  ('lin-sinais-nicaragua', 'comunicacao', 2),
  ('mar-challenger-deep', 'natureza', 0),
  ('mar-challenger-deep', 'ciencia', 1),
  ('mar-challenger-deep', 'historia', 2),
  ('mar-bioluminescencia', 'natureza', 0),
  ('mar-bioluminescencia', 'ciencia', 1),
  ('mar-baleia-azul-coracao', 'natureza', 0),
  ('mar-baleia-azul-coracao', 'ciencia', 1),
  ('mar-baleia-azul-coracao', 'saude-do-corpo', 2),
  ('ori-tao-agua', 'filosofia', 0),
  ('ori-tao-agua', 'fe-e-espiritualidade', 1),
  ('ori-tao-agua', 'habitos', 2),
  ('ori-zhuangzi-borboleta', 'filosofia', 0),
  ('ori-zhuangzi-borboleta', 'fe-e-espiritualidade', 1),
  ('ori-segunda-flecha', 'fe-e-espiritualidade', 0),
  ('ori-segunda-flecha', 'psicologia', 1),
  ('ori-segunda-flecha', 'filosofia', 2),
  ('pet-caes-apontar', 'natureza', 0),
  ('pet-caes-apontar', 'comunicacao', 1),
  ('pet-caes-apontar', 'ciencia', 2),
  ('pet-olhar-ocitocina', 'natureza', 0),
  ('pet-olhar-ocitocina', 'saude-do-corpo', 1),
  ('pet-olhar-ocitocina', 'ciencia', 2),
  ('pet-gatos-nome', 'natureza', 0),
  ('pet-gatos-nome', 'comunicacao', 1),
  ('pet-gatos-nome', 'curiosidades-do-dia-a-dia', 2),
  ('ant-piramides-trabalhadores', 'historia', 0),
  ('ant-piramides-trabalhadores', 'negocios', 1),
  ('ant-concreto-romano', 'historia', 0),
  ('ant-concreto-romano', 'mecanica', 1),
  ('ant-concreto-romano', 'ciencia', 2),
  ('ant-arquimedes-eureka', 'historia', 0),
  ('ant-arquimedes-eureka', 'ciencia', 1),
  ('ant-arquimedes-eureka', 'mecanica', 2),
  ('corpo-bocejo-contagioso', 'saude-do-corpo', 0),
  ('corpo-bocejo-contagioso', 'psicologia', 1),
  ('corpo-bocejo-contagioso', 'curiosidades-do-dia-a-dia', 2),
  ('corpo-soluco-girino', 'saude-do-corpo', 0),
  ('corpo-soluco-girino', 'ciencia', 1),
  ('corpo-soluco-girino', 'natureza', 2),
  ('corpo-espirro-sol', 'saude-do-corpo', 0),
  ('corpo-espirro-sol', 'ciencia', 1),
  ('corpo-espirro-sol', 'curiosidades-do-dia-a-dia', 2),
  ('cor-purpura-tiro', 'arte', 0),
  ('cor-purpura-tiro', 'historia', 1),
  ('cor-purpura-tiro', 'natureza', 2),
  ('cor-azul-prussia', 'arte', 0),
  ('cor-azul-prussia', 'ciencia', 1),
  ('cor-azul-prussia', 'historia', 2),
  ('cor-verde-arsenico', 'arte', 0),
  ('cor-verde-arsenico', 'historia', 1),
  ('cor-verde-arsenico', 'saude-do-corpo', 2),
  ('med-eter-1846', 'saude-do-corpo', 0),
  ('med-eter-1846', 'historia', 1),
  ('med-eter-1846', 'ciencia', 2),
  ('med-raio-x', 'ciencia', 0),
  ('med-raio-x', 'saude-do-corpo', 1),
  ('med-raio-x', 'historia', 2),
  ('med-estetoscopio', 'saude-do-corpo', 0),
  ('med-estetoscopio', 'historia', 1),
  ('med-estetoscopio', 'tecnologia', 2),
  ('fis-arco-iris', 'ciencia', 0),
  ('fis-arco-iris', 'natureza', 1),
  ('fis-arco-iris', 'curiosidades-do-dia-a-dia', 2),
  ('fis-noite-escura-olbers', 'ciencia', 0),
  ('fis-noite-escura-olbers', 'arte', 1),
  ('fis-noite-escura-olbers', 'filosofia', 2),
  ('fis-choque-estatico', 'ciencia', 0),
  ('fis-choque-estatico', 'curiosidades-do-dia-a-dia', 1),
  ('fis-choque-estatico', 'carros-e-motores', 2),
  ('bra-corte-1808', 'historia', 0),
  ('bra-corte-1808', 'dinheiro', 1),
  ('bra-lei-aurea', 'historia', 0),
  ('bra-lei-aurea', 'dinheiro', 1),
  ('bra-revolta-chibata', 'historia', 0),
  ('bra-revolta-chibata', 'comunicacao', 1),
  ('psi-ilusao-transparencia', 'psicologia', 0),
  ('psi-ilusao-transparencia', 'comunicacao', 1),
  ('psi-ponto-cego-vies', 'psicologia', 0),
  ('psi-ponto-cego-vies', 'filosofia', 1),
  ('psi-ponto-cego-vies', 'comunicacao', 2),
  ('psi-falso-consenso', 'psicologia', 0),
  ('psi-falso-consenso', 'comunicacao', 1),
  ('psi-falso-consenso', 'negocios', 2),
  ('ceu-eclipse-sobral', 'ciencia', 0),
  ('ceu-eclipse-sobral', 'historia', 1),
  ('ceu-plutao-rebaixado', 'ciencia', 0),
  ('ceu-plutao-rebaixado', 'historia', 1),
  ('ceu-plutao-rebaixado', 'curiosidades-do-dia-a-dia', 2),
  ('ceu-halley-1910', 'ciencia', 0),
  ('ceu-halley-1910', 'historia', 1),
  ('ceu-halley-1910', 'comunicacao', 2),
  ('din-regra-72', 'dinheiro', 0),
  ('din-regra-72', 'habitos', 1),
  ('din-calculadora-cidadao', 'dinheiro', 0),
  ('din-calculadora-cidadao', 'tecnologia', 1),
  ('din-sem-juros-desconto', 'dinheiro', 0),
  ('din-sem-juros-desconto', 'negocios', 1),
  ('car-cinto-tres-pontos', 'carros-e-motores', 0),
  ('car-cinto-tres-pontos', 'historia', 1),
  ('car-cinto-tres-pontos', 'saude-do-corpo', 2),
  ('car-airbag', 'carros-e-motores', 0),
  ('car-airbag', 'tecnologia', 1),
  ('car-airbag', 'saude-do-corpo', 2),
  ('car-eletrico-arrancada', 'carros-e-motores', 0),
  ('car-eletrico-arrancada', 'mecanica', 1),
  ('car-eletrico-arrancada', 'tecnologia', 2),
  ('esto-zenao-naufragio', 'estoicismo', 0),
  ('esto-zenao-naufragio', 'filosofia', 1),
  ('esto-zenao-naufragio', 'historia', 2),
  ('esto-seneca-ira', 'estoicismo', 0),
  ('esto-seneca-ira', 'psicologia', 1),
  ('esto-seneca-ira', 'comunicacao', 2),
  ('esto-vista-de-cima', 'estoicismo', 0),
  ('esto-vista-de-cima', 'filosofia', 1),
  ('esto-vista-de-cima', 'psicologia', 2),
  ('hab-monitorar-progresso', 'habitos', 0),
  ('hab-monitorar-progresso', 'psicologia', 1),
  ('hab-monitorar-progresso', 'dinheiro', 2),
  ('hab-ser-eleitor', 'habitos', 0),
  ('hab-ser-eleitor', 'psicologia', 1),
  ('hab-ser-eleitor', 'comunicacao', 2),
  ('hab-contrato-compromisso', 'habitos', 0),
  ('hab-contrato-compromisso', 'dinheiro', 1),
  ('hab-contrato-compromisso', 'saude-do-corpo', 2),
  ('neg-primeira-oferta', 'negocios', 0),
  ('neg-primeira-oferta', 'dinheiro', 1),
  ('neg-primeira-oferta', 'comunicacao', 2),
  ('neg-oferta-precisa', 'negocios', 0),
  ('neg-oferta-precisa', 'dinheiro', 1),
  ('neg-oferta-precisa', 'psicologia', 2),
  ('neg-batna', 'negocios', 0),
  ('neg-batna', 'comunicacao', 1),
  ('neg-batna', 'dinheiro', 2),
  ('lin-bilinguismo-demencia', 'linguas', 0),
  ('lin-bilinguismo-demencia', 'saude-do-corpo', 1),
  ('lin-bilinguismo-demencia', 'ciencia', 2),
  ('lin-piraha-numeros', 'linguas', 0),
  ('lin-piraha-numeros', 'ciencia', 1),
  ('lin-piraha-numeros', 'psicologia', 2),
  ('lin-azuis-russos', 'linguas', 0),
  ('lin-azuis-russos', 'psicologia', 1),
  ('lin-azuis-russos', 'arte', 2),
  ('dia-qwerty', 'curiosidades-do-dia-a-dia', 0),
  ('dia-qwerty', 'tecnologia', 1),
  ('dia-qwerty', 'historia', 2),
  ('dia-teclado-telefone', 'curiosidades-do-dia-a-dia', 0),
  ('dia-teclado-telefone', 'tecnologia', 1),
  ('dia-teclado-telefone', 'psicologia', 2),
  ('dia-horario-verao', 'curiosidades-do-dia-a-dia', 0),
  ('dia-horario-verao', 'historia', 1),
  ('dia-horario-verao', 'saude-do-corpo', 2),
  ('filo-quarto-chines', 'filosofia', 0),
  ('filo-quarto-chines', 'tecnologia', 1),
  ('filo-quarto-chines', 'linguas', 2),
  ('filo-dilema-bonde', 'filosofia', 0),
  ('filo-dilema-bonde', 'psicologia', 1),
  ('filo-dilema-bonde', 'tecnologia', 2),
  ('filo-maquina-experiencias', 'filosofia', 0),
  ('filo-maquina-experiencias', 'tecnologia', 1),
  ('filo-maquina-experiencias', 'habitos', 2),
  ('fe-filho-prodigo', 'fe-e-espiritualidade', 0),
  ('fe-filho-prodigo', 'psicologia', 1),
  ('fe-filho-prodigo', 'arte', 2),
  ('fe-parabola-talentos', 'fe-e-espiritualidade', 0),
  ('fe-parabola-talentos', 'habitos', 1),
  ('fe-parabola-talentos', 'linguas', 2),
  ('fe-oferta-viuva', 'fe-e-espiritualidade', 0),
  ('fe-oferta-viuva', 'dinheiro', 1),
  ('psi-efeito-halo', 'psicologia', 0),
  ('psi-efeito-halo', 'comunicacao', 1),
  ('psi-efeito-halo', 'negocios', 2),
  ('psi-efeito-forer', 'psicologia', 0),
  ('psi-efeito-forer', 'comunicacao', 1),
  ('psi-efeito-forer', 'curiosidades-do-dia-a-dia', 2),
  ('psi-enquadramento-carne', 'psicologia', 0),
  ('psi-enquadramento-carne', 'dinheiro', 1),
  ('psi-enquadramento-carne', 'saude-do-corpo', 2),
  ('mig-andorinha-artica', 'natureza', 0),
  ('mig-andorinha-artica', 'ciencia', 1),
  ('mig-enguias-sargacos', 'natureza', 0),
  ('mig-enguias-sargacos', 'ciencia', 1),
  ('mig-enguias-sargacos', 'historia', 2),
  ('mig-monarca-geracoes', 'natureza', 0),
  ('mig-monarca-geracoes', 'ciencia', 1),
  ('net-primeira-mensagem-lo', 'tecnologia', 0),
  ('net-primeira-mensagem-lo', 'historia', 1),
  ('net-email-arroba', 'tecnologia', 0),
  ('net-email-arroba', 'historia', 1),
  ('net-email-arroba', 'linguas', 2),
  ('net-www-vago', 'tecnologia', 0),
  ('net-www-vago', 'historia', 1),
  ('net-www-vago', 'negocios', 2),
  ('car-pneu-frio', 'carros-e-motores', 0),
  ('car-pneu-frio', 'mecanica', 1),
  ('car-pneu-frio', 'dinheiro', 2),
  ('car-curva-velocidade', 'carros-e-motores', 0),
  ('car-curva-velocidade', 'mecanica', 1),
  ('car-curva-velocidade', 'ciencia', 2),
  ('car-distancia-frenagem', 'carros-e-motores', 0),
  ('car-distancia-frenagem', 'mecanica', 1),
  ('car-distancia-frenagem', 'saude-do-corpo', 2),
  ('esp-mao-quente', 'psicologia', 0),
  ('esp-mao-quente', 'ciencia', 1),
  ('esp-mao-quente', 'curiosidades-do-dia-a-dia', 2),
  ('esp-goleiro-pula', 'psicologia', 0),
  ('esp-goleiro-pula', 'dinheiro', 1),
  ('esp-goleiro-pula', 'negocios', 2),
  ('esp-cor-vermelha', 'psicologia', 0),
  ('esp-cor-vermelha', 'ciencia', 1),
  ('esp-cor-vermelha', 'natureza', 2),
  ('coop-tragedia-comuns', 'negocios', 0),
  ('coop-tragedia-comuns', 'natureza', 1),
  ('coop-tragedia-comuns', 'filosofia', 2),
  ('coop-ostrom', 'negocios', 0),
  ('coop-ostrom', 'natureza', 1),
  ('coop-ostrom', 'comunicacao', 2),
  ('coop-olho-por-olho', 'negocios', 0),
  ('coop-olho-por-olho', 'psicologia', 1),
  ('coop-olho-por-olho', 'tecnologia', 2),
  ('cine-efeito-kuleshov', 'arte', 0),
  ('cine-efeito-kuleshov', 'psicologia', 1),
  ('cine-efeito-kuleshov', 'comunicacao', 2),
  ('cine-trem-lumiere', 'arte', 0),
  ('cine-trem-lumiere', 'historia', 1),
  ('cine-trem-lumiere', 'comunicacao', 2),
  ('cine-muybridge-cavalo', 'arte', 0),
  ('cine-muybridge-cavalo', 'tecnologia', 1),
  ('cine-muybridge-cavalo', 'natureza', 2),
  ('fel-dinheiro-75-mil', 'dinheiro', 0),
  ('fel-dinheiro-75-mil', 'psicologia', 1),
  ('fel-dinheiro-75-mil', 'ciencia', 2),
  ('fel-comprar-tempo', 'dinheiro', 0),
  ('fel-comprar-tempo', 'habitos', 1),
  ('fel-comprar-tempo', 'psicologia', 2),
  ('fel-avaliacao-vs-emocao', 'dinheiro', 0),
  ('fel-avaliacao-vs-emocao', 'psicologia', 1),
  ('fel-avaliacao-vs-emocao', 'habitos', 2),
  ('corpo-pressao-12-8', 'saude-do-corpo', 0),
  ('corpo-pressao-12-8', 'historia', 1),
  ('corpo-imc-quetelet', 'saude-do-corpo', 0),
  ('corpo-imc-quetelet', 'ciencia', 1),
  ('corpo-imc-quetelet', 'historia', 2),
  ('corpo-37-graus', 'saude-do-corpo', 0),
  ('corpo-37-graus', 'ciencia', 1),
  ('corpo-37-graus', 'historia', 2),
  ('mus-stradivarius-cego', 'arte', 0),
  ('mus-stradivarius-cego', 'psicologia', 1),
  ('mus-stradivarius-cego', 'dinheiro', 2),
  ('mus-la-440', 'arte', 0),
  ('mus-la-440', 'ciencia', 1),
  ('mus-la-440', 'historia', 2),
  ('mus-cravo-bem-temperado', 'arte', 0),
  ('mus-cravo-bem-temperado', 'ciencia', 1),
  ('mus-cravo-bem-temperado', 'historia', 2),
  ('nat-formigas-agricultoras', 'natureza', 0),
  ('nat-formigas-agricultoras', 'ciencia', 1),
  ('nat-formigas-agricultoras', 'curiosidades-do-dia-a-dia', 2),
  ('nat-cupinzeiros-caatinga', 'natureza', 0),
  ('nat-cupinzeiros-caatinga', 'ciencia', 1),
  ('nat-cupinzeiros-caatinga', 'historia', 2),
  ('nat-formigas-jangada', 'natureza', 0),
  ('nat-formigas-jangada', 'ciencia', 1),
  ('nat-formigas-jangada', 'tecnologia', 2),
  ('hab-falacia-planejamento', 'habitos', 0),
  ('hab-falacia-planejamento', 'psicologia', 1),
  ('hab-falacia-planejamento', 'negocios', 2),
  ('hab-encontrar-eu-futuro', 'habitos', 0),
  ('hab-encontrar-eu-futuro', 'dinheiro', 1),
  ('hab-encontrar-eu-futuro', 'psicologia', 2),
  ('hab-sim-agora-droga-depois', 'habitos', 0),
  ('hab-sim-agora-droga-depois', 'psicologia', 1),
  ('hab-sim-agora-droga-depois', 'negocios', 2),
  ('filo-kant-imperativo', 'filosofia', 0),
  ('filo-hume-ser-dever', 'filosofia', 0),
  ('filo-hume-ser-dever', 'comunicacao', 1),
  ('filo-mill-dano', 'filosofia', 0),
  ('filo-mill-dano', 'historia', 1),
  ('car-diesel-sem-vela', 'carros-e-motores', 0),
  ('car-diesel-sem-vela', 'mecanica', 1),
  ('car-diesel-sem-vela', 'historia', 2),
  ('car-ford-qualquer-cor', 'carros-e-motores', 0),
  ('car-ford-qualquer-cor', 'negocios', 1),
  ('car-ford-qualquer-cor', 'historia', 2),
  ('car-proalcool', 'carros-e-motores', 0),
  ('car-proalcool', 'historia', 1),
  ('car-proalcool', 'dinheiro', 2),
  ('arte-maos-rupestres', 'arte', 0),
  ('arte-maos-rupestres', 'historia', 1),
  ('arte-maos-rupestres', 'ciencia', 2),
  ('arte-serra-capivara', 'arte', 0),
  ('arte-serra-capivara', 'historia', 1),
  ('arte-serra-capivara', 'natureza', 2),
  ('arte-lascaux-respiracao', 'arte', 0),
  ('arte-lascaux-respiracao', 'historia', 1),
  ('arte-lascaux-respiracao', 'ciencia', 2);

commit;
