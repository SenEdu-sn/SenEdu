-- Notions des chapitres 3 à 12 de maths en Terminale S2.
-- Rejouable : les notions déjà présentes sont ignorées.

begin;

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

commit;
