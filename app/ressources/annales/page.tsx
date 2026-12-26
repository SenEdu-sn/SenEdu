import Link from "next/link";
import { FilAriane } from "@/components/FilAriane";
import { createClient } from "@/lib/supabase/server";
import { EXAMENS, FAMILLES } from "./examens";

export const instant = false;

type LienExamen = {
  annee: number | null;
  exams: { slug: string } | null;
};

export default async function PageAnnales() {
  const supabase = await createClient();

  // On ne lit que l'examen et l'année de chaque annale publiée, pour
  // compter les annales de chaque examen. Seules les ressources publiées
  // sont lisibles (règle RLS de la base).
  const { data, error } = await supabase
    .from("resources")
    .select("resource_exams(annee, exams(slug))")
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

  // Nombre d'annales et année la plus récente, par examen.
  const bilan = new Map<string, { nombre: number; derniere: number | null }>();
  for (const annale of (data ?? []) as unknown as { resource_exams: LienExamen[] }[]) {
    const lien = annale.resource_exams[0];
    const slug = lien?.exams?.slug;
    if (!slug) continue;
    const actuel = bilan.get(slug) ?? { nombre: 0, derniere: null };
    bilan.set(slug, {
      nombre: actuel.nombre + 1,
      derniere: Math.max(actuel.derniere ?? 0, lien.annee ?? 0) || null,
    });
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
        Les sujets officiels des examens et des concours, avec un corrigé
        détaillé. Chaque annale apparaît aussi dans les chapitres qu’elle
        couvre.
      </p>

      {FAMILLES.map(({ famille, titre }) => (
        <section key={famille} className="mt-14">
          <h2 className="border-t-2 border-violet pt-4 font-serif text-xl font-medium">
            {titre}
          </h2>
          <ul>
            {EXAMENS.filter((e) => e.famille === famille).map((examen) => {
              const chiffres = bilan.get(examen.slug);
              return (
                <li key={examen.slug} className="border-t border-trait">
                  <Link
                    href={`/ressources/annales/${examen.slug}`}
                    className="flex flex-wrap items-baseline justify-between gap-x-6 gap-y-1 py-4 hover:text-violet"
                  >
                    <span>
                      <span className="block font-serif text-lg">{examen.nom}</span>
                      <span className="block text-sm text-gris">{examen.description}</span>
                    </span>
                    <span className="text-sm text-gris">
                      {chiffres
                        ? `${chiffres.nombre} ${chiffres.nombre > 1 ? "annales" : "annale"}${
                            chiffres.derniere ? ` · jusqu’à ${chiffres.derniere}` : ""
                          }`
                        : "Bientôt"}
                    </span>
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
