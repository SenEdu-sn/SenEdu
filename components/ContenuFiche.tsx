import ReactMarkdown from "react-markdown";
import remarkGfm from "remark-gfm";
import remarkMath from "remark-math";
import rehypeKatex from "rehype-katex";
import "katex/dist/katex.min.css";

/**
 * Affiche le contenu d'une fiche écrite en Markdown.
 * Les formules entre $...$ (dans le texte) et $$...$$ (en bloc) sont
 * rendues par KaTeX ; les tableaux Markdown sont pris en charge.
 * La mise en forme est dans app/globals.css, sous la classe .fiche.
 */
export function ContenuFiche({ markdown }: { markdown: string }) {
  return (
    <div className="fiche">
      <ReactMarkdown
        remarkPlugins={[remarkGfm, remarkMath]}
        rehypePlugins={[[rehypeKatex, { strict: false }]]}
        components={{
          // Le titre de la fiche est déjà affiché par la page.
          h1: () => null,
          // Les tableaux larges défilent horizontalement sur téléphone.
          table: ({ children }) => (
            <div className="fiche-tableau">
              <table>{children}</table>
            </div>
          ),
        }}
      >
        {markdown}
      </ReactMarkdown>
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
