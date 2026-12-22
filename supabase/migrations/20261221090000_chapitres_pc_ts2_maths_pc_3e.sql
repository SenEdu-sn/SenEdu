-- =====================================================================
-- Chapitres de physique-chimie en Terminale S2, et de maths et
-- physique-chimie en 3e, d'après les programmes officiels sénégalais.
-- Chaque insertion ignore les chapitres déjà présents : la migration
-- peut être rejouée sans créer de doublons.
-- =====================================================================

begin;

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

commit;
