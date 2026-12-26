-- SenEdu — données de départ du référentiel
-- Les niveaux, séries, matières et examens sont complets.
-- Chapitres : maths et physique-chimie en Terminale S1, S2 et en 3e.
-- Les notions sont importées depuis le tableur du référentiel que remplit Babacar.

-- ---------------------------------------------------------------------
-- Cycles et niveaux
-- ---------------------------------------------------------------------

insert into public.cycles (nom, ordre) values
  ('Collège', 1),
  ('Lycée',   2);

insert into public.levels (cycle_id, nom, slug, ordre)
select c.id, v.nom, v.slug, v.ordre
from (values
  ('Collège', '6e',        '6e',        1),
  ('Collège', '5e',        '5e',        2),
  ('Collège', '4e',        '4e',        3),
  ('Collège', '3e',        '3e',        4),
  ('Lycée',   'Seconde',   '2nde',      5),
  ('Lycée',   'Première',  '1re',       6),
  ('Lycée',   'Terminale', 'terminale', 7)
) as v(cycle, nom, slug, ordre)
join public.cycles c on c.nom = v.cycle;

-- Séries du lycée. À compléter selon ce que vous couvrez réellement.
insert into public.series (level_id, nom, slug, ordre)
select l.id, v.nom, v.slug, v.ordre
from (values
  ('2nde',      'Seconde S', 's',  1),
  ('2nde',      'Seconde L', 'l',  2),
  ('1re',       'S1',        's1', 1),
  ('1re',       'S2',        's2', 2),
  ('1re',       'L1',        'l1', 3),
  ('1re',       'L2',        'l2', 4),
  ('terminale', 'S1',        's1', 1),
  ('terminale', 'S2',        's2', 2),
  ('terminale', 'L1',        'l1', 3),
  ('terminale', 'L2',        'l2', 4)
) as v(niveau, nom, slug, ordre)
join public.levels l on l.slug = v.niveau;

-- ---------------------------------------------------------------------
-- Matières
-- ---------------------------------------------------------------------

insert into public.subjects (nom, slug, officielle, ordre) values
  ('Mathématiques',              'maths',           true,  1),
  ('Physique-chimie',            'physique-chimie', true,  2),
  ('Sciences de la vie et de la Terre', 'svt',      true,  3),
  ('Programmation',              'programmation',   false, 4),
  ('Sciences de l''ingénieur',   'sciences-ingenieur', false, 5),
  ('Éducation financière',       'education-financiere', false, 6),
  ('Citoyenneté',                'citoyennete',     false, 7),
  ('Culture générale',           'culture-generale', false, 8);

-- ---------------------------------------------------------------------
-- Examens et concours
-- ---------------------------------------------------------------------

insert into public.exams (nom, slug, genre) values
  ('BFEM',  'bfem',  'examen'),
  ('BAC',   'bac',   'examen'),
  ('EPT',   'ept',   'concours'),
  ('ESP',   'esp',   'concours'),
  ('IPSL',  'ipsl',  'concours'),
  ('ENSAE', 'ensae', 'concours'),
  ('INSA',  'insa',  'concours'),
  ('EMS',   'ems',   'concours');

-- ---------------------------------------------------------------------
-- Exemple travaillé : mathématiques en Terminale S2
-- Aligné sur le programme officiel (Terminales S2 et S4, 2006, Office du Bac).
-- ---------------------------------------------------------------------

insert into public.chapters (subject_id, level_id, serie_id, titre, slug, ordre)
select s.id, l.id, se.id, v.titre, v.slug, v.ordre
from (values
  ('Limites et continuité',           'limites-continuite',           1),
  ('Dérivation et primitives',        'derivation-primitives',        2),
  ('Étude des fonctions usuelles',    'etude-fonctions-usuelles',     3),
  ('Fonction logarithme népérien',    'fonction-logarithme',          4),
  ('Fonction exponentielle',          'fonction-exponentielle',       5),
  ('Suites numériques',               'suites-numeriques',            6),
  ('Calcul intégral',                 'calcul-integral',              7),
  ('Équations différentielles',       'equations-differentielles',    8),
  ('Statistique à deux variables',    'statistique-deux-variables',   9),
  ('Dénombrement et probabilités',    'denombrement-probabilites',   10),
  ('Nombres complexes',               'nombres-complexes',           11),
  ('Similitudes planes directes',     'similitudes-planes',          12)
) as v(titre, slug, ordre)
cross join (select id from public.subjects where slug = 'maths') s
cross join (select id from public.levels   where slug = 'terminale') l
cross join (select se.id from public.series se
            join public.levels l2 on l2.id = se.level_id
            where l2.slug = 'terminale' and se.slug = 's2') se;

-- Notions du chapitre 4 (logarithme), pour montrer le niveau de détail attendu.
insert into public.notions (chapter_id, titre, ordre)
select c.id, v.titre, v.ordre
from (values
  ('Définition de la fonction ln',        1),
  ('Propriétés algébriques',              2),
  ('Dérivée et sens de variation',        3),
  ('Limites aux bornes',                  4),
  ('Équations et inéquations avec ln',    5),
  ('Étude de fonctions contenant ln',     6)
) as v(titre, ordre)
cross join (select id from public.chapters where slug = 'fonction-logarithme') c;

-- ---------------------------------------------------------------------
-- Physique-chimie en Terminale S2
-- Programme officiel de sciences physiques, Terminales S1 et S2
-- (août 2008, publié par l'Office du Bac). Physique P1 à P15,
-- puis chimie C1 à C9, dans l'ordre du programme.
-- ---------------------------------------------------------------------

insert into public.chapters (subject_id, level_id, serie_id, titre, slug, ordre)
select s.id, l.id, se.id, v.titre, v.slug, v.ordre
from (values
  ('Cinématique du point',                                         'cinematique-point',                 1),
  ('Bases de la dynamique',                                        'bases-dynamique',                   2),
  ('Applications des bases de la dynamique',                       'applications-dynamique',            3),
  ('Gravitation universelle',                                      'gravitation-universelle',           4),
  ('Champs magnétiques et champs magnétiques des courants',        'champs-magnetiques',                5),
  ('Particule chargée dans un champ magnétique uniforme',          'particule-champ-magnetique',        6),
  ('Loi de Laplace',                                               'loi-laplace',                       7),
  ('Induction magnétique et dipôle (R, L)',                        'induction-dipole-rl',               8),
  ('Dipôle (R, C)',                                                'dipole-rc',                         9),
  ('Oscillations électriques libres et forcées',                   'oscillations-electriques',         10),
  ('Oscillations mécaniques libres',                               'oscillations-mecaniques',          11),
  ('Interférences lumineuses',                                     'interferences-lumineuses',         12),
  ('Effet photoélectrique',                                        'effet-photoelectrique',            13),
  ('Niveaux d''énergie de l''atome',                               'niveaux-energie-atome',            14),
  ('Réactions nucléaires',                                         'reactions-nucleaires',             15),
  ('Alcools',                                                      'alcools',                          16),
  ('Amines',                                                       'amines',                           17),
  ('Acides carboxyliques et dérivés',                              'acides-carboxyliques',             18),
  ('Cinétique chimique',                                           'cinetique-chimique',               19),
  ('Autoprotolyse de l''eau, pH et indicateurs colorés',           'autoprotolyse-ph',                 20),
  ('Acide fort, base forte et dosage',                             'acide-fort-base-forte',            21),
  ('Acides et bases faibles, couples acide-base',                  'acides-bases-faibles',             22),
  ('Acide faible et base forte, effet tampon et dosage',           'acide-faible-base-forte',          23),
  ('Acides α-aminés',                                              'acides-alpha-amines',              24)
) as v(titre, slug, ordre)
cross join (select id from public.subjects where slug = 'physique-chimie') s
cross join (select id from public.levels   where slug = 'terminale') l
cross join (select se.id from public.series se
            join public.levels l2 on l2.id = se.level_id
            where l2.slug = 'terminale' and se.slug = 's2') se
where not exists (
  select 1 from public.chapters c
  where c.subject_id = s.id and c.level_id = l.id
    and c.serie_id = se.id and c.slug = v.slug
);

-- ---------------------------------------------------------------------
-- Mathématiques en 3e (pas de série au collège)
-- Activités numériques puis activités géométriques, comme dans le
-- programme en vigueur (fascicule ADEM Dakar, conforme au programme).
-- ---------------------------------------------------------------------

insert into public.chapters (subject_id, level_id, serie_id, titre, slug, ordre)
select s.id, l.id, null, v.titre, v.slug, v.ordre
from (values
  ('Racine carrée',                                         'racine-carree',                 1),
  ('Équations et inéquations à une inconnue',               'equations-inequations-1-inconnue', 2),
  ('Équations et systèmes d''équations à deux inconnues',   'systemes-equations',            3),
  ('Inéquations et systèmes d''inéquations à deux inconnues', 'systemes-inequations',        4),
  ('Statistique',                                           'statistique',                   5),
  ('Applications affines et applications affines par intervalles', 'applications-affines',   6),
  ('Théorème de Thalès',                                    'theoreme-thales',               7),
  ('Angles inscrits',                                       'angles-inscrits',               8),
  ('Relations trigonométriques dans un triangle rectangle', 'relations-trigonometriques',    9),
  ('Géométrie dans l''espace',                              'geometrie-espace',             10),
  ('Vecteurs',                                              'vecteurs',                     11),
  ('Repérage dans le plan',                                 'reperage-plan',                12),
  ('Transformations du plan',                               'transformations-plan',         13)
) as v(titre, slug, ordre)
cross join (select id from public.subjects where slug = 'maths') s
cross join (select id from public.levels   where slug = '3e') l
where not exists (
  select 1 from public.chapters c
  where c.subject_id = s.id and c.level_id = l.id
    and c.serie_id is null and c.slug = v.slug
);

-- ---------------------------------------------------------------------
-- Physique-chimie en 3e
-- Physique P1 à P7, puis chimie C1 à C4. Intitulés du manuel de 3e de
-- l'IREMPT (UCAD), recoupés avec le fascicule ADEM Dakar.
-- ---------------------------------------------------------------------

insert into public.chapters (subject_id, level_id, serie_id, titre, slug, ordre)
select s.id, l.id, null, v.titre, v.slug, v.ordre
from (values
  ('Lentilles minces',                              'lentilles-minces',         1),
  ('Dispersion de la lumière',                      'dispersion-lumiere',       2),
  ('Forces',                                        'forces',                   3),
  ('Travail et puissance mécaniques',               'travail-puissance',        4),
  ('Électrisation par frottement, courant électrique', 'electrisation-courant', 5),
  ('Résistance électrique',                         'resistance-electrique',    6),
  ('Énergie et rendement',                          'energie-rendement',        7),
  ('Notion de solution',                            'notion-solution',          8),
  ('Acides et bases',                               'acides-bases',             9),
  ('Quelques propriétés chimiques des métaux usuels', 'proprietes-metaux',     10),
  ('Les hydrocarbures',                             'hydrocarbures',           11)
) as v(titre, slug, ordre)
cross join (select id from public.subjects where slug = 'physique-chimie') s
cross join (select id from public.levels   where slug = '3e') l
where not exists (
  select 1 from public.chapters c
  where c.subject_id = s.id and c.level_id = l.id
    and c.serie_id is null and c.slug = v.slug
);

-- ---------------------------------------------------------------------
-- Notions du chapitre « Limites et continuité » (maths, Terminale S2)
-- Une notion par partie de la fiche de cours du chapitre.
-- ---------------------------------------------------------------------

insert into public.notions (chapter_id, titre, ordre)
select c.id, v.titre, v.ordre
from (values
  ('Limites des fonctions de référence',            1),
  ('Opérations sur les limites et formes indéterminées', 2),
  ('Limites à gauche et à droite',                   3),
  ('Théorèmes de comparaison',                       4),
  ('Limite d''une fonction composée',                5),
  ('Asymptotes et branches infinies',                6),
  ('Continuité et prolongement par continuité',      7),
  ('Théorème des valeurs intermédiaires',            8),
  ('Bijection et fonction réciproque',               9)
) as v(titre, ordre)
cross join (
  select c.id from public.chapters c
  join public.subjects s on s.id = c.subject_id
  join public.levels   l on l.id = c.level_id
  join public.series  se on se.id = c.serie_id
  where s.slug = 'maths' and l.slug = 'terminale' and se.slug = 's2'
    and c.slug = 'limites-continuite'
) c
where not exists (
  select 1 from public.notions n
  where n.chapter_id = c.id and n.titre = v.titre
);

-- ---------------------------------------------------------------------
-- Notions du chapitre « Dérivation et primitives » (maths, Terminale S2)
-- Une notion par partie du cours du chapitre.
-- ---------------------------------------------------------------------

insert into public.notions (chapter_id, titre, ordre)
select c.id, v.titre, v.ordre
from (values
  ('Nombre dérivé et tangente',                   1),
  ('Dérivées usuelles et opérations',             2),
  ('Dérivée d''une fonction composée',            3),
  ('Dérivée d''une fonction réciproque',          4),
  ('Sens de variation et extremums',              5),
  ('Dérivées successives et points d''inflexion', 6),
  ('Inégalité des accroissements finis',          7),
  ('Primitives : définition et propriétés',       8),
  ('Calcul de primitives',                        9)
) as v(titre, ordre)
cross join (
  select c.id from public.chapters c
  join public.subjects s on s.id = c.subject_id
  join public.levels   l on l.id = c.level_id
  join public.series  se on se.id = c.serie_id
  where s.slug = 'maths' and l.slug = 'terminale' and se.slug = 's2'
    and c.slug = 'derivation-primitives'
) c
where not exists (
  select 1 from public.notions n
  where n.chapter_id = c.id and n.titre = v.titre
);

-- ---------------------------------------------------------------------
-- Notions des chapitres 3 à 12 de maths en Terminale S2.
-- Une notion par partie du cours de chaque chapitre.
-- Les notions déjà présentes (même chapitre, même titre) sont ignorées,
-- puis l'ordre de toutes les notions listées est remis à jour.
-- ---------------------------------------------------------------------

with ts2_maths as (
  select c.id, c.slug from public.chapters c
  join public.subjects s on s.id = c.subject_id
  join public.levels   l on l.id = c.level_id
  join public.series  se on se.id = c.serie_id
  where s.slug = 'maths' and l.slug = 'terminale' and se.slug = 's2'
), v(chapitre, titre, ordre) as (values
  ('etude-fonctions-usuelles', 'Plan d''étude d''une fonction', 1),
  ('etude-fonctions-usuelles', 'Parité, périodicité et éléments de symétrie', 2),
  ('etude-fonctions-usuelles', 'Fonctions polynômes', 3),
  ('etude-fonctions-usuelles', 'Fonctions rationnelles', 4),
  ('etude-fonctions-usuelles', 'Fonctions avec une racine carrée', 5),
  ('etude-fonctions-usuelles', 'Fonctions puissances à exposant rationnel', 6),
  ('etude-fonctions-usuelles', 'Fonctions trigonométriques', 7),
  ('fonction-logarithme', 'Définition de la fonction ln', 1),
  ('fonction-logarithme', 'Propriétés algébriques', 2),
  ('fonction-logarithme', 'Dérivée et sens de variation', 3),
  ('fonction-logarithme', 'Limites aux bornes', 4),
  ('fonction-logarithme', 'Équations et inéquations avec ln', 5),
  ('fonction-logarithme', 'Étude de fonctions contenant ln', 6),
  ('fonction-logarithme', 'Primitives de la forme u''/u', 7),
  ('fonction-logarithme', 'Logarithme décimal', 8),
  ('fonction-exponentielle', 'Définition comme réciproque de ln', 1),
  ('fonction-exponentielle', 'Propriétés algébriques et notation e^x', 2),
  ('fonction-exponentielle', 'Dérivée, sens de variation et courbe', 3),
  ('fonction-exponentielle', 'Limites usuelles et croissances comparées', 4),
  ('fonction-exponentielle', 'Équations et inéquations avec exp', 5),
  ('fonction-exponentielle', 'Fonctions de la forme e^u', 6),
  ('fonction-exponentielle', 'Primitives de la forme u''e^u', 7),
  ('suites-numeriques', 'Suites arithmétiques et géométriques', 1),
  ('suites-numeriques', 'Sens de variation d''une suite', 2),
  ('suites-numeriques', 'Raisonnement par récurrence', 3),
  ('suites-numeriques', 'Suites majorées, minorées, bornées', 4),
  ('suites-numeriques', 'Limite d''une suite', 5),
  ('suites-numeriques', 'Convergence des suites monotones', 6),
  ('suites-numeriques', 'Suites récurrentes u(n+1) = f(u(n))', 7),
  ('suites-numeriques', 'Utiliser une suite auxiliaire', 8),
  ('calcul-integral', 'Intégrale d''une fonction continue', 1),
  ('calcul-integral', 'Linéarité et relation de Chasles', 2),
  ('calcul-integral', 'Intégrale et ordre, inégalité de la moyenne', 3),
  ('calcul-integral', 'Intégration par parties', 4),
  ('calcul-integral', 'Calcul d''aires', 5),
  ('calcul-integral', 'Calcul de volumes', 6),
  ('equations-differentielles', 'Vocabulaire des équations différentielles', 1),
  ('equations-differentielles', 'Équations y'' = ay', 2),
  ('equations-differentielles', 'Équations y'' = ay + b', 3),
  ('equations-differentielles', 'Équations ay'''' + by'' + cy = 0', 4),
  ('equations-differentielles', 'Équations y'''' + ω²y = 0', 5),
  ('equations-differentielles', 'Équations avec second membre', 6),
  ('statistique-deux-variables', 'Série statistique double et nuage de points', 1),
  ('statistique-deux-variables', 'Point moyen', 2),
  ('statistique-deux-variables', 'Variance, écart-type et covariance', 3),
  ('statistique-deux-variables', 'Droites de régression (moindres carrés)', 4),
  ('statistique-deux-variables', 'Coefficient de corrélation linéaire', 5),
  ('statistique-deux-variables', 'Prévisions', 6),
  ('denombrement-probabilites', 'Dénombrement', 1),
  ('denombrement-probabilites', 'Vocabulaire et équiprobabilité', 2),
  ('denombrement-probabilites', 'Probabilité conditionnelle', 3),
  ('denombrement-probabilites', 'Indépendance', 4),
  ('denombrement-probabilites', 'Formule des probabilités totales', 5),
  ('denombrement-probabilites', 'Variable aléatoire, loi et fonction de répartition', 6),
  ('denombrement-probabilites', 'Espérance, variance et écart-type', 7),
  ('denombrement-probabilites', 'Épreuve de Bernoulli et loi binomiale', 8),
  ('nombres-complexes', 'Forme algébrique et opérations', 1),
  ('nombres-complexes', 'Conjugué d''un nombre complexe', 2),
  ('nombres-complexes', 'Représentation géométrique', 3),
  ('nombres-complexes', 'Module, argument et forme trigonométrique', 4),
  ('nombres-complexes', 'Notation exponentielle, formules de Moivre et d''Euler', 5),
  ('nombres-complexes', 'Linéarisation', 6),
  ('nombres-complexes', 'Équations du second degré dans C', 7),
  ('nombres-complexes', 'Racines n-ièmes', 8),
  ('nombres-complexes', 'Nombres complexes et géométrie', 9),
  ('similitudes-planes', 'Écriture complexe des transformations usuelles', 1),
  ('similitudes-planes', 'Définition d''une similitude plane directe', 2),
  ('similitudes-planes', 'Éléments caractéristiques : centre, rapport, angle', 3),
  ('similitudes-planes', 'Propriétés des similitudes directes', 4),
  ('similitudes-planes', 'Composée et réciproque', 5),
  ('similitudes-planes', 'Déterminer une similitude à partir de deux points', 6)
)
insert into public.notions (chapter_id, titre, ordre)
select c.id, v.titre, v.ordre
from v join ts2_maths c on c.slug = v.chapitre
where not exists (
  select 1 from public.notions n
  where n.chapter_id = c.id and n.titre = v.titre
);

-- ---------------------------------------------------------------------
-- Notions des chapitres 3 à 12 de maths en Terminale S2.
-- Une notion par partie du cours de chaque chapitre.
-- Les notions déjà présentes (même chapitre, même titre) sont ignorées,
-- puis l'ordre de toutes les notions listées est remis à jour.
-- ---------------------------------------------------------------------

with ts2_maths as (
  select c.id, c.slug from public.chapters c
  join public.subjects s on s.id = c.subject_id
  join public.levels   l on l.id = c.level_id
  join public.series  se on se.id = c.serie_id
  where s.slug = 'maths' and l.slug = 'terminale' and se.slug = 's2'
), v(chapitre, titre, ordre) as (values
  ('etude-fonctions-usuelles', 'Plan d''étude d''une fonction', 1),
  ('etude-fonctions-usuelles', 'Parité, périodicité et éléments de symétrie', 2),
  ('etude-fonctions-usuelles', 'Fonctions polynômes', 3),
  ('etude-fonctions-usuelles', 'Fonctions rationnelles', 4),
  ('etude-fonctions-usuelles', 'Fonctions avec une racine carrée', 5),
  ('etude-fonctions-usuelles', 'Fonctions puissances à exposant rationnel', 6),
  ('etude-fonctions-usuelles', 'Fonctions trigonométriques', 7),
  ('fonction-logarithme', 'Définition de la fonction ln', 1),
  ('fonction-logarithme', 'Propriétés algébriques', 2),
  ('fonction-logarithme', 'Dérivée et sens de variation', 3),
  ('fonction-logarithme', 'Limites aux bornes', 4),
  ('fonction-logarithme', 'Équations et inéquations avec ln', 5),
  ('fonction-logarithme', 'Étude de fonctions contenant ln', 6),
  ('fonction-logarithme', 'Primitives de la forme u''/u', 7),
  ('fonction-logarithme', 'Logarithme décimal', 8),
  ('fonction-exponentielle', 'Définition comme réciproque de ln', 1),
  ('fonction-exponentielle', 'Propriétés algébriques et notation e^x', 2),
  ('fonction-exponentielle', 'Dérivée, sens de variation et courbe', 3),
  ('fonction-exponentielle', 'Limites usuelles et croissances comparées', 4),
  ('fonction-exponentielle', 'Équations et inéquations avec exp', 5),
  ('fonction-exponentielle', 'Fonctions de la forme e^u', 6),
  ('fonction-exponentielle', 'Primitives de la forme u''e^u', 7),
  ('suites-numeriques', 'Suites arithmétiques et géométriques', 1),
  ('suites-numeriques', 'Sens de variation d''une suite', 2),
  ('suites-numeriques', 'Raisonnement par récurrence', 3),
  ('suites-numeriques', 'Suites majorées, minorées, bornées', 4),
  ('suites-numeriques', 'Limite d''une suite', 5),
  ('suites-numeriques', 'Convergence des suites monotones', 6),
  ('suites-numeriques', 'Suites récurrentes u(n+1) = f(u(n))', 7),
  ('suites-numeriques', 'Utiliser une suite auxiliaire', 8),
  ('calcul-integral', 'Intégrale d''une fonction continue', 1),
  ('calcul-integral', 'Linéarité et relation de Chasles', 2),
  ('calcul-integral', 'Intégrale et ordre, inégalité de la moyenne', 3),
  ('calcul-integral', 'Intégration par parties', 4),
  ('calcul-integral', 'Calcul d''aires', 5),
  ('calcul-integral', 'Calcul de volumes', 6),
  ('equations-differentielles', 'Vocabulaire des équations différentielles', 1),
  ('equations-differentielles', 'Équations y'' = ay', 2),
  ('equations-differentielles', 'Équations y'' = ay + b', 3),
  ('equations-differentielles', 'Équations ay'''' + by'' + cy = 0', 4),
  ('equations-differentielles', 'Équations y'''' + ω²y = 0', 5),
  ('equations-differentielles', 'Équations avec second membre', 6),
  ('statistique-deux-variables', 'Série statistique double et nuage de points', 1),
  ('statistique-deux-variables', 'Point moyen', 2),
  ('statistique-deux-variables', 'Variance, écart-type et covariance', 3),
  ('statistique-deux-variables', 'Droites de régression (moindres carrés)', 4),
  ('statistique-deux-variables', 'Coefficient de corrélation linéaire', 5),
  ('statistique-deux-variables', 'Prévisions', 6),
  ('denombrement-probabilites', 'Dénombrement', 1),
  ('denombrement-probabilites', 'Vocabulaire et équiprobabilité', 2),
  ('denombrement-probabilites', 'Probabilité conditionnelle', 3),
  ('denombrement-probabilites', 'Indépendance', 4),
  ('denombrement-probabilites', 'Formule des probabilités totales', 5),
  ('denombrement-probabilites', 'Variable aléatoire, loi et fonction de répartition', 6),
  ('denombrement-probabilites', 'Espérance, variance et écart-type', 7),
  ('denombrement-probabilites', 'Épreuve de Bernoulli et loi binomiale', 8),
  ('nombres-complexes', 'Forme algébrique et opérations', 1),
  ('nombres-complexes', 'Conjugué d''un nombre complexe', 2),
  ('nombres-complexes', 'Représentation géométrique', 3),
  ('nombres-complexes', 'Module, argument et forme trigonométrique', 4),
  ('nombres-complexes', 'Notation exponentielle, formules de Moivre et d''Euler', 5),
  ('nombres-complexes', 'Linéarisation', 6),
  ('nombres-complexes', 'Équations du second degré dans C', 7),
  ('nombres-complexes', 'Racines n-ièmes', 8),
  ('nombres-complexes', 'Nombres complexes et géométrie', 9),
  ('similitudes-planes', 'Écriture complexe des transformations usuelles', 1),
  ('similitudes-planes', 'Définition d''une similitude plane directe', 2),
  ('similitudes-planes', 'Éléments caractéristiques : centre, rapport, angle', 3),
  ('similitudes-planes', 'Propriétés des similitudes directes', 4),
  ('similitudes-planes', 'Composée et réciproque', 5),
  ('similitudes-planes', 'Déterminer une similitude à partir de deux points', 6)
)
update public.notions n
set ordre = v.ordre
from v join ts2_maths c on c.slug = v.chapitre
where n.chapter_id = c.id and n.titre = v.titre and n.ordre <> v.ordre;

-- ---------------------------------------------------------------------
-- Notions des 24 chapitres de physique-chimie en Terminale S2.
-- Une notion par partie du cours de chaque chapitre.
-- Les notions déjà présentes (même chapitre, même titre) sont ignorées,
-- puis l'ordre de toutes les notions listées est remis à jour.
-- ---------------------------------------------------------------------

with ts2_pc as (
  select c.id, c.slug from public.chapters c
  join public.subjects s on s.id = c.subject_id
  join public.levels   l on l.id = c.level_id
  join public.series  se on se.id = c.serie_id
  where s.slug = 'physique-chimie' and l.slug = 'terminale' and se.slug = 's2'
), v(chapitre, titre, ordre) as (values
  ('cinematique-point', 'Référentiel et relativité du mouvement', 1),
  ('cinematique-point', 'Repérer un point', 2),
  ('cinematique-point', 'Vecteur vitesse', 3),
  ('cinematique-point', 'Vecteur accélération', 4),
  ('cinematique-point', 'Composition des vitesses', 5),
  ('cinematique-point', 'Mouvements rectilignes uniforme et uniformément varié', 6),
  ('cinematique-point', 'Mouvement rectiligne sinusoïdal', 7),
  ('cinematique-point', 'Mouvement circulaire uniforme', 8),
  ('cinematique-point', 'Mouvement circulaire uniformément varié', 9),
  ('bases-dynamique', 'Centre d''inertie', 1),
  ('bases-dynamique', 'Quantité de mouvement', 2),
  ('bases-dynamique', 'Principe de l''inertie et référentiels galiléens', 3),
  ('bases-dynamique', 'Relation fondamentale et théorème du centre d''inertie', 4),
  ('bases-dynamique', 'Moment d''inertie et théorème d''Huygens', 5),
  ('bases-dynamique', 'Théorème de l''énergie cinétique', 6),
  ('bases-dynamique', 'Conservation de la quantité de mouvement et chocs', 7),
  ('applications-dynamique', 'Mouvement d''un projectile dans le champ de pesanteur', 1),
  ('applications-dynamique', 'Mouvement sur un plan incliné', 2),
  ('applications-dynamique', 'Chute verticale dans un fluide', 3),
  ('applications-dynamique', 'Mouvements circulaires : pendule conique, virage, piste', 4),
  ('applications-dynamique', 'Particule chargée dans un champ électrostatique uniforme', 5),
  ('applications-dynamique', 'Déflexion électrique et oscilloscope', 6),
  ('gravitation-universelle', 'Loi de la gravitation universelle', 1),
  ('gravitation-universelle', 'Champ de gravitation et champ de pesanteur', 2),
  ('gravitation-universelle', 'Satellite en orbite circulaire', 3),
  ('gravitation-universelle', 'Troisième loi de Kepler', 4),
  ('gravitation-universelle', 'Satellite géostationnaire', 5),
  ('gravitation-universelle', 'Énergie d''un satellite et vitesse de libération', 6),
  ('champs-magnetiques', 'Aimants et interactions magnétiques', 1),
  ('champs-magnetiques', 'Vecteur champ magnétique et lignes de champ', 2),
  ('champs-magnetiques', 'Champ créé par un fil rectiligne', 3),
  ('champs-magnetiques', 'Champ au centre d''une spire et d''une bobine plate', 4),
  ('champs-magnetiques', 'Champ à l''intérieur d''un solénoïde', 5),
  ('champs-magnetiques', 'Champ magnétique terrestre', 6),
  ('particule-champ-magnetique', 'Rappel : le produit vectoriel', 1),
  ('particule-champ-magnetique', 'Force de Lorentz', 2),
  ('particule-champ-magnetique', 'Nature du mouvement dans un champ uniforme', 3),
  ('particule-champ-magnetique', 'Déflexion magnétique', 4),
  ('particule-champ-magnetique', 'Spectrographe de masse', 5),
  ('particule-champ-magnetique', 'Cyclotron et filtre de vitesse', 6),
  ('loi-laplace', 'Loi de Laplace', 1),
  ('loi-laplace', 'Équilibre d''une tige dans un champ magnétique', 2),
  ('loi-laplace', 'Action mutuelle de deux courants parallèles', 3),
  ('loi-laplace', 'Cadre dans un champ magnétique : moment du couple', 4),
  ('loi-laplace', 'Applications', 5),
  ('induction-dipole-rl', 'Induction : expérience et flux magnétique', 1),
  ('induction-dipole-rl', 'Force électromotrice d''induction et loi de Lenz', 2),
  ('induction-dipole-rl', 'Auto-induction et inductance', 3),
  ('induction-dipole-rl', 'Tension aux bornes d''une bobine et énergie emmagasinée', 4),
  ('induction-dipole-rl', 'Établissement du courant dans un dipôle (R, L)', 5),
  ('induction-dipole-rl', 'Rupture du courant et surtension', 6),
  ('dipole-rc', 'Condensateur : charge, tension et intensité', 1),
  ('dipole-rc', 'Charge à intensité constante', 2),
  ('dipole-rc', 'Charge sous tension constante', 3),
  ('dipole-rc', 'Décharge dans une résistance', 4),
  ('dipole-rc', 'Constante de temps', 5),
  ('dipole-rc', 'Énergie emmagasinée et applications', 6),
  ('oscillations-electriques', 'Oscillations libres non amorties', 1),
  ('oscillations-electriques', 'Conservation de l''énergie', 2),
  ('oscillations-electriques', 'Oscillations amorties', 3),
  ('oscillations-electriques', 'Circuit RLC série en régime sinusoïdal forcé', 4),
  ('oscillations-electriques', 'Résonance d''intensité', 5),
  ('oscillations-electriques', 'Puissance en régime sinusoïdal', 6),
  ('oscillations-mecaniques', 'Pendule élastique horizontal', 1),
  ('oscillations-mecaniques', 'Solution et période propre', 2),
  ('oscillations-mecaniques', 'Conservation de l''énergie mécanique', 3),
  ('oscillations-mecaniques', 'Pendule élastique vertical', 4),
  ('oscillations-mecaniques', 'Autres oscillateurs', 5),
  ('oscillations-mecaniques', 'Oscillations amorties', 6),
  ('oscillations-mecaniques', 'Analogies électrique-mécanique', 7),
  ('interferences-lumineuses', 'Expérience des fentes de Young', 1),
  ('interferences-lumineuses', 'Interprétation ondulatoire', 2),
  ('interferences-lumineuses', 'Différence de marche et interfrange', 3),
  ('interferences-lumineuses', 'Interférences en lumière blanche', 4),
  ('interferences-lumineuses', 'Spectre de la lumière et applications', 5),
  ('effet-photoelectrique', 'Mise en évidence', 1),
  ('effet-photoelectrique', 'Fréquence et longueur d''onde seuil', 2),
  ('effet-photoelectrique', 'Le photon', 3),
  ('effet-photoelectrique', 'Travail d''extraction et relation d''Einstein', 4),
  ('effet-photoelectrique', 'Dualité onde-corpuscule et applications', 5),
  ('niveaux-energie-atome', 'Spectres d''émission et d''absorption', 1),
  ('niveaux-energie-atome', 'Postulats de Bohr', 2),
  ('niveaux-energie-atome', 'Niveaux d''énergie de l''atome d''hydrogène', 3),
  ('niveaux-energie-atome', 'Séries de raies de l''hydrogène', 4),
  ('niveaux-energie-atome', 'Absorption, excitation et ionisation', 5),
  ('niveaux-energie-atome', 'Autres atomes et applications', 6),
  ('reactions-nucleaires', 'Le noyau et l''équivalence masse-énergie', 1),
  ('reactions-nucleaires', 'Énergie de liaison et stabilité', 2),
  ('reactions-nucleaires', 'Radioactivité', 3),
  ('reactions-nucleaires', 'Loi de décroissance, période et activité', 4),
  ('reactions-nucleaires', 'Énergie libérée par une réaction nucléaire', 5),
  ('reactions-nucleaires', 'Fission et fusion', 6),
  ('reactions-nucleaires', 'Applications et précautions', 7),
  ('alcools', 'Structure et nomenclature', 1),
  ('alcools', 'Les trois classes d''alcools', 2),
  ('alcools', 'Oxydation ménagée', 3),
  ('alcools', 'Déshydratation', 4),
  ('alcools', 'Estérification directe et hydrolyse', 5),
  ('alcools', 'Équilibre chimique', 6),
  ('amines', 'Structure et classes', 1),
  ('amines', 'Nomenclature', 2),
  ('amines', 'Ionisation dans l''eau : caractère basique', 3),
  ('amines', 'Action sur les indicateurs colorés et les ions métalliques', 4),
  ('acides-carboxyliques', 'Acides carboxyliques : structure et nomenclature', 1),
  ('acides-carboxyliques', 'Propriétés acides', 2),
  ('acides-carboxyliques', 'Les dérivés des acides carboxyliques', 3),
  ('acides-carboxyliques', 'Estérification directe et indirecte', 4),
  ('acides-carboxyliques', 'Saponification', 5),
  ('acides-carboxyliques', 'Applications : polyesters et polyamides', 6),
  ('cinetique-chimique', 'Réactions rapides et réactions lentes', 1),
  ('cinetique-chimique', 'Vitesses de formation et de disparition', 2),
  ('cinetique-chimique', 'Temps de demi-réaction', 3),
  ('cinetique-chimique', 'Facteurs cinétiques', 4),
  ('cinetique-chimique', 'Catalyse', 5),
  ('autoprotolyse-ph', 'Rappel : concentrations en solution', 1),
  ('autoprotolyse-ph', 'Définition et mesure du pH', 2),
  ('autoprotolyse-ph', 'Autoprotolyse et produit ionique de l''eau', 3),
  ('autoprotolyse-ph', 'Solutions acides, neutres et basiques', 4),
  ('autoprotolyse-ph', 'Indicateurs colorés', 5),
  ('acide-fort-base-forte', 'Acides forts', 1),
  ('acide-fort-base-forte', 'Bases fortes', 2),
  ('acide-fort-base-forte', 'Réaction entre un acide fort et une base forte', 3),
  ('acide-fort-base-forte', 'Courbe de dosage', 4),
  ('acide-fort-base-forte', 'Dosage colorimétrique', 5),
  ('acides-bases-faibles', 'Acides faibles et bases faibles', 1),
  ('acides-bases-faibles', 'Couples acide-base', 2),
  ('acides-bases-faibles', 'Constante d''acidité', 3),
  ('acides-bases-faibles', 'Domaines de prédominance', 4),
  ('acides-bases-faibles', 'Classification des couples acide-base', 5),
  ('acides-bases-faibles', 'Constante d''une réaction acide-base', 6),
  ('acide-faible-base-forte', 'Réaction d''un acide faible avec une base forte', 1),
  ('acide-faible-base-forte', 'Courbe de dosage d''un acide faible par une base forte', 2),
  ('acide-faible-base-forte', 'Équivalence et demi-équivalence', 3),
  ('acide-faible-base-forte', 'Dosage d''une base faible par un acide fort', 4),
  ('acide-faible-base-forte', 'Solutions tampons', 5),
  ('acides-alpha-amines', 'Structure et nomenclature', 1),
  ('acides-alpha-amines', 'Carbone asymétrique et chiralité', 2),
  ('acides-alpha-amines', 'Représentation de Fischer, configurations D et L', 3),
  ('acides-alpha-amines', 'Activité optique', 4),
  ('acides-alpha-amines', 'Comportement selon le pH : l''amphion', 5),
  ('acides-alpha-amines', 'Liaison peptidique', 6),
  ('acides-alpha-amines', 'Synthèse sélective d''un dipeptide', 7)
)
insert into public.notions (chapter_id, titre, ordre)
select c.id, v.titre, v.ordre
from v join ts2_pc c on c.slug = v.chapitre
where not exists (
  select 1 from public.notions n
  where n.chapter_id = c.id and n.titre = v.titre
);

-- ---------------------------------------------------------------------
-- Notions des 24 chapitres de physique-chimie en Terminale S2.
-- Une notion par partie du cours de chaque chapitre.
-- Les notions déjà présentes (même chapitre, même titre) sont ignorées,
-- puis l'ordre de toutes les notions listées est remis à jour.
-- ---------------------------------------------------------------------

with ts2_pc as (
  select c.id, c.slug from public.chapters c
  join public.subjects s on s.id = c.subject_id
  join public.levels   l on l.id = c.level_id
  join public.series  se on se.id = c.serie_id
  where s.slug = 'physique-chimie' and l.slug = 'terminale' and se.slug = 's2'
), v(chapitre, titre, ordre) as (values
  ('cinematique-point', 'Référentiel et relativité du mouvement', 1),
  ('cinematique-point', 'Repérer un point', 2),
  ('cinematique-point', 'Vecteur vitesse', 3),
  ('cinematique-point', 'Vecteur accélération', 4),
  ('cinematique-point', 'Composition des vitesses', 5),
  ('cinematique-point', 'Mouvements rectilignes uniforme et uniformément varié', 6),
  ('cinematique-point', 'Mouvement rectiligne sinusoïdal', 7),
  ('cinematique-point', 'Mouvement circulaire uniforme', 8),
  ('cinematique-point', 'Mouvement circulaire uniformément varié', 9),
  ('bases-dynamique', 'Centre d''inertie', 1),
  ('bases-dynamique', 'Quantité de mouvement', 2),
  ('bases-dynamique', 'Principe de l''inertie et référentiels galiléens', 3),
  ('bases-dynamique', 'Relation fondamentale et théorème du centre d''inertie', 4),
  ('bases-dynamique', 'Moment d''inertie et théorème d''Huygens', 5),
  ('bases-dynamique', 'Théorème de l''énergie cinétique', 6),
  ('bases-dynamique', 'Conservation de la quantité de mouvement et chocs', 7),
  ('applications-dynamique', 'Mouvement d''un projectile dans le champ de pesanteur', 1),
  ('applications-dynamique', 'Mouvement sur un plan incliné', 2),
  ('applications-dynamique', 'Chute verticale dans un fluide', 3),
  ('applications-dynamique', 'Mouvements circulaires : pendule conique, virage, piste', 4),
  ('applications-dynamique', 'Particule chargée dans un champ électrostatique uniforme', 5),
  ('applications-dynamique', 'Déflexion électrique et oscilloscope', 6),
  ('gravitation-universelle', 'Loi de la gravitation universelle', 1),
  ('gravitation-universelle', 'Champ de gravitation et champ de pesanteur', 2),
  ('gravitation-universelle', 'Satellite en orbite circulaire', 3),
  ('gravitation-universelle', 'Troisième loi de Kepler', 4),
  ('gravitation-universelle', 'Satellite géostationnaire', 5),
  ('gravitation-universelle', 'Énergie d''un satellite et vitesse de libération', 6),
  ('champs-magnetiques', 'Aimants et interactions magnétiques', 1),
  ('champs-magnetiques', 'Vecteur champ magnétique et lignes de champ', 2),
  ('champs-magnetiques', 'Champ créé par un fil rectiligne', 3),
  ('champs-magnetiques', 'Champ au centre d''une spire et d''une bobine plate', 4),
  ('champs-magnetiques', 'Champ à l''intérieur d''un solénoïde', 5),
  ('champs-magnetiques', 'Champ magnétique terrestre', 6),
  ('particule-champ-magnetique', 'Rappel : le produit vectoriel', 1),
  ('particule-champ-magnetique', 'Force de Lorentz', 2),
  ('particule-champ-magnetique', 'Nature du mouvement dans un champ uniforme', 3),
  ('particule-champ-magnetique', 'Déflexion magnétique', 4),
  ('particule-champ-magnetique', 'Spectrographe de masse', 5),
  ('particule-champ-magnetique', 'Cyclotron et filtre de vitesse', 6),
  ('loi-laplace', 'Loi de Laplace', 1),
  ('loi-laplace', 'Équilibre d''une tige dans un champ magnétique', 2),
  ('loi-laplace', 'Action mutuelle de deux courants parallèles', 3),
  ('loi-laplace', 'Cadre dans un champ magnétique : moment du couple', 4),
  ('loi-laplace', 'Applications', 5),
  ('induction-dipole-rl', 'Induction : expérience et flux magnétique', 1),
  ('induction-dipole-rl', 'Force électromotrice d''induction et loi de Lenz', 2),
  ('induction-dipole-rl', 'Auto-induction et inductance', 3),
  ('induction-dipole-rl', 'Tension aux bornes d''une bobine et énergie emmagasinée', 4),
  ('induction-dipole-rl', 'Établissement du courant dans un dipôle (R, L)', 5),
  ('induction-dipole-rl', 'Rupture du courant et surtension', 6),
  ('dipole-rc', 'Condensateur : charge, tension et intensité', 1),
  ('dipole-rc', 'Charge à intensité constante', 2),
  ('dipole-rc', 'Charge sous tension constante', 3),
  ('dipole-rc', 'Décharge dans une résistance', 4),
  ('dipole-rc', 'Constante de temps', 5),
  ('dipole-rc', 'Énergie emmagasinée et applications', 6),
  ('oscillations-electriques', 'Oscillations libres non amorties', 1),
  ('oscillations-electriques', 'Conservation de l''énergie', 2),
  ('oscillations-electriques', 'Oscillations amorties', 3),
  ('oscillations-electriques', 'Circuit RLC série en régime sinusoïdal forcé', 4),
  ('oscillations-electriques', 'Résonance d''intensité', 5),
  ('oscillations-electriques', 'Puissance en régime sinusoïdal', 6),
  ('oscillations-mecaniques', 'Pendule élastique horizontal', 1),
  ('oscillations-mecaniques', 'Solution et période propre', 2),
  ('oscillations-mecaniques', 'Conservation de l''énergie mécanique', 3),
  ('oscillations-mecaniques', 'Pendule élastique vertical', 4),
  ('oscillations-mecaniques', 'Autres oscillateurs', 5),
  ('oscillations-mecaniques', 'Oscillations amorties', 6),
  ('oscillations-mecaniques', 'Analogies électrique-mécanique', 7),
  ('interferences-lumineuses', 'Expérience des fentes de Young', 1),
  ('interferences-lumineuses', 'Interprétation ondulatoire', 2),
  ('interferences-lumineuses', 'Différence de marche et interfrange', 3),
  ('interferences-lumineuses', 'Interférences en lumière blanche', 4),
  ('interferences-lumineuses', 'Spectre de la lumière et applications', 5),
  ('effet-photoelectrique', 'Mise en évidence', 1),
  ('effet-photoelectrique', 'Fréquence et longueur d''onde seuil', 2),
  ('effet-photoelectrique', 'Le photon', 3),
  ('effet-photoelectrique', 'Travail d''extraction et relation d''Einstein', 4),
  ('effet-photoelectrique', 'Dualité onde-corpuscule et applications', 5),
  ('niveaux-energie-atome', 'Spectres d''émission et d''absorption', 1),
  ('niveaux-energie-atome', 'Postulats de Bohr', 2),
  ('niveaux-energie-atome', 'Niveaux d''énergie de l''atome d''hydrogène', 3),
  ('niveaux-energie-atome', 'Séries de raies de l''hydrogène', 4),
  ('niveaux-energie-atome', 'Absorption, excitation et ionisation', 5),
  ('niveaux-energie-atome', 'Autres atomes et applications', 6),
  ('reactions-nucleaires', 'Le noyau et l''équivalence masse-énergie', 1),
  ('reactions-nucleaires', 'Énergie de liaison et stabilité', 2),
  ('reactions-nucleaires', 'Radioactivité', 3),
  ('reactions-nucleaires', 'Loi de décroissance, période et activité', 4),
  ('reactions-nucleaires', 'Énergie libérée par une réaction nucléaire', 5),
  ('reactions-nucleaires', 'Fission et fusion', 6),
  ('reactions-nucleaires', 'Applications et précautions', 7),
  ('alcools', 'Structure et nomenclature', 1),
  ('alcools', 'Les trois classes d''alcools', 2),
  ('alcools', 'Oxydation ménagée', 3),
  ('alcools', 'Déshydratation', 4),
  ('alcools', 'Estérification directe et hydrolyse', 5),
  ('alcools', 'Équilibre chimique', 6),
  ('amines', 'Structure et classes', 1),
  ('amines', 'Nomenclature', 2),
  ('amines', 'Ionisation dans l''eau : caractère basique', 3),
  ('amines', 'Action sur les indicateurs colorés et les ions métalliques', 4),
  ('acides-carboxyliques', 'Acides carboxyliques : structure et nomenclature', 1),
  ('acides-carboxyliques', 'Propriétés acides', 2),
  ('acides-carboxyliques', 'Les dérivés des acides carboxyliques', 3),
  ('acides-carboxyliques', 'Estérification directe et indirecte', 4),
  ('acides-carboxyliques', 'Saponification', 5),
  ('acides-carboxyliques', 'Applications : polyesters et polyamides', 6),
  ('cinetique-chimique', 'Réactions rapides et réactions lentes', 1),
  ('cinetique-chimique', 'Vitesses de formation et de disparition', 2),
  ('cinetique-chimique', 'Temps de demi-réaction', 3),
  ('cinetique-chimique', 'Facteurs cinétiques', 4),
  ('cinetique-chimique', 'Catalyse', 5),
  ('autoprotolyse-ph', 'Rappel : concentrations en solution', 1),
  ('autoprotolyse-ph', 'Définition et mesure du pH', 2),
  ('autoprotolyse-ph', 'Autoprotolyse et produit ionique de l''eau', 3),
  ('autoprotolyse-ph', 'Solutions acides, neutres et basiques', 4),
  ('autoprotolyse-ph', 'Indicateurs colorés', 5),
  ('acide-fort-base-forte', 'Acides forts', 1),
  ('acide-fort-base-forte', 'Bases fortes', 2),
  ('acide-fort-base-forte', 'Réaction entre un acide fort et une base forte', 3),
  ('acide-fort-base-forte', 'Courbe de dosage', 4),
  ('acide-fort-base-forte', 'Dosage colorimétrique', 5),
  ('acides-bases-faibles', 'Acides faibles et bases faibles', 1),
  ('acides-bases-faibles', 'Couples acide-base', 2),
  ('acides-bases-faibles', 'Constante d''acidité', 3),
  ('acides-bases-faibles', 'Domaines de prédominance', 4),
  ('acides-bases-faibles', 'Classification des couples acide-base', 5),
  ('acides-bases-faibles', 'Constante d''une réaction acide-base', 6),
  ('acide-faible-base-forte', 'Réaction d''un acide faible avec une base forte', 1),
  ('acide-faible-base-forte', 'Courbe de dosage d''un acide faible par une base forte', 2),
  ('acide-faible-base-forte', 'Équivalence et demi-équivalence', 3),
  ('acide-faible-base-forte', 'Dosage d''une base faible par un acide fort', 4),
  ('acide-faible-base-forte', 'Solutions tampons', 5),
  ('acides-alpha-amines', 'Structure et nomenclature', 1),
  ('acides-alpha-amines', 'Carbone asymétrique et chiralité', 2),
  ('acides-alpha-amines', 'Représentation de Fischer, configurations D et L', 3),
  ('acides-alpha-amines', 'Activité optique', 4),
  ('acides-alpha-amines', 'Comportement selon le pH : l''amphion', 5),
  ('acides-alpha-amines', 'Liaison peptidique', 6),
  ('acides-alpha-amines', 'Synthèse sélective d''un dipeptide', 7)
)
update public.notions n
set ordre = v.ordre
from v join ts2_pc c on c.slug = v.chapitre
where n.chapter_id = c.id and n.titre = v.titre and n.ordre <> v.ordre;

-- ---------------------------------------------------------------------
-- Notions des 13 chapitres de maths en 3e.
-- Une notion par partie du cours de chaque chapitre.
-- Les notions déjà présentes (même chapitre, même titre) sont ignorées,
-- puis l'ordre de toutes les notions listées est remis à jour.
-- ---------------------------------------------------------------------

with maths_3e as (
  select c.id, c.slug from public.chapters c
  join public.subjects s on s.id = c.subject_id
  join public.levels   l on l.id = c.level_id
  -- pas de série au collège
  where s.slug = 'maths' and l.slug = '3e' and c.serie_id is null
), v(chapitre, titre, ordre) as (values
  ('racine-carree', 'Définition de la racine carrée', 1),
  ('racine-carree', 'Nombres irrationnels et ensemble des réels', 2),
  ('racine-carree', 'Racine carrée et opérations', 3),
  ('racine-carree', 'Développer avec des radicaux', 4),
  ('racine-carree', 'Rendre rationnel un dénominateur', 5),
  ('racine-carree', 'Valeur absolue', 6),
  ('racine-carree', 'Comparer et encadrer', 7),
  ('equations-inequations-1-inconnue', 'Rappel : développer et factoriser', 1),
  ('equations-inequations-1-inconnue', 'Équation du premier degré', 2),
  ('equations-inequations-1-inconnue', 'Équation produit', 3),
  ('equations-inequations-1-inconnue', 'Équation du type x² = a', 4),
  ('equations-inequations-1-inconnue', 'Équation avec valeur absolue', 5),
  ('equations-inequations-1-inconnue', 'Intervalles', 6),
  ('equations-inequations-1-inconnue', 'Inéquation du premier degré', 7),
  ('equations-inequations-1-inconnue', 'Signe d''un produit', 8),
  ('equations-inequations-1-inconnue', 'Résoudre un problème', 9),
  ('systemes-equations', 'Équation du premier degré à deux inconnues', 1),
  ('systemes-equations', 'Système de deux équations', 2),
  ('systemes-equations', 'Résolution par substitution', 3),
  ('systemes-equations', 'Résolution par combinaison', 4),
  ('systemes-equations', 'Résolution graphique', 5),
  ('systemes-equations', 'Nombre de solutions', 6),
  ('systemes-equations', 'Résoudre un problème avec un système', 7),
  ('systemes-inequations', 'Inéquation du premier degré à deux inconnues', 1),
  ('systemes-inequations', 'Demi-plans', 2),
  ('systemes-inequations', 'Résolution graphique d''une inéquation', 3),
  ('systemes-inequations', 'Système d''inéquations', 4),
  ('systemes-inequations', 'Application : choisir sous contraintes', 5),
  ('statistique', 'Vocabulaire et fréquences', 1),
  ('statistique', 'Effectifs cumulés', 2),
  ('statistique', 'Mode, moyenne et médiane d''une série discrète', 3),
  ('statistique', 'Série regroupée en classes', 4),
  ('statistique', 'Médiane d''une série en classes', 5),
  ('statistique', 'Représentations graphiques', 6),
  ('applications-affines', 'Application linéaire', 1),
  ('applications-affines', 'Application affine', 2),
  ('applications-affines', 'Déterminer une application affine', 3),
  ('applications-affines', 'Sens de variation', 4),
  ('applications-affines', 'Représentation graphique', 5),
  ('applications-affines', 'Application affine par intervalles', 6),
  ('applications-affines', 'Résoudre un problème concret', 7),
  ('theoreme-thales', 'Configuration de Thalès', 1),
  ('theoreme-thales', 'Théorème de Thalès', 2),
  ('theoreme-thales', 'Calculer une longueur', 3),
  ('theoreme-thales', 'Réciproque du théorème de Thalès', 4),
  ('theoreme-thales', 'Cas particulier : la droite des milieux', 5),
  ('theoreme-thales', 'Partager un segment', 6),
  ('theoreme-thales', 'Application : mesurer une hauteur', 7),
  ('angles-inscrits', 'Vocabulaire du cercle', 1),
  ('angles-inscrits', 'Angle au centre et angle inscrit', 2),
  ('angles-inscrits', 'Relation entre angle inscrit et angle au centre', 3),
  ('angles-inscrits', 'Angles inscrits interceptant le même arc', 4),
  ('angles-inscrits', 'Angle inscrit dans un demi-cercle', 5),
  ('angles-inscrits', 'Méthode pour calculer un angle', 6),
  ('relations-trigonometriques', 'Théorème de Pythagore et réciproque', 1),
  ('relations-trigonometriques', 'Relation métrique dans le triangle rectangle', 2),
  ('relations-trigonometriques', 'Cosinus, sinus et tangente d''un angle aigu', 3),
  ('relations-trigonometriques', 'Calculer une longueur', 4),
  ('relations-trigonometriques', 'Calculer un angle', 5),
  ('relations-trigonometriques', 'Relations entre cosinus, sinus et tangente', 6),
  ('relations-trigonometriques', 'Angles remarquables', 7),
  ('geometrie-espace', 'Pyramide', 1),
  ('geometrie-espace', 'Cône de révolution', 2),
  ('geometrie-espace', 'Volumes', 3),
  ('geometrie-espace', 'Aires latérales et totales', 4),
  ('geometrie-espace', 'Patron d''un cône', 5),
  ('geometrie-espace', 'Section par un plan parallèle à la base', 6),
  ('geometrie-espace', 'Tronc de pyramide et tronc de cône', 7),
  ('vecteurs', 'Rappels : vecteurs et égalité', 1),
  ('vecteurs', 'Somme de vecteurs', 2),
  ('vecteurs', 'Différence de deux vecteurs', 3),
  ('vecteurs', 'Produit d''un vecteur par un réel', 4),
  ('vecteurs', 'Vecteurs colinéaires', 5),
  ('vecteurs', 'Milieu et centre de gravité', 6),
  ('vecteurs', 'Méthode : démontrer un alignement', 7),
  ('reperage-plan', 'Repères et coordonnées d''un point', 1),
  ('reperage-plan', 'Coordonnées d''un vecteur et d''un milieu', 2),
  ('reperage-plan', 'Distance de deux points', 3),
  ('reperage-plan', 'Colinéarité et orthogonalité', 4),
  ('reperage-plan', 'Équations de droites', 5),
  ('reperage-plan', 'Droites parallèles et perpendiculaires', 6),
  ('transformations-plan', 'Symétries', 1),
  ('transformations-plan', 'Translation', 2),
  ('transformations-plan', 'Rotation', 3),
  ('transformations-plan', 'Propriétés de conservation', 4),
  ('transformations-plan', 'Composée de deux symétries', 5),
  ('transformations-plan', 'Figures invariantes', 6)
)
insert into public.notions (chapter_id, titre, ordre)
select c.id, v.titre, v.ordre
from v join maths_3e c on c.slug = v.chapitre
where not exists (
  select 1 from public.notions n
  where n.chapter_id = c.id and n.titre = v.titre
);

-- ---------------------------------------------------------------------
-- Notions des 13 chapitres de maths en 3e.
-- Une notion par partie du cours de chaque chapitre.
-- Les notions déjà présentes (même chapitre, même titre) sont ignorées,
-- puis l'ordre de toutes les notions listées est remis à jour.
-- ---------------------------------------------------------------------

with maths_3e as (
  select c.id, c.slug from public.chapters c
  join public.subjects s on s.id = c.subject_id
  join public.levels   l on l.id = c.level_id
  -- pas de série au collège
  where s.slug = 'maths' and l.slug = '3e' and c.serie_id is null
), v(chapitre, titre, ordre) as (values
  ('racine-carree', 'Définition de la racine carrée', 1),
  ('racine-carree', 'Nombres irrationnels et ensemble des réels', 2),
  ('racine-carree', 'Racine carrée et opérations', 3),
  ('racine-carree', 'Développer avec des radicaux', 4),
  ('racine-carree', 'Rendre rationnel un dénominateur', 5),
  ('racine-carree', 'Valeur absolue', 6),
  ('racine-carree', 'Comparer et encadrer', 7),
  ('equations-inequations-1-inconnue', 'Rappel : développer et factoriser', 1),
  ('equations-inequations-1-inconnue', 'Équation du premier degré', 2),
  ('equations-inequations-1-inconnue', 'Équation produit', 3),
  ('equations-inequations-1-inconnue', 'Équation du type x² = a', 4),
  ('equations-inequations-1-inconnue', 'Équation avec valeur absolue', 5),
  ('equations-inequations-1-inconnue', 'Intervalles', 6),
  ('equations-inequations-1-inconnue', 'Inéquation du premier degré', 7),
  ('equations-inequations-1-inconnue', 'Signe d''un produit', 8),
  ('equations-inequations-1-inconnue', 'Résoudre un problème', 9),
  ('systemes-equations', 'Équation du premier degré à deux inconnues', 1),
  ('systemes-equations', 'Système de deux équations', 2),
  ('systemes-equations', 'Résolution par substitution', 3),
  ('systemes-equations', 'Résolution par combinaison', 4),
  ('systemes-equations', 'Résolution graphique', 5),
  ('systemes-equations', 'Nombre de solutions', 6),
  ('systemes-equations', 'Résoudre un problème avec un système', 7),
  ('systemes-inequations', 'Inéquation du premier degré à deux inconnues', 1),
  ('systemes-inequations', 'Demi-plans', 2),
  ('systemes-inequations', 'Résolution graphique d''une inéquation', 3),
  ('systemes-inequations', 'Système d''inéquations', 4),
  ('systemes-inequations', 'Application : choisir sous contraintes', 5),
  ('statistique', 'Vocabulaire et fréquences', 1),
  ('statistique', 'Effectifs cumulés', 2),
  ('statistique', 'Mode, moyenne et médiane d''une série discrète', 3),
  ('statistique', 'Série regroupée en classes', 4),
  ('statistique', 'Médiane d''une série en classes', 5),
  ('statistique', 'Représentations graphiques', 6),
  ('applications-affines', 'Application linéaire', 1),
  ('applications-affines', 'Application affine', 2),
  ('applications-affines', 'Déterminer une application affine', 3),
  ('applications-affines', 'Sens de variation', 4),
  ('applications-affines', 'Représentation graphique', 5),
  ('applications-affines', 'Application affine par intervalles', 6),
  ('applications-affines', 'Résoudre un problème concret', 7),
  ('theoreme-thales', 'Configuration de Thalès', 1),
  ('theoreme-thales', 'Théorème de Thalès', 2),
  ('theoreme-thales', 'Calculer une longueur', 3),
  ('theoreme-thales', 'Réciproque du théorème de Thalès', 4),
  ('theoreme-thales', 'Cas particulier : la droite des milieux', 5),
  ('theoreme-thales', 'Partager un segment', 6),
  ('theoreme-thales', 'Application : mesurer une hauteur', 7),
  ('angles-inscrits', 'Vocabulaire du cercle', 1),
  ('angles-inscrits', 'Angle au centre et angle inscrit', 2),
  ('angles-inscrits', 'Relation entre angle inscrit et angle au centre', 3),
  ('angles-inscrits', 'Angles inscrits interceptant le même arc', 4),
  ('angles-inscrits', 'Angle inscrit dans un demi-cercle', 5),
  ('angles-inscrits', 'Méthode pour calculer un angle', 6),
  ('relations-trigonometriques', 'Théorème de Pythagore et réciproque', 1),
  ('relations-trigonometriques', 'Relation métrique dans le triangle rectangle', 2),
  ('relations-trigonometriques', 'Cosinus, sinus et tangente d''un angle aigu', 3),
  ('relations-trigonometriques', 'Calculer une longueur', 4),
  ('relations-trigonometriques', 'Calculer un angle', 5),
  ('relations-trigonometriques', 'Relations entre cosinus, sinus et tangente', 6),
  ('relations-trigonometriques', 'Angles remarquables', 7),
  ('geometrie-espace', 'Pyramide', 1),
  ('geometrie-espace', 'Cône de révolution', 2),
  ('geometrie-espace', 'Volumes', 3),
  ('geometrie-espace', 'Aires latérales et totales', 4),
  ('geometrie-espace', 'Patron d''un cône', 5),
  ('geometrie-espace', 'Section par un plan parallèle à la base', 6),
  ('geometrie-espace', 'Tronc de pyramide et tronc de cône', 7),
  ('vecteurs', 'Rappels : vecteurs et égalité', 1),
  ('vecteurs', 'Somme de vecteurs', 2),
  ('vecteurs', 'Différence de deux vecteurs', 3),
  ('vecteurs', 'Produit d''un vecteur par un réel', 4),
  ('vecteurs', 'Vecteurs colinéaires', 5),
  ('vecteurs', 'Milieu et centre de gravité', 6),
  ('vecteurs', 'Méthode : démontrer un alignement', 7),
  ('reperage-plan', 'Repères et coordonnées d''un point', 1),
  ('reperage-plan', 'Coordonnées d''un vecteur et d''un milieu', 2),
  ('reperage-plan', 'Distance de deux points', 3),
  ('reperage-plan', 'Colinéarité et orthogonalité', 4),
  ('reperage-plan', 'Équations de droites', 5),
  ('reperage-plan', 'Droites parallèles et perpendiculaires', 6),
  ('transformations-plan', 'Symétries', 1),
  ('transformations-plan', 'Translation', 2),
  ('transformations-plan', 'Rotation', 3),
  ('transformations-plan', 'Propriétés de conservation', 4),
  ('transformations-plan', 'Composée de deux symétries', 5),
  ('transformations-plan', 'Figures invariantes', 6)
)
update public.notions n
set ordre = v.ordre
from v join maths_3e c on c.slug = v.chapitre
where n.chapter_id = c.id and n.titre = v.titre and n.ordre <> v.ordre;

-- ---------------------------------------------------------------------
-- Notions des 11 chapitres de physique-chimie en 3e.
-- Une notion par partie du cours de chaque chapitre.
-- Les notions déjà présentes (même chapitre, même titre) sont ignorées,
-- puis l'ordre de toutes les notions listées est remis à jour.
-- ---------------------------------------------------------------------

with pc_3e as (
  select c.id, c.slug from public.chapters c
  join public.subjects s on s.id = c.subject_id
  join public.levels   l on l.id = c.level_id
  -- pas de série au collège
  where s.slug = 'physique-chimie' and l.slug = '3e' and c.serie_id is null
), v(chapitre, titre, ordre) as (values
  ('lentilles-minces', 'Les deux sortes de lentilles', 1),
  ('lentilles-minces', 'Vocabulaire, distance focale et vergence', 2),
  ('lentilles-minces', 'Construire une image', 3),
  ('lentilles-minces', 'Caractéristiques d''une image et grandissement', 4),
  ('lentilles-minces', 'La loupe', 5),
  ('lentilles-minces', 'L''œil et ses défauts', 6),
  ('dispersion-lumiere', 'Dispersion de la lumière blanche', 1),
  ('dispersion-lumiere', 'Lumière monochromatique et lumière polychromatique', 2),
  ('dispersion-lumiere', 'Recomposition de la lumière blanche', 3),
  ('dispersion-lumiere', 'Couleur des objets', 4),
  ('dispersion-lumiere', 'L''arc-en-ciel', 5),
  ('forces', 'Notion de force et effets', 1),
  ('forces', 'Classer les forces', 2),
  ('forces', 'Caractéristiques et mesure d''une force', 3),
  ('forces', 'Représenter une force par un vecteur', 4),
  ('forces', 'Équilibre d''un solide soumis à deux forces', 5),
  ('forces', 'Principe des actions réciproques', 6),
  ('travail-puissance', 'Travail d''une force', 1),
  ('travail-puissance', 'Travail moteur, résistant ou nul', 2),
  ('travail-puissance', 'Travail du poids', 3),
  ('travail-puissance', 'Puissance mécanique', 4),
  ('travail-puissance', 'Quelques ordres de grandeur', 5),
  ('electrisation-courant', 'Électrisation par frottement', 1),
  ('electrisation-courant', 'Interprétation : le rôle des électrons', 2),
  ('electrisation-courant', 'Quantité d''électricité', 3),
  ('electrisation-courant', 'Conducteurs et isolants', 4),
  ('electrisation-courant', 'Nature du courant électrique', 5),
  ('electrisation-courant', 'Intensité du courant', 6),
  ('electrisation-courant', 'La foudre et les précautions', 7),
  ('resistance-electrique', 'Conducteur ohmique et résistance', 1),
  ('resistance-electrique', 'Caractéristique et loi d''Ohm', 2),
  ('resistance-electrique', 'Résistance d''un fil', 3),
  ('resistance-electrique', 'Association en série', 4),
  ('resistance-electrique', 'Association en dérivation', 5),
  ('resistance-electrique', 'Rhéostat et potentiomètre', 6),
  ('resistance-electrique', 'Sécurité', 7),
  ('energie-rendement', 'Formes et transformations d''énergie', 1),
  ('energie-rendement', 'Énergie cinétique, potentielle et mécanique', 2),
  ('energie-rendement', 'Puissance et énergie électriques', 3),
  ('energie-rendement', 'Effet Joule', 4),
  ('energie-rendement', 'Rendement', 5),
  ('energie-rendement', 'Économiser l''énergie et protéger l''environnement', 6),
  ('notion-solution', 'Solution, solvant, soluté', 1),
  ('notion-solution', 'Solution saturée et solubilité', 2),
  ('notion-solution', 'Rappel : quantité de matière', 3),
  ('notion-solution', 'Concentration massique et concentration molaire', 4),
  ('notion-solution', 'Préparer une solution par dissolution', 5),
  ('notion-solution', 'Préparer une solution par dilution', 6),
  ('acides-bases', 'Reconnaître une solution avec le BBT', 1),
  ('acides-bases', 'Les ions des solutions acides et basiques', 2),
  ('acides-bases', 'Réaction entre un acide et une base', 3),
  ('acides-bases', 'Trouver le caractère d''un mélange', 4),
  ('acides-bases', 'Dosage d''un acide par une base', 5),
  ('acides-bases', 'Action des acides sur le calcaire', 6),
  ('acides-bases', 'Précautions', 7),
  ('proprietes-metaux', 'Propriétés physiques', 1),
  ('proprietes-metaux', 'Action de l''air à froid : la corrosion', 2),
  ('proprietes-metaux', 'Action du dioxygène à chaud', 3),
  ('proprietes-metaux', 'Action des acides dilués à froid', 4),
  ('proprietes-metaux', 'Calculer avec une équation-bilan', 5),
  ('hydrocarbures', 'Définition et familles', 1),
  ('hydrocarbures', 'Quelques hydrocarbures usuels', 2),
  ('hydrocarbures', 'Trouver une formule à partir de la masse molaire', 3),
  ('hydrocarbures', 'Combustion complète', 4),
  ('hydrocarbures', 'Calculs sur une combustion', 5),
  ('hydrocarbures', 'Combustion incomplète et dangers', 6),
  ('hydrocarbures', 'Hydrocarbures et environnement', 7)
)
insert into public.notions (chapter_id, titre, ordre)
select c.id, v.titre, v.ordre
from v join pc_3e c on c.slug = v.chapitre
where not exists (
  select 1 from public.notions n
  where n.chapter_id = c.id and n.titre = v.titre
);

-- ---------------------------------------------------------------------
-- Notions des 11 chapitres de physique-chimie en 3e.
-- Une notion par partie du cours de chaque chapitre.
-- Les notions déjà présentes (même chapitre, même titre) sont ignorées,
-- puis l'ordre de toutes les notions listées est remis à jour.
-- ---------------------------------------------------------------------

with pc_3e as (
  select c.id, c.slug from public.chapters c
  join public.subjects s on s.id = c.subject_id
  join public.levels   l on l.id = c.level_id
  -- pas de série au collège
  where s.slug = 'physique-chimie' and l.slug = '3e' and c.serie_id is null
), v(chapitre, titre, ordre) as (values
  ('lentilles-minces', 'Les deux sortes de lentilles', 1),
  ('lentilles-minces', 'Vocabulaire, distance focale et vergence', 2),
  ('lentilles-minces', 'Construire une image', 3),
  ('lentilles-minces', 'Caractéristiques d''une image et grandissement', 4),
  ('lentilles-minces', 'La loupe', 5),
  ('lentilles-minces', 'L''œil et ses défauts', 6),
  ('dispersion-lumiere', 'Dispersion de la lumière blanche', 1),
  ('dispersion-lumiere', 'Lumière monochromatique et lumière polychromatique', 2),
  ('dispersion-lumiere', 'Recomposition de la lumière blanche', 3),
  ('dispersion-lumiere', 'Couleur des objets', 4),
  ('dispersion-lumiere', 'L''arc-en-ciel', 5),
  ('forces', 'Notion de force et effets', 1),
  ('forces', 'Classer les forces', 2),
  ('forces', 'Caractéristiques et mesure d''une force', 3),
  ('forces', 'Représenter une force par un vecteur', 4),
  ('forces', 'Équilibre d''un solide soumis à deux forces', 5),
  ('forces', 'Principe des actions réciproques', 6),
  ('travail-puissance', 'Travail d''une force', 1),
  ('travail-puissance', 'Travail moteur, résistant ou nul', 2),
  ('travail-puissance', 'Travail du poids', 3),
  ('travail-puissance', 'Puissance mécanique', 4),
  ('travail-puissance', 'Quelques ordres de grandeur', 5),
  ('electrisation-courant', 'Électrisation par frottement', 1),
  ('electrisation-courant', 'Interprétation : le rôle des électrons', 2),
  ('electrisation-courant', 'Quantité d''électricité', 3),
  ('electrisation-courant', 'Conducteurs et isolants', 4),
  ('electrisation-courant', 'Nature du courant électrique', 5),
  ('electrisation-courant', 'Intensité du courant', 6),
  ('electrisation-courant', 'La foudre et les précautions', 7),
  ('resistance-electrique', 'Conducteur ohmique et résistance', 1),
  ('resistance-electrique', 'Caractéristique et loi d''Ohm', 2),
  ('resistance-electrique', 'Résistance d''un fil', 3),
  ('resistance-electrique', 'Association en série', 4),
  ('resistance-electrique', 'Association en dérivation', 5),
  ('resistance-electrique', 'Rhéostat et potentiomètre', 6),
  ('resistance-electrique', 'Sécurité', 7),
  ('energie-rendement', 'Formes et transformations d''énergie', 1),
  ('energie-rendement', 'Énergie cinétique, potentielle et mécanique', 2),
  ('energie-rendement', 'Puissance et énergie électriques', 3),
  ('energie-rendement', 'Effet Joule', 4),
  ('energie-rendement', 'Rendement', 5),
  ('energie-rendement', 'Économiser l''énergie et protéger l''environnement', 6),
  ('notion-solution', 'Solution, solvant, soluté', 1),
  ('notion-solution', 'Solution saturée et solubilité', 2),
  ('notion-solution', 'Rappel : quantité de matière', 3),
  ('notion-solution', 'Concentration massique et concentration molaire', 4),
  ('notion-solution', 'Préparer une solution par dissolution', 5),
  ('notion-solution', 'Préparer une solution par dilution', 6),
  ('acides-bases', 'Reconnaître une solution avec le BBT', 1),
  ('acides-bases', 'Les ions des solutions acides et basiques', 2),
  ('acides-bases', 'Réaction entre un acide et une base', 3),
  ('acides-bases', 'Trouver le caractère d''un mélange', 4),
  ('acides-bases', 'Dosage d''un acide par une base', 5),
  ('acides-bases', 'Action des acides sur le calcaire', 6),
  ('acides-bases', 'Précautions', 7),
  ('proprietes-metaux', 'Propriétés physiques', 1),
  ('proprietes-metaux', 'Action de l''air à froid : la corrosion', 2),
  ('proprietes-metaux', 'Action du dioxygène à chaud', 3),
  ('proprietes-metaux', 'Action des acides dilués à froid', 4),
  ('proprietes-metaux', 'Calculer avec une équation-bilan', 5),
  ('hydrocarbures', 'Définition et familles', 1),
  ('hydrocarbures', 'Quelques hydrocarbures usuels', 2),
  ('hydrocarbures', 'Trouver une formule à partir de la masse molaire', 3),
  ('hydrocarbures', 'Combustion complète', 4),
  ('hydrocarbures', 'Calculs sur une combustion', 5),
  ('hydrocarbures', 'Combustion incomplète et dangers', 6),
  ('hydrocarbures', 'Hydrocarbures et environnement', 7)
)
update public.notions n
set ordre = v.ordre
from v join pc_3e c on c.slug = v.chapitre
where n.chapter_id = c.id and n.titre = v.titre and n.ordre <> v.ordre;

-- ---------------------------------------------------------------------
-- Physique ou chimie : la partie de chaque chapitre de physique-chimie.
-- ---------------------------------------------------------------------

-- Les chapitres de chimie de Terminale S2 et de 3e. Tous les autres
-- chapitres de physique-chimie sont de la physique.
update public.chapters c
set partie = case
  when l.slug = 'terminale' and c.slug in (
    'alcools', 'amines', 'acides-carboxyliques', 'cinetique-chimique',
    'autoprotolyse-ph', 'acide-fort-base-forte', 'acides-bases-faibles',
    'acide-faible-base-forte', 'acides-alpha-amines'
  ) then 'Chimie'
  when l.slug = '3e' and c.slug in (
    'notion-solution', 'acides-bases', 'proprietes-metaux', 'hydrocarbures'
  ) then 'Chimie'
  else 'Physique'
end
from public.subjects s, public.levels l
where s.id = c.subject_id
  and l.id = c.level_id
  and s.slug = 'physique-chimie'
  and l.slug in ('terminale', '3e')
  and c.partie is null;

-- ---------------------------------------------------------------------
-- Terminale S1 : 17 chapitres de maths.
-- Programme officiel de mathématiques, Terminales S1 et S3 (2006),
-- publié par l'Office du Bac.
-- ---------------------------------------------------------------------

insert into public.chapters (subject_id, level_id, serie_id, titre, slug, ordre)
select s.id, l.id, se.id, v.titre, v.slug, v.ordre
from (values
  ('Limites et continuité', 'limites-continuite', 1),
  ('Dérivation, accroissements finis et primitives', 'derivation-accroissements-finis', 2),
  ('Fonctions logarithmes', 'fonctions-logarithmes', 3),
  ('Fonctions exponentielles et puissances', 'fonctions-exponentielles-puissances', 4),
  ('Suites numériques', 'suites-numeriques', 5),
  ('Calcul intégral', 'calcul-integral', 6),
  ('Équations différentielles', 'equations-differentielles', 7),
  ('Probabilités', 'probabilites', 8),
  ('Nombres complexes', 'nombres-complexes', 9),
  ('Arithmétique', 'arithmetique', 10),
  ('Calcul barycentrique et lignes de niveau', 'calcul-barycentrique', 11),
  ('Applications affines et isométries du plan', 'applications-affines-isometries', 12),
  ('Similitudes planes directes', 'similitudes-directes', 13),
  ('Produit vectoriel et produit mixte', 'produit-vectoriel-mixte', 14),
  ('Transformations élémentaires de l''espace', 'transformations-espace', 15),
  ('Courbes paramétrées', 'courbes-parametrees', 16),
  ('Coniques', 'coniques', 17)
) as v(titre, slug, ordre)
cross join (select id from public.subjects where slug = 'maths') s
cross join (select id from public.levels   where slug = 'terminale') l
cross join (select se.id from public.series se
            join public.levels l2 on l2.id = se.level_id
            where l2.slug = 'terminale' and se.slug = 's1') se
where not exists (
  select 1 from public.chapters c
  where c.subject_id = s.id and c.level_id = l.id
    and c.serie_id = se.id and c.slug = v.slug
);

-- ---------------------------------------------------------------------
-- Terminale S1 : 24 chapitres de physique-chimie.
-- Le programme officiel (2008) est commun à la S1 et à la S2 : on
-- recopie les chapitres de la S2, avec les mêmes slugs.
-- ---------------------------------------------------------------------

insert into public.chapters (subject_id, level_id, serie_id, titre, slug, ordre, partie)
select c.subject_id, c.level_id, s1.id, c.titre, c.slug, c.ordre, c.partie
from public.chapters c
join public.subjects s  on s.id = c.subject_id and s.slug = 'physique-chimie'
join public.levels   l  on l.id = c.level_id   and l.slug = 'terminale'
join public.series   s2 on s2.id = c.serie_id  and s2.slug = 's2'
join public.series   s1 on s1.level_id = l.id  and s1.slug = 's1'
where not c.archive
  and not exists (
    select 1 from public.chapters x
    where x.subject_id = c.subject_id and x.level_id = c.level_id
      and x.serie_id = s1.id and x.slug = c.slug
  );

-- ---------------------------------------------------------------------
-- Notions des 17 chapitres de maths en Terminale S1 : une par partie du
-- cours. Celles déjà présentes sont ignorées, puis l'ordre est remis à jour.
-- ---------------------------------------------------------------------

with maths_ts1 as (
  select c.id, c.slug from public.chapters c
  join public.subjects s on s.id = c.subject_id
  join public.levels   l on l.id = c.level_id
  join public.series  se on se.id = c.serie_id
  where s.slug = 'maths' and l.slug = 'terminale' and se.slug = 's1'
), v(chapitre, titre, ordre) as (values
  ('limites-continuite', 'Limites des fonctions de référence', 1),
  ('limites-continuite', 'Opérations sur les limites et formes indéterminées', 2),
  ('limites-continuite', 'Limites à gauche et à droite', 3),
  ('limites-continuite', 'Théorèmes de comparaison', 4),
  ('limites-continuite', 'Limite d''une fonction composée', 5),
  ('limites-continuite', 'Limites trigonométriques en 0', 6),
  ('limites-continuite', 'Asymptotes et branches infinies', 7),
  ('limites-continuite', 'Continuité', 8),
  ('limites-continuite', 'Théorème des valeurs intermédiaires', 9),
  ('limites-continuite', 'Bijection et fonction réciproque', 10),
  ('limites-continuite', 'Équations fonctionnelles', 11),
  ('derivation-accroissements-finis', 'Nombre dérivé et tangente', 1),
  ('derivation-accroissements-finis', 'Dérivées usuelles et opérations', 2),
  ('derivation-accroissements-finis', 'Dérivée d''une fonction composée', 3),
  ('derivation-accroissements-finis', 'Dérivée d''une fonction réciproque', 4),
  ('derivation-accroissements-finis', 'Sens de variation et extremums', 5),
  ('derivation-accroissements-finis', 'Dérivées successives et points d''inflexion', 6),
  ('derivation-accroissements-finis', 'Théorème des accroissements finis', 7),
  ('derivation-accroissements-finis', 'Inégalité des accroissements finis', 8),
  ('derivation-accroissements-finis', 'Primitives : définition et propriétés', 9),
  ('derivation-accroissements-finis', 'Calcul de primitives', 10),
  ('fonctions-logarithmes', 'Définition de la fonction ln', 1),
  ('fonctions-logarithmes', 'Propriétés algébriques', 2),
  ('fonctions-logarithmes', 'Dérivée et sens de variation', 3),
  ('fonctions-logarithmes', 'Limites aux bornes', 4),
  ('fonctions-logarithmes', 'Équations et inéquations avec ln', 5),
  ('fonctions-logarithmes', 'Étude de fonctions contenant ln', 6),
  ('fonctions-logarithmes', 'Primitives de la forme u''/u', 7),
  ('fonctions-logarithmes', 'Logarithmes de base a', 8),
  ('fonctions-exponentielles-puissances', 'Définition comme réciproque de ln', 1),
  ('fonctions-exponentielles-puissances', 'Propriétés algébriques', 2),
  ('fonctions-exponentielles-puissances', 'Dérivée, sens de variation et courbe', 3),
  ('fonctions-exponentielles-puissances', 'Limites usuelles et croissances comparées', 4),
  ('fonctions-exponentielles-puissances', 'Équations et inéquations avec exp', 5),
  ('fonctions-exponentielles-puissances', 'Fonctions de la forme e^u', 6),
  ('fonctions-exponentielles-puissances', 'Primitives de la forme u''e^u', 7),
  ('fonctions-exponentielles-puissances', 'Exponentielles de base a', 8),
  ('fonctions-exponentielles-puissances', 'Fonctions puissances', 9),
  ('suites-numeriques', 'Suites arithmétiques et géométriques', 1),
  ('suites-numeriques', 'Sens de variation d''une suite', 2),
  ('suites-numeriques', 'Raisonnement par récurrence', 3),
  ('suites-numeriques', 'Suites majorées, minorées, bornées', 4),
  ('suites-numeriques', 'Limite d''une suite', 5),
  ('suites-numeriques', 'Suites de référence et croissances comparées', 6),
  ('suites-numeriques', 'Convergence des suites monotones', 7),
  ('suites-numeriques', 'Suites récurrentes u(n+1) = f(u(n))', 8),
  ('suites-numeriques', 'Approcher la limite avec les accroissements finis', 9),
  ('suites-numeriques', 'Utiliser une suite auxiliaire', 10),
  ('calcul-integral', 'Intégrale d''une fonction continue', 1),
  ('calcul-integral', 'Linéarité et relation de Chasles', 2),
  ('calcul-integral', 'Intégrale et ordre, inégalité de la moyenne', 3),
  ('calcul-integral', 'Intégration par parties', 4),
  ('calcul-integral', 'Changement de variable affine', 5),
  ('calcul-integral', 'Fonctions définies par une intégrale', 6),
  ('calcul-integral', 'Calcul d''aires', 7),
  ('calcul-integral', 'Calcul de volumes', 8),
  ('calcul-integral', 'Centre d''inertie d''une plaque', 9),
  ('calcul-integral', 'Valeurs approchées d''une intégrale', 10),
  ('equations-differentielles', 'Vocabulaire', 1),
  ('equations-differentielles', 'Équations y'' = ay', 2),
  ('equations-differentielles', 'Équations y'' = ay + b', 3),
  ('equations-differentielles', 'Équations ay'''' + by'' + cy = 0', 4),
  ('equations-differentielles', 'Équations y'''' + ω²y = 0', 5),
  ('equations-differentielles', 'Équations avec second membre', 6),
  ('equations-differentielles', 'Second membre de la forme A cos αt + B sin αt', 7),
  ('probabilites', 'Rappels de Première : dénombrer', 1),
  ('probabilites', 'Vocabulaire et équiprobabilité', 2),
  ('probabilites', 'Probabilité conditionnelle', 3),
  ('probabilites', 'Indépendance', 4),
  ('probabilites', 'Formule des probabilités totales', 5),
  ('probabilites', 'Probabilités et suites', 6),
  ('probabilites', 'Variable aléatoire, loi et fonction de répartition', 7),
  ('probabilites', 'Espérance, variance et écart-type', 8),
  ('probabilites', 'Épreuve de Bernoulli et loi binomiale', 9),
  ('probabilites', 'Trouver un nombre d''épreuves', 10),
  ('nombres-complexes', 'Forme algébrique et opérations', 1),
  ('nombres-complexes', 'Conjugué d''un nombre complexe', 2),
  ('nombres-complexes', 'Représentation géométrique', 3),
  ('nombres-complexes', 'Module, argument et forme trigonométrique', 4),
  ('nombres-complexes', 'Notation exponentielle, formules de Moivre et d''Euler', 5),
  ('nombres-complexes', 'Linéarisation', 6),
  ('nombres-complexes', 'Transformer p cos x + q sin x', 7),
  ('nombres-complexes', 'Sommes et factorisation par l''angle moitié', 8),
  ('nombres-complexes', 'Équations du second degré dans ℂ', 9),
  ('nombres-complexes', 'Racines n-ièmes', 10),
  ('nombres-complexes', 'Nombres complexes et géométrie', 11),
  ('nombres-complexes', 'Ensembles de points', 12),
  ('arithmetique', 'Divisibilité dans ℤ', 1),
  ('arithmetique', 'Division euclidienne', 2),
  ('arithmetique', 'Congruences', 3),
  ('arithmetique', 'Systèmes de numération', 4),
  ('arithmetique', 'PGCD et algorithme d''Euclide', 5),
  ('arithmetique', 'Nombres premiers entre eux : Bézout et Gauss', 6),
  ('arithmetique', 'Équations ax + by = c dans ℤ', 7),
  ('arithmetique', 'Nombres premiers et décomposition', 8),
  ('arithmetique', 'PPCM', 9),
  ('arithmetique', 'Petit théorème de Fermat', 10),
  ('calcul-barycentrique', 'Rappels sur le barycentre', 1),
  ('calcul-barycentrique', 'Réduire une somme de vecteurs', 2),
  ('calcul-barycentrique', 'Réduire une somme de carrés de distances', 3),
  ('calcul-barycentrique', 'Lignes de niveau usuelles avec deux points', 4),
  ('calcul-barycentrique', 'Lignes de niveau de l''angle (MA, MB)', 5),
  ('calcul-barycentrique', 'Points cocycliques', 6),
  ('applications-affines-isometries', 'Applications affines', 1),
  ('applications-affines-isometries', 'Points invariants', 2),
  ('applications-affines-isometries', 'Isométries du plan', 3),
  ('applications-affines-isometries', 'Composée de deux réflexions', 4),
  ('applications-affines-isometries', 'Composer des déplacements', 5),
  ('applications-affines-isometries', 'Antidéplacements et symétrie glissée', 6),
  ('applications-affines-isometries', 'Classer une isométrie', 7),
  ('similitudes-directes', 'Écriture complexe des transformations usuelles', 1),
  ('similitudes-directes', 'Définition d''une similitude plane directe', 2),
  ('similitudes-directes', 'Éléments caractéristiques', 3),
  ('similitudes-directes', 'Propriétés des similitudes directes', 4),
  ('similitudes-directes', 'Composée et réciproque', 5),
  ('similitudes-directes', 'Déterminer une similitude à partir de deux points et de leurs images', 6),
  ('similitudes-directes', 'Triangles directement semblables', 7),
  ('similitudes-directes', 'Lieux géométriques', 8),
  ('produit-vectoriel-mixte', 'Orientation de l''espace', 1),
  ('produit-vectoriel-mixte', 'Définition du produit vectoriel', 2),
  ('produit-vectoriel-mixte', 'Propriétés et expression analytique', 3),
  ('produit-vectoriel-mixte', 'Aires et alignement', 4),
  ('produit-vectoriel-mixte', 'Équation d''un plan', 5),
  ('produit-vectoriel-mixte', 'Distances', 6),
  ('produit-vectoriel-mixte', 'Produit mixte et volumes', 7),
  ('produit-vectoriel-mixte', 'Ensembles de points', 8),
  ('transformations-espace', 'Translations et homothéties', 1),
  ('transformations-espace', 'Réflexion par rapport à un plan', 2),
  ('transformations-espace', 'Rotation autour d''un axe', 3),
  ('transformations-espace', 'Demi-tour', 4),
  ('transformations-espace', 'Composée de deux réflexions', 5),
  ('transformations-espace', 'Décomposer une translation ou une rotation', 6),
  ('courbes-parametrees', 'Définition', 1),
  ('courbes-parametrees', 'Vecteur dérivé et tangente', 2),
  ('courbes-parametrees', 'Interprétation cinématique', 3),
  ('courbes-parametrees', 'Réduire le domaine d''étude', 4),
  ('courbes-parametrees', 'Plan d''étude d''une courbe paramétrée', 5),
  ('courbes-parametrees', 'Deux exemples célèbres : cycloïde et astroïde', 6),
  ('coniques', 'Définition par foyer et directrice', 1),
  ('coniques', 'Parabole', 2),
  ('coniques', 'Ellipse', 3),
  ('coniques', 'Hyperbole', 4),
  ('coniques', 'Définition bifocale', 5),
  ('coniques', 'Reconnaître une conique', 6),
  ('coniques', 'Représentations paramétriques et tangentes', 7)
)
insert into public.notions (chapter_id, titre, ordre)
select c.id, v.titre, v.ordre
from v join maths_ts1 c on c.slug = v.chapitre
where not exists (
  select 1 from public.notions n where n.chapter_id = c.id and n.titre = v.titre
);

with maths_ts1 as (
  select c.id, c.slug from public.chapters c
  join public.subjects s on s.id = c.subject_id
  join public.levels   l on l.id = c.level_id
  join public.series  se on se.id = c.serie_id
  where s.slug = 'maths' and l.slug = 'terminale' and se.slug = 's1'
), v(chapitre, titre, ordre) as (values
  ('limites-continuite', 'Limites des fonctions de référence', 1),
  ('limites-continuite', 'Opérations sur les limites et formes indéterminées', 2),
  ('limites-continuite', 'Limites à gauche et à droite', 3),
  ('limites-continuite', 'Théorèmes de comparaison', 4),
  ('limites-continuite', 'Limite d''une fonction composée', 5),
  ('limites-continuite', 'Limites trigonométriques en 0', 6),
  ('limites-continuite', 'Asymptotes et branches infinies', 7),
  ('limites-continuite', 'Continuité', 8),
  ('limites-continuite', 'Théorème des valeurs intermédiaires', 9),
  ('limites-continuite', 'Bijection et fonction réciproque', 10),
  ('limites-continuite', 'Équations fonctionnelles', 11),
  ('derivation-accroissements-finis', 'Nombre dérivé et tangente', 1),
  ('derivation-accroissements-finis', 'Dérivées usuelles et opérations', 2),
  ('derivation-accroissements-finis', 'Dérivée d''une fonction composée', 3),
  ('derivation-accroissements-finis', 'Dérivée d''une fonction réciproque', 4),
  ('derivation-accroissements-finis', 'Sens de variation et extremums', 5),
  ('derivation-accroissements-finis', 'Dérivées successives et points d''inflexion', 6),
  ('derivation-accroissements-finis', 'Théorème des accroissements finis', 7),
  ('derivation-accroissements-finis', 'Inégalité des accroissements finis', 8),
  ('derivation-accroissements-finis', 'Primitives : définition et propriétés', 9),
  ('derivation-accroissements-finis', 'Calcul de primitives', 10),
  ('fonctions-logarithmes', 'Définition de la fonction ln', 1),
  ('fonctions-logarithmes', 'Propriétés algébriques', 2),
  ('fonctions-logarithmes', 'Dérivée et sens de variation', 3),
  ('fonctions-logarithmes', 'Limites aux bornes', 4),
  ('fonctions-logarithmes', 'Équations et inéquations avec ln', 5),
  ('fonctions-logarithmes', 'Étude de fonctions contenant ln', 6),
  ('fonctions-logarithmes', 'Primitives de la forme u''/u', 7),
  ('fonctions-logarithmes', 'Logarithmes de base a', 8),
  ('fonctions-exponentielles-puissances', 'Définition comme réciproque de ln', 1),
  ('fonctions-exponentielles-puissances', 'Propriétés algébriques', 2),
  ('fonctions-exponentielles-puissances', 'Dérivée, sens de variation et courbe', 3),
  ('fonctions-exponentielles-puissances', 'Limites usuelles et croissances comparées', 4),
  ('fonctions-exponentielles-puissances', 'Équations et inéquations avec exp', 5),
  ('fonctions-exponentielles-puissances', 'Fonctions de la forme e^u', 6),
  ('fonctions-exponentielles-puissances', 'Primitives de la forme u''e^u', 7),
  ('fonctions-exponentielles-puissances', 'Exponentielles de base a', 8),
  ('fonctions-exponentielles-puissances', 'Fonctions puissances', 9),
  ('suites-numeriques', 'Suites arithmétiques et géométriques', 1),
  ('suites-numeriques', 'Sens de variation d''une suite', 2),
  ('suites-numeriques', 'Raisonnement par récurrence', 3),
  ('suites-numeriques', 'Suites majorées, minorées, bornées', 4),
  ('suites-numeriques', 'Limite d''une suite', 5),
  ('suites-numeriques', 'Suites de référence et croissances comparées', 6),
  ('suites-numeriques', 'Convergence des suites monotones', 7),
  ('suites-numeriques', 'Suites récurrentes u(n+1) = f(u(n))', 8),
  ('suites-numeriques', 'Approcher la limite avec les accroissements finis', 9),
  ('suites-numeriques', 'Utiliser une suite auxiliaire', 10),
  ('calcul-integral', 'Intégrale d''une fonction continue', 1),
  ('calcul-integral', 'Linéarité et relation de Chasles', 2),
  ('calcul-integral', 'Intégrale et ordre, inégalité de la moyenne', 3),
  ('calcul-integral', 'Intégration par parties', 4),
  ('calcul-integral', 'Changement de variable affine', 5),
  ('calcul-integral', 'Fonctions définies par une intégrale', 6),
  ('calcul-integral', 'Calcul d''aires', 7),
  ('calcul-integral', 'Calcul de volumes', 8),
  ('calcul-integral', 'Centre d''inertie d''une plaque', 9),
  ('calcul-integral', 'Valeurs approchées d''une intégrale', 10),
  ('equations-differentielles', 'Vocabulaire', 1),
  ('equations-differentielles', 'Équations y'' = ay', 2),
  ('equations-differentielles', 'Équations y'' = ay + b', 3),
  ('equations-differentielles', 'Équations ay'''' + by'' + cy = 0', 4),
  ('equations-differentielles', 'Équations y'''' + ω²y = 0', 5),
  ('equations-differentielles', 'Équations avec second membre', 6),
  ('equations-differentielles', 'Second membre de la forme A cos αt + B sin αt', 7),
  ('probabilites', 'Rappels de Première : dénombrer', 1),
  ('probabilites', 'Vocabulaire et équiprobabilité', 2),
  ('probabilites', 'Probabilité conditionnelle', 3),
  ('probabilites', 'Indépendance', 4),
  ('probabilites', 'Formule des probabilités totales', 5),
  ('probabilites', 'Probabilités et suites', 6),
  ('probabilites', 'Variable aléatoire, loi et fonction de répartition', 7),
  ('probabilites', 'Espérance, variance et écart-type', 8),
  ('probabilites', 'Épreuve de Bernoulli et loi binomiale', 9),
  ('probabilites', 'Trouver un nombre d''épreuves', 10),
  ('nombres-complexes', 'Forme algébrique et opérations', 1),
  ('nombres-complexes', 'Conjugué d''un nombre complexe', 2),
  ('nombres-complexes', 'Représentation géométrique', 3),
  ('nombres-complexes', 'Module, argument et forme trigonométrique', 4),
  ('nombres-complexes', 'Notation exponentielle, formules de Moivre et d''Euler', 5),
  ('nombres-complexes', 'Linéarisation', 6),
  ('nombres-complexes', 'Transformer p cos x + q sin x', 7),
  ('nombres-complexes', 'Sommes et factorisation par l''angle moitié', 8),
  ('nombres-complexes', 'Équations du second degré dans ℂ', 9),
  ('nombres-complexes', 'Racines n-ièmes', 10),
  ('nombres-complexes', 'Nombres complexes et géométrie', 11),
  ('nombres-complexes', 'Ensembles de points', 12),
  ('arithmetique', 'Divisibilité dans ℤ', 1),
  ('arithmetique', 'Division euclidienne', 2),
  ('arithmetique', 'Congruences', 3),
  ('arithmetique', 'Systèmes de numération', 4),
  ('arithmetique', 'PGCD et algorithme d''Euclide', 5),
  ('arithmetique', 'Nombres premiers entre eux : Bézout et Gauss', 6),
  ('arithmetique', 'Équations ax + by = c dans ℤ', 7),
  ('arithmetique', 'Nombres premiers et décomposition', 8),
  ('arithmetique', 'PPCM', 9),
  ('arithmetique', 'Petit théorème de Fermat', 10),
  ('calcul-barycentrique', 'Rappels sur le barycentre', 1),
  ('calcul-barycentrique', 'Réduire une somme de vecteurs', 2),
  ('calcul-barycentrique', 'Réduire une somme de carrés de distances', 3),
  ('calcul-barycentrique', 'Lignes de niveau usuelles avec deux points', 4),
  ('calcul-barycentrique', 'Lignes de niveau de l''angle (MA, MB)', 5),
  ('calcul-barycentrique', 'Points cocycliques', 6),
  ('applications-affines-isometries', 'Applications affines', 1),
  ('applications-affines-isometries', 'Points invariants', 2),
  ('applications-affines-isometries', 'Isométries du plan', 3),
  ('applications-affines-isometries', 'Composée de deux réflexions', 4),
  ('applications-affines-isometries', 'Composer des déplacements', 5),
  ('applications-affines-isometries', 'Antidéplacements et symétrie glissée', 6),
  ('applications-affines-isometries', 'Classer une isométrie', 7),
  ('similitudes-directes', 'Écriture complexe des transformations usuelles', 1),
  ('similitudes-directes', 'Définition d''une similitude plane directe', 2),
  ('similitudes-directes', 'Éléments caractéristiques', 3),
  ('similitudes-directes', 'Propriétés des similitudes directes', 4),
  ('similitudes-directes', 'Composée et réciproque', 5),
  ('similitudes-directes', 'Déterminer une similitude à partir de deux points et de leurs images', 6),
  ('similitudes-directes', 'Triangles directement semblables', 7),
  ('similitudes-directes', 'Lieux géométriques', 8),
  ('produit-vectoriel-mixte', 'Orientation de l''espace', 1),
  ('produit-vectoriel-mixte', 'Définition du produit vectoriel', 2),
  ('produit-vectoriel-mixte', 'Propriétés et expression analytique', 3),
  ('produit-vectoriel-mixte', 'Aires et alignement', 4),
  ('produit-vectoriel-mixte', 'Équation d''un plan', 5),
  ('produit-vectoriel-mixte', 'Distances', 6),
  ('produit-vectoriel-mixte', 'Produit mixte et volumes', 7),
  ('produit-vectoriel-mixte', 'Ensembles de points', 8),
  ('transformations-espace', 'Translations et homothéties', 1),
  ('transformations-espace', 'Réflexion par rapport à un plan', 2),
  ('transformations-espace', 'Rotation autour d''un axe', 3),
  ('transformations-espace', 'Demi-tour', 4),
  ('transformations-espace', 'Composée de deux réflexions', 5),
  ('transformations-espace', 'Décomposer une translation ou une rotation', 6),
  ('courbes-parametrees', 'Définition', 1),
  ('courbes-parametrees', 'Vecteur dérivé et tangente', 2),
  ('courbes-parametrees', 'Interprétation cinématique', 3),
  ('courbes-parametrees', 'Réduire le domaine d''étude', 4),
  ('courbes-parametrees', 'Plan d''étude d''une courbe paramétrée', 5),
  ('courbes-parametrees', 'Deux exemples célèbres : cycloïde et astroïde', 6),
  ('coniques', 'Définition par foyer et directrice', 1),
  ('coniques', 'Parabole', 2),
  ('coniques', 'Ellipse', 3),
  ('coniques', 'Hyperbole', 4),
  ('coniques', 'Définition bifocale', 5),
  ('coniques', 'Reconnaître une conique', 6),
  ('coniques', 'Représentations paramétriques et tangentes', 7)
)
update public.notions n
set ordre = v.ordre
from v join maths_ts1 c on c.slug = v.chapitre
where n.chapter_id = c.id and n.titre = v.titre and n.ordre <> v.ordre;

-- ---------------------------------------------------------------------
-- Notions de physique-chimie en Terminale S1. Cinématique et dynamique
-- ont chacune une partie de plus qu'en S2.
-- ---------------------------------------------------------------------

with pc_ts1 as (
  select c.id, c.slug from public.chapters c
  join public.subjects s on s.id = c.subject_id
  join public.levels   l on l.id = c.level_id
  join public.series  se on se.id = c.serie_id
  where s.slug = 'physique-chimie' and l.slug = 'terminale' and se.slug = 's1'
), v(chapitre, titre, ordre) as (values
  ('cinematique-point', 'Référentiel et relativité du mouvement', 1),
  ('cinematique-point', 'Repérer un point', 2),
  ('cinematique-point', 'Vecteur vitesse', 3),
  ('cinematique-point', 'Vecteur accélération', 4),
  ('cinematique-point', 'Composition des vitesses', 5),
  ('cinematique-point', 'Mouvements rectilignes uniforme et uniformément varié', 6),
  ('cinematique-point', 'Mouvement rectiligne sinusoïdal', 7),
  ('cinematique-point', 'Mouvement circulaire uniforme', 8),
  ('cinematique-point', 'Mouvement circulaire uniformément varié', 9),
  ('cinematique-point', 'Mouvement circulaire sinusoïdal', 10),
  ('bases-dynamique', 'Centre d''inertie', 1),
  ('bases-dynamique', 'Quantité de mouvement', 2),
  ('bases-dynamique', 'Principe de l''inertie et référentiels galiléens', 3),
  ('bases-dynamique', 'Relation fondamentale et théorème du centre d''inertie', 4),
  ('bases-dynamique', 'Moment d''inertie et théorème d''Huygens', 5),
  ('bases-dynamique', 'Théorème de l''accélération angulaire', 6),
  ('bases-dynamique', 'Théorème de l''énergie cinétique', 7),
  ('bases-dynamique', 'Conservation de la quantité de mouvement et chocs', 8)
)
insert into public.notions (chapter_id, titre, ordre)
select c.id, v.titre, v.ordre
from v join pc_ts1 c on c.slug = v.chapitre
where not exists (
  select 1 from public.notions n where n.chapter_id = c.id and n.titre = v.titre
);

with pc_ts1 as (
  select c.id, c.slug from public.chapters c
  join public.subjects s on s.id = c.subject_id
  join public.levels   l on l.id = c.level_id
  join public.series  se on se.id = c.serie_id
  where s.slug = 'physique-chimie' and l.slug = 'terminale' and se.slug = 's1'
), v(chapitre, titre, ordre) as (values
  ('cinematique-point', 'Référentiel et relativité du mouvement', 1),
  ('cinematique-point', 'Repérer un point', 2),
  ('cinematique-point', 'Vecteur vitesse', 3),
  ('cinematique-point', 'Vecteur accélération', 4),
  ('cinematique-point', 'Composition des vitesses', 5),
  ('cinematique-point', 'Mouvements rectilignes uniforme et uniformément varié', 6),
  ('cinematique-point', 'Mouvement rectiligne sinusoïdal', 7),
  ('cinematique-point', 'Mouvement circulaire uniforme', 8),
  ('cinematique-point', 'Mouvement circulaire uniformément varié', 9),
  ('cinematique-point', 'Mouvement circulaire sinusoïdal', 10),
  ('bases-dynamique', 'Centre d''inertie', 1),
  ('bases-dynamique', 'Quantité de mouvement', 2),
  ('bases-dynamique', 'Principe de l''inertie et référentiels galiléens', 3),
  ('bases-dynamique', 'Relation fondamentale et théorème du centre d''inertie', 4),
  ('bases-dynamique', 'Moment d''inertie et théorème d''Huygens', 5),
  ('bases-dynamique', 'Théorème de l''accélération angulaire', 6),
  ('bases-dynamique', 'Théorème de l''énergie cinétique', 7),
  ('bases-dynamique', 'Conservation de la quantité de mouvement et chocs', 8)
)
update public.notions n
set ordre = v.ordre
from v join pc_ts1 c on c.slug = v.chapitre
where n.chapter_id = c.id and n.titre = v.titre and n.ordre <> v.ordre;

-- Les 22 autres chapitres ont les mêmes notions qu'en S2.
insert into public.notions (chapter_id, titre, ordre)
select x.id, n.titre, n.ordre
from public.notions n
join public.chapters c  on c.id = n.chapter_id
join public.subjects s  on s.id = c.subject_id and s.slug = 'physique-chimie'
join public.levels   l  on l.id = c.level_id   and l.slug = 'terminale'
join public.series   s2 on s2.id = c.serie_id  and s2.slug = 's2'
join public.series   s1 on s1.level_id = l.id  and s1.slug = 's1'
join public.chapters x  on x.subject_id = c.subject_id and x.level_id = c.level_id
                       and x.serie_id = s1.id and x.slug = c.slug
where c.slug not in ('cinematique-point', 'bases-dynamique')
  and not exists (
    select 1 from public.notions y where y.chapter_id = x.id and y.titre = n.titre
  );
