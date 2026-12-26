import ReactMarkdown from "react-markdown";
import remarkGfm from "remark-gfm";
import remarkMath from "remark-math";
import rehypeKatex from "rehype-katex";

/**
 * Transforme du Markdown en page web. Les formules entre $...$ (dans le
 * texte) et $$...$$ (en bloc) sont rendues par KaTeX.
 */
export function TexteFiche({ markdown }: { markdown: string }) {
  return (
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
  );
}
