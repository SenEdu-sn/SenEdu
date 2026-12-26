-- =====================================================================
-- Sépare la physique et la chimie dans les listes de chapitres.
--
-- « Physique-chimie » reste une seule matière, comme au programme et à
-- l'examen. La colonne « partie » dit de quel côté se range un chapitre.
-- Elle reste vide pour les matières qui n'ont qu'une partie.
-- La migration peut être rejouée sans risque.
-- =====================================================================

begin;

alter table public.chapters add column if not exists partie text;

comment on column public.chapters.partie is
  'Partie de la matière (Physique ou Chimie). Vide si la matière n''est pas découpée.';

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

commit;
