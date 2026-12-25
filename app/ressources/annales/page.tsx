import Link from "next/link";
import { FilAriane } from "@/components/FilAriane";
import { createClient } from "@/lib/supabase/server";

export const instant = false;

type Annale = {
  id: string;
  titre: string;
  slug: string;
  resource_exams: {
    annee: number | null;
    serie: string | null;
    exams: { nom: string; genre: string } | null;
  }[];
  resource_chapters: {
    chapters: {
      subjects: { nom: string } | null;
      levels: { nom: string } | null;
      series: { nom: string } | null;
    } | null;
  }[];
};

export default async function PageAnnales() {
  const supabase = await createClient();

  // Seules les ressources publiées sont lisibles (règle RLS de la base).
  const { data, error } = await supabase
    .from("resources")
    .select(
      "id, titre, slug, resource_exams(annee, serie, exams(nom, genre)), resource_chapters(chapters(subjects(nom), levels(nom), series(nom)))",
    )
    .eq("genre", "annale")
    .eq("statut", "publiee");

  if (error) {
    return (
      <main className="mx-auto max-w-3xl px-5 pt-10 pb-24 sm:px-8">
        <h1 className="font-serif text-3xl font-semibold">
          Les annales sont indisponibles
        </h1>
        <p className="mt-4 text-gris">{error.message}</p>
      </main>
    );
  }

  const annales = (data ?? []) as unknown as Annale[];

  // Regroupe par examen (BAC, BFEM, concours), les plus récentes en premier.
  const parExamen = new Map<string, Annale[]>();
  for (const annale of [...annales].sort(
    (a, b) => (b.resource_exams[0]?.annee ?? 0) - (a.resource_exams[0]?.annee ?? 0),
  )) {
    const examen = annale.resource_exams[0]?.exams?.nom ?? "Autres sujets";
    parExamen.set(examen, [...(parExamen.get(examen) ?? []), annale]);
  }

  return (
    <main className="mx-auto max-w-4xl px-5 pt-6 pb-20 sm:px-8">
      <FilAriane
        etapes={[
          { texte: "Accueil", href: "/" },
          { texte: "Ressources", href: "/ressources" },
          { texte: "Annales" },
        ]}
      />

      <h1 className="mt-4 font-serif text-4xl leading-tight font-semibold tracking-tight">
        Les annales corrigées
      </h1>
      <p className="mt-4 max-w-[60ch] leading-relaxed text-encre-douce">
        Les sujets officiels du BFEM, du bac et des concours, avec un corrigé
        détaillé. Chaque annale apparaît aussi dans les chapitres qu’elle
        couvre.
      </p>

      {parExamen.size === 0 && (
        <p className="mt-12 text-gris">Aucune annale publiée pour l’instant.</p>
      )}

      {[...parExamen].map(([examen, liste]) => (
        <section key={examen} className="mt-14">
          <h2 className="border-t-2 border-violet pt-4 font-serif text-xl font-medium">
            {examen}
          </h2>
          <ul>
            {liste.map((annale) => {
              const lien = annale.resource_exams[0];
              const chapitre = annale.resource_chapters[0]?.chapters;
              const details = [
                chapitre?.subjects?.nom,
                lien?.serie ? `Séries ${lien.serie}` : chapitre?.series?.nom,
              ].filter(Boolean);

              return (
                <li key={annale.id} className="border-t border-trait">
                  <Link
                    href={`/ressources/fiche/${annale.slug}`}
                    className="flex flex-wrap items-baseline gap-x-4 gap-y-1 py-4 hover:text-violet"
                  >
                    <span className="w-16 shrink-0 text-sm text-gris">
                      {lien?.annee ?? ""}
                    </span>
                    <span className="font-serif text-lg">{annale.titre}</span>
                    {details.length > 0 && (
                      <span className="text-sm text-gris">{details.join(" · ")}</span>
                    )}
                  </Link>
                </li>
              );
            })}
          </ul>
        </section>
      ))}
    </main>
  );
}
