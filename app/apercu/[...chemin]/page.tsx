import { readFile } from "node:fs/promises";
import path from "node:path";
import { notFound } from "next/navigation";
import { ContenuFiche, separerEnTete } from "@/components/ContenuFiche";

export const instant = false;

/**
 * Aperçu d'une fiche du dossier contenu/, avant son importation.
 * Exemple : /apercu/maths/terminale-s2/01-limites-continuite
 * Disponible seulement avec `npm run dev` : en production, la page n'existe pas.
 */
export default async function PageApercu({
  params,
}: {
  params: Promise<{ chemin: string[] }>;
}) {
  if (process.env.NODE_ENV !== "development") notFound();

  const { chemin } = await params;
  const dossier = path.join(process.cwd(), "contenu");
  const fichier = path.join(dossier, ...chemin) + ".md";

  // Refuse tout chemin qui sortirait du dossier contenu/.
  if (!fichier.startsWith(dossier + path.sep)) notFound();

  let texte: string;
  try {
    texte = await readFile(fichier, "utf8");
  } catch {
    notFound();
  }

  const { enTete, contenu } = separerEnTete(texte);

  return (
    <main className="mx-auto max-w-3xl px-5 pt-6 pb-20 sm:px-8">
      <p className="rounded bg-violet-pale px-4 py-3 text-sm text-violet-sombre">
        Aperçu local de <code>contenu/{chemin.join("/")}.md</code> · statut :{" "}
        {enTete.statut || "non précisé"}
      </p>
      <h1 className="mt-8 font-serif text-4xl leading-tight font-semibold tracking-tight">
        {enTete.titre || chemin[chemin.length - 1]}
      </h1>
      <ContenuFiche markdown={contenu} />
    </main>
  );
}
