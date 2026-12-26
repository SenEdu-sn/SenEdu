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
- `serie: s1, s2` : le cours est commun aux deux séries. On ne l'écrit qu'une fois (dans le dossier de la S2) et il apparaît dans les deux classes. Le slug du chapitre doit être le même dans les deux séries.
- `validateur` : obligatoire pour publier. `valide_le` (AAAA-MM-JJ) est facultatif.

## Les annales

Une annale se range dans `contenu/<matière>/<classe>/annales/` et couvre
souvent plusieurs chapitres. Son en-tête remplace `chapitre` par
`chapitres` (slugs séparés par des virgules) et ajoute l'examen :

```
genre: annale
chapitres: nombres-complexes, limites-continuite, fonction-logarithme
examen: bac
annee: 2026
series_examen: S2-S2A-S4-S5
```

`examen` est le slug de la table `exams`. La section Annales du site
présente `bfem`, `bac`, `ept`, `esp`, `ipsl`, `ensae`, `insa` et `ems`, dans cet ordre
(liste dans `app/ressources/annales/examens.ts`). L'annale apparaît sur
la page de son examen (`/ressources/annales/bac`) et sur la page de chacun
de ses chapitres. Ses figures vont dans `public/images/annales/` et se citent
avec un chemin qui commence par `/images/annales/`.

## Le contenu

Markdown classique. Les formules s'écrivent en LaTeX : `$...$` dans le texte,
`$$...$$` pour une formule centrée. Les lignes qui commencent par `>`
s'affichent dans un encadré (on s'en sert pour les exemples).

## Les exercices, les indices et les corrections

Sur le site, les indices et la correction de chaque exercice sont repliés :
l'élève cherche d'abord, puis ouvre ce dont il a besoin. Pour cela, un cours
se termine toujours de la même façon :

```
## Exercices d'application

**Exercice 1.** L'énoncé.

**Indices.**

- Le premier indice rappelle la méthode.
- Le deuxième aide à démarrer, sans donner le résultat.

### Corrigés

**Exercice 1.** La correction.
```

Un indice tient sur une seule ligne, qui commence par `- `. Le numéro de
l'exercice doit être le même dans l'énoncé et dans le corrigé.

Dans une annale, on écrit les corrigés sous des titres `## Corrigé de…`, avec
un titre `### Question 1` par question. Les indices se placent juste sous le
titre de la question.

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
