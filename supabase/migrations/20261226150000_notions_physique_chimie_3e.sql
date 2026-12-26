-- Notions des 11 chapitres de physique-chimie en 3e.
-- Rejouable : les notions déjà présentes sont ignorées.

begin;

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

commit;
