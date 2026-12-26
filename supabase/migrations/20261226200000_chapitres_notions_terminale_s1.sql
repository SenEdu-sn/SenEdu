-- =====================================================================
-- Terminale S1 : chapitres et notions de maths et de physique-chimie.
-- Rejouable : ce qui existe déjà est ignoré.
-- =====================================================================

begin;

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

commit;
