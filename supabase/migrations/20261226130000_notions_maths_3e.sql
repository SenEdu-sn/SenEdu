-- Notions des 13 chapitres de maths en 3e.
-- Rejouable : les notions déjà présentes sont ignorées.

begin;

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

commit;
