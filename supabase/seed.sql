-- SenEdu — données de départ du référentiel
-- Les niveaux, séries, matières et examens sont complets.
-- Chapitres : maths et physique-chimie en Terminale S2 et en 3e.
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
