import { ExerciceFiche } from "@/components/ExerciceFiche";
import { TexteFiche } from "@/components/TexteFiche";
import { decouperFiche } from "@/lib/decouper-fiche";
import "katex/dist/katex.min.css";

/**
 * Affiche le contenu d'une fiche écrite en Markdown.
 * Dans les exercices, les indices et la correction sont repliés : l'élève
 * cherche d'abord, puis ouvre ce dont il a besoin.
 * La mise en forme est dans app/globals.css, sous la classe .fiche.
 */
export function ContenuFiche({ markdown }: { markdown: string }) {
  return (
    <div className="fiche">
      {decouperFiche(markdown).map((bloc, i) =>
        bloc.type === "texte" ? (
          <TexteFiche key={i} markdown={bloc.markdown} />
        ) : (
          <ExerciceFiche key={i} exercice={bloc} />
        ),
      )}
    </div>
  );
}

/**
 * Sépare l'en-tête (entre les deux lignes ---) du contenu d'un fichier
 * de fiche. L'en-tête ne contient que des lignes « clé: valeur ».
 */
export function separerEnTete(texte: string): {
  enTete: Record<string, string>;
  contenu: string;
} {
  const resultat = texte.match(/^---\r?\n([\s\S]*?)\r?\n---\r?\n?/);
  if (!resultat) return { enTete: {}, contenu: texte };

  const enTete: Record<string, string> = {};
  for (const ligne of resultat[1].split(/\r?\n/)) {
    const position = ligne.indexOf(":");
    if (position === -1) continue;
    enTete[ligne.slice(0, position).trim()] = ligne.slice(position + 1).trim();
  }
  return { enTete, contenu: texte.slice(resultat[0].length) };
}
