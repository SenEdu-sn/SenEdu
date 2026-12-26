// Découpe le contenu d'une fiche pour cacher les corrections.
//
// Dans un cours, les énoncés sont sous « ## Exercices d'application » et les
// réponses sous « ### Corrigés ». On rapproche chaque énoncé de sa réponse.
// Dans une annale, chaque question d'une partie « ## Corrigé… » est un bloc.
//
// Les indices sont écrits après « **Indices.** », un par ligne :
//
//   **Exercice 1.** Résoudre $\ln x = 2$.
//
//   **Indices.**
//
//   - Pense à la fonction réciproque de $\ln$.
//   - Applique $\exp$ aux deux membres.
//
// Si un contenu ne suit pas ce format, il est affiché tel quel.

export type Bloc =
  | { type: "texte"; markdown: string }
  | {
      type: "exercice";
      // Sert à nommer les boutons pour les lecteurs d'écran.
      nom: string;
      enonce: string;
      indices: string[];
      correction: string;
    };

const TITRE_EXERCICES = /^## Exercices d'application[ \t]*$/m;
const TITRE_CORRIGES = /^### Corrigés?[ \t]*$/m;
const DEBUT_EXERCICE = /^\*\*(Exercice(?: \d+)?)\.\*\*/gm;
const TITRE_CORRIGE_ANNALE = /^## Corrigé/;
const DEBUT_QUESTION = /^### (Question \d+)[ \t]*$/gm;

export function decouperFiche(markdown: string): Bloc[] {
  const texte = markdown.replace(/\r\n/g, "\n");
  return TITRE_EXERCICES.test(texte)
    ? decouperCours(texte)
    : decouperAnnale(texte);
}

function decouperCours(texte: string): Bloc[] {
  const debut = texte.search(TITRE_EXERCICES);
  const partie = texte.slice(debut);
  const position = partie.search(TITRE_CORRIGES);
  if (position === -1) return [{ type: "texte", markdown: texte }];

  const enonces = couper(partie.slice(0, position), DEBUT_EXERCICE);
  const reponses = couper(
    partie.slice(position).replace(TITRE_CORRIGES, ""),
    DEBUT_EXERCICE,
  );
  if (enonces.blocs.length === 0) return [{ type: "texte", markdown: texte }];

  // Un exercice unique peut avoir une réponse sans titre.
  const seul = enonces.blocs.length === 1 && reponses.blocs.length === 0;

  return [
    { type: "texte", markdown: texte.slice(0, debut) + enonces.avant },
    ...enonces.blocs.map(({ nom, contenu }): Bloc => {
      const { reste, indices } = extraireIndices(contenu);
      const reponse = reponses.blocs.find((r) => r.nom === nom)?.contenu ?? "";
      return {
        type: "exercice",
        nom: `l'${nom.toLowerCase()}`,
        enonce: reste,
        indices,
        correction: seul
          ? reponses.avant
          : reponse.replace(/^\*\*Exercice \d+\.\*\*\s*/, ""),
      };
    }),
  ];
}

function decouperAnnale(texte: string): Bloc[] {
  const blocs: Bloc[] = [];

  for (const section of texte.split(/^(?=## )/m)) {
    if (!TITRE_CORRIGE_ANNALE.test(section)) {
      blocs.push({ type: "texte", markdown: section });
      continue;
    }

    const fin = section.indexOf("\n");
    const titre = fin === -1 ? section : section.slice(0, fin);
    const questions = couper(section.slice(titre.length), DEBUT_QUESTION);
    // « de l'exercice 1 » ou « du problème, partie A ».
    const suite = titre.replace("## Corrigé", "").trim();
    blocs.push({ type: "texte", markdown: titre });

    if (questions.avant.trim()) {
      const { reste, indices } = extraireIndices(questions.avant);
      blocs.push({
        type: "exercice",
        nom: `la réponse ${suite}`,
        enonce: "",
        indices,
        correction: reste,
      });
    }
    for (const { nom, contenu } of questions.blocs) {
      const { reste, indices } = extraireIndices(contenu);
      blocs.push({
        type: "exercice",
        nom: `la ${nom.toLowerCase()} ${suite}`,
        enonce: `### ${nom}`,
        indices,
        correction: reste.replace(/^### .*\n/, ""),
      });
    }
  }

  return blocs;
}

// Coupe un texte à chaque ligne qui correspond au repère.
function couper(texte: string, repere: RegExp) {
  const debuts = [...texte.matchAll(repere)];
  return {
    avant: debuts.length > 0 ? texte.slice(0, debuts[0].index) : texte,
    blocs: debuts.map((d, i) => ({
      nom: d[1],
      contenu: texte.slice(d.index, debuts[i + 1]?.index).trim(),
    })),
  };
}

function extraireIndices(contenu: string) {
  const trouve = contenu.match(/^\*\*Indices?\.\*\*\n+((?:- .*(?:\n|$))+)/m);
  if (!trouve) return { reste: contenu, indices: [] };
  return {
    reste: contenu.replace(trouve[0], "").trim(),
    indices: trouve[1]
      .trim()
      .split("\n")
      .map((ligne) => separerQuestions(ligne.slice(2))),
  };
}

// Dans un indice, « 1) … 2) … » ou « a) … b) … » désigne les questions de
// l'exercice : chacune passe à la ligne. La barre oblique évite que Markdown
// ne transforme « 1) » en liste numérotée. On ne touche pas aux formules.
function separerQuestions(indice: string) {
  return indice
    .split(/(\$[^$]+\$)/)
    .map((morceau) =>
      morceau.startsWith("$")
        ? morceau
        : morceau.replace(/(^| )(\d|[a-d])\) (?=\S|$)/g, "\n\n$2\\) "),
    )
    .join("")
    .trim();
}
