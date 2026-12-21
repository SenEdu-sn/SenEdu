# Contenus SenEdu

Chaque fiche est un fichier Markdown rangé par matière puis par classe :
`contenu/<matière>/<classe>/<numéro>-<chapitre>.md`.

## L'en-tête

Le fichier commence par un en-tête entre deux lignes `---` :

```
---
titre: Limites et continuité
slug: ts2-maths-limites-continuite-cours
genre: fiche_cours
acces: gratuit
statut: brouillon
mode: generee_ia_relue
niveau: terminale
serie: s2
matiere: maths
chapitre: limites-continuite
duree_minutes: 25
validateur:
valide_le:
sources: Programme officiel de mathématiques, Terminales S2 et S4 (2006)
---
```

- `slug` : identifiant unique de la fiche, en minuscules avec des tirets. Ne plus le changer une fois la fiche publiée (c'est l'adresse de la page).
- `genre` : `fiche_cours`, `fiche_methode`, `exercices`, `annale`, `quiz` ou `article`.
- `acces` : `gratuit`, `inscrit` ou `premium`.
- `statut` : `brouillon` (invisible sur le site), `publiee` ou `archivee`.
- `mode` : `redigee` (écrite par nous) ou `generee_ia_relue` (rédigée avec l'IA puis relue).
- `niveau`, `serie`, `matiere`, `chapitre` : les slugs du référentiel (`serie` vide au collège).
- `validateur` et `valide_le` (AAAA-MM-JJ) : obligatoires pour publier.

## Le contenu

Markdown classique. Les formules s'écrivent en LaTeX : `$...$` dans le texte,
`$$...$$` pour une formule centrée. Les lignes qui commencent par `>`
s'affichent dans un encadré (on s'en sert pour les exemples).

## Voir une fiche avant de la publier

```
npm run dev
```

puis ouvrir `http://localhost:3000/apercu/<chemin sans .md>`, par exemple
`http://localhost:3000/apercu/maths/terminale-s2/01-limites-continuite`.

## Importer dans la base

```
npm run importer -- --essai   # vérifie tout sans rien écrire
npm run importer              # importe ou met à jour toutes les fiches
```

Il faut `SUPABASE_SERVICE_ROLE_KEY` dans `.env.local`. Une fiche en
`brouillon` est importée mais n'apparaît sur le site qu'une fois en `publiee`.
