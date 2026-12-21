-- =====================================================================
-- Chapitres de mathématiques en Terminale S2, alignés sur le programme
-- officiel (Terminales S2 et S4, 2006, publié par l'Office du Bac).
--
-- Changements par rapport au seed initial :
--   * « Géométrie dans l'espace » est archivé : il n'est pas au programme
--     de S2 (seulement en S1/S3). Archivé plutôt que supprimé pour ne pas
--     perdre d'éventuelles ressources liées.
--   * Ajout de « Étude des fonctions usuelles ».
--   * « Dérivation et étude de fonctions » devient « Dérivation et primitives ».
--   * Logarithme avant exponentielle (exp est définie comme réciproque de ln).
--   * Ordre aligné sur le programme : analyse, organisation des données,
--     algèbre et géométrie.
-- Les routes du site utilisent l'id du chapitre : changer les slugs ne
-- casse aucun lien.
-- =====================================================================

begin;

create temporary table ts2_maths on commit drop as
select s.id as subject_id, l.id as level_id, se.id as serie_id
from public.subjects s
cross join public.levels l
join public.series se on se.level_id = l.id
where s.slug = 'maths' and l.slug = 'terminale' and se.slug = 's2';

-- 1. Chapitres existants : nouveaux titres, slugs et ordre
update public.chapters c
set titre = v.titre, slug = v.nouveau_slug, ordre = v.ordre, archive = false
from (values
  ('limites-continuite',          'limites-continuite',          'Limites et continuité',          1),
  ('derivation-etude-fonctions',  'derivation-primitives',       'Dérivation et primitives',       2),
  ('fonctions-logarithmes',       'fonction-logarithme',         'Fonction logarithme népérien',   4),
  ('fonctions-exponentielles',    'fonction-exponentielle',      'Fonction exponentielle',         5),
  ('suites-numeriques',           'suites-numeriques',           'Suites numériques',              6),
  ('calcul-integral',             'calcul-integral',             'Calcul intégral',                7),
  ('equations-differentielles',   'equations-differentielles',   'Équations différentielles',      8),
  ('statistique-deux-variables',  'statistique-deux-variables',  'Statistique à deux variables',   9),
  ('probabilites',                'probabilites',                'Probabilités',                  10),
  ('nombres-complexes',           'nombres-complexes',           'Nombres complexes',             11),
  ('similitudes-planes',          'similitudes-planes',          'Similitudes planes directes',   12)
) as v(ancien_slug, nouveau_slug, titre, ordre), ts2_maths t
where c.subject_id = t.subject_id
  and c.level_id   = t.level_id
  and c.serie_id   = t.serie_id
  and c.slug       = v.ancien_slug;

-- 2. Hors programme S2 : archivé
update public.chapters c
set archive = true, ordre = 99
from ts2_maths t
where c.subject_id = t.subject_id
  and c.level_id   = t.level_id
  and c.serie_id   = t.serie_id
  and c.slug       = 'geometrie-espace';

-- 3. Nouveau chapitre (ignoré s'il existe déjà)
insert into public.chapters (subject_id, level_id, serie_id, titre, slug, ordre)
select t.subject_id, t.level_id, t.serie_id,
       'Étude des fonctions usuelles', 'etude-fonctions-usuelles', 3
from ts2_maths t
where not exists (
  select 1 from public.chapters c
  where c.subject_id = t.subject_id
    and c.level_id   = t.level_id
    and c.serie_id   = t.serie_id
    and c.slug       = 'etude-fonctions-usuelles'
);

commit;
