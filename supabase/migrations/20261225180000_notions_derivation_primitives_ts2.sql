-- Notions du chapitre 2 de maths en Terminale S2.
-- Rejouable : les notions déjà présentes sont ignorées.

begin;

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

commit;
