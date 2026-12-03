import Link from "next/link";
import { FilAriane } from "@/components/FilAriane";
import { createClient } from "@/lib/supabase/server";

export const instant = false;

type Serie = { id: number; nom: string; slug: string; ordre: number };

type Niveau = {
  id: number;
  nom: string;
  slug: string;
  ordre: number;
  cycles: { nom: string; ordre: number } | null;
  series: Serie[];
};

export default async function ChoixDeClasse() {
  const supabase = await createClient();

  const { data, error } = await supabase
    .from("levels")
    .select("id, nom, slug, ordre, cycles(nom, ordre), series(id, nom, slug, ordre)")
    .order("ordre");

  if (error) {
    return (
      <main className="mx-auto max-w-3xl px-5 pt-10 pb-24 sm:px-8">
        <h1 className="font-serif text-3xl font-semibold">
          Les ressources sont indisponibles
        </h1>
        <p className="mt-4 text-gris">{error.message}</p>
      </main>
    );
  }

  const niveaux = (data ?? []) as unknown as Niveau[];

  // Regroupe les niveaux par cycle, en gardant l'ordre du référentiel.
  const cycles = new Map<string, Niveau[]>();
  for (const niveau of niveaux) {
    const cle = niveau.cycles?.nom ?? "Autres";
    cycles.set(cle, [...(cycles.get(cle) ?? []), niveau]);
  }

  return (
    <main className="mx-auto max-w-4xl px-5 pt-6 pb-20 sm:px-8">
      <FilAriane etapes={[{ texte: "Accueil", href: "/" }, { texte: "Ressources" }]} />

      <h1 className="mt-4 font-serif text-4xl leading-tight font-semibold tracking-tight">
        Choisissez votre classe
      </h1>
      <p className="mt-4 max-w-[60ch] leading-relaxed text-encre-douce">
        Le programme sénégalais, rangé comme dans vos cours. Chaque chapitre
        réunira ses fiches, ses exercices corrigés, son quiz et ses annales.
      </p>

      {cycles.size === 0 && (
        <p className="mt-12 text-gris">
          Aucun niveau pour l’instant. Chargez le référentiel dans Supabase.
        </p>
      )}

      {[...cycles].map(([cycle, liste]) => (
        <section key={cycle} className="mt-14">
          <h2 className="border-t-2 border-vert pt-4 font-serif text-xl font-medium">
            {cycle}
          </h2>

          {liste.map((niveau) => {
            const series = [...niveau.series].sort((a, b) => a.ordre - b.ordre);

            return (
              <div
                key={niveau.id}
                className="flex flex-wrap items-baseline gap-x-6 gap-y-2 border-t border-trait py-4"
              >
                {series.length === 0 ? (
                  <Link
                    href={`/ressources/${niveau.slug}`}
                    className="inline-flex min-h-11 items-center font-serif text-lg hover:text-vert"
                  >
                    {niveau.nom}
                  </Link>
                ) : (
                  <>
                    <span className="font-serif text-lg">{niveau.nom}</span>
                    <span className="flex flex-wrap gap-x-4 gap-y-2">
                      {series.map((serie) => (
                        <Link
                          key={serie.id}
                          href={`/ressources/${niveau.slug}/${serie.slug}`}
                          className="inline-flex min-h-11 min-w-11 items-center justify-center rounded border border-trait px-3 text-sm text-encre-douce hover:border-vert hover:text-vert"
                        >
                          {serie.nom}
                        </Link>
                      ))}
                    </span>
                  </>
                )}
              </div>
            );
          })}
        </section>
      ))}
    </main>
  );
}
