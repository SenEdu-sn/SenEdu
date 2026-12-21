-- Notions du chapitre 1 de maths en Terminale S2.
-- Rejouable : les notions déjà présentes sont ignorées.

begin;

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

commit;
