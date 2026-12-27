import Link from "next/link";
import { notFound } from "next/navigation";
import { FilAriane } from "@/components/FilAriane";
import { createClient } from "@/lib/supabase/server";
import { trouverExamen } from "../examens";

export const instant = false;

type Matiere = { nom: string; slug: string; ordre: number };

type Annale = {
  id: string;
  titre: string;
  slug: string;
  resource_exams: { annee: number | null; serie: string | null }[];
  resource_chapters: {
    chapters: {
      subjects: Matiere | null;
      series: { nom: string } | null;
    } | null;
  }[];
};

const SANS_MATIERE: Matiere = { nom: "Autres", slug: "autres", ordre: 999 };

export default async function PageExamen({
  params,
  searchParams,
}: {
  params: Promise<{ examen: string }>;
  searchParams: Promise<{ [cle: string]: string | string[] | undefined }>;
}) {
  const { examen: slug } = await params;
  const examen = trouverExamen(slug);
  if (!examen) notFound();

  const supabase = await createClient();

  // « !inner » ne garde que les annales liées à cet examen.
  const { data, error } = await supabase
    .from("resources")
    .select(
      "id, titre, slug, resource_exams!inner(annee, serie, exams!inner(slug)), resource_chapters(chapters(subjects(nom, slug, ordre), series(nom)))",
    )
    .eq("genre", "annale")
    .eq("statut", "publiee")
    .eq("resource_exams.exams.slug", examen.slug);

  if (error) {
    return (
      <main className="mx-auto max-w-3xl px-5 pt-10 pb-24 sm:px-8">
        <h1 className="font-serif text-3xl font-semibold">
          Ces annales sont indisponibles
        </h1>
        <p className="mt-4 text-gris">{error.message}</p>
      </main>
    );
  }

  const annales = (data ?? []) as unknown as Annale[];

  // Une épreuve porte sur une seule matière : celle de ses chapitres.
  const matiereDe = (a: Annale) => a.resource_chapters[0]?.chapters?.subjects ?? SANS_MATIERE;

  // Les matières de cet examen, dans l'ordre du référentiel, avec leurs annales.
  const parMatiere = new Map<string, { matiere: Matiere; annales: Annale[] }>();
  for (const annale of annales) {
    const matiere = matiereDe(annale);
    const groupe = parMatiere.get(matiere.slug) ?? { matiere, annales: [] };
    groupe.annales.push(annale);
    parMatiere.set(matiere.slug, groupe);
  }
  const matieres = [...parMatiere.values()].sort((a, b) => a.matiere.ordre - b.matiere.ordre);

  // La matière affichée est gardée dans l'adresse (?matiere=maths), comme
  // dans les pages des classes : on la retrouve en revenant en arrière.
  const demandee = (await searchParams).matiere;
  const active =
    matieres.find((m) => m.matiere.slug === demandee) ?? matieres[0];

  // Dans la matière, une section par année, la plus récente en premier.
  const parAnnee = new Map<number, Annale[]>();
  for (const annale of active?.annales ?? []) {
    const annee = annale.resource_exams[0]?.annee ?? 0;
    parAnnee.set(annee, [...(parAnnee.get(annee) ?? []), annale]);
  }
  const annees = [...parAnnee.keys()].sort((a, b) => b - a);

  return (
    <main className="mx-auto max-w-4xl px-5 pt-6 pb-20 sm:px-8">
      <FilAriane
        etapes={[
          { texte: "Accueil", href: "/" },
          { texte: "Ressources", href: "/ressources" },
          { texte: "Annales", href: "/ressources/annales" },
          { texte: examen.nom },
        ]}
      />

      <h1 className="mt-4 font-serif text-4xl leading-tight font-semibold tracking-tight">
        Annales {examen.duNom}
      </h1>
      <p className="mt-4 max-w-[60ch] leading-relaxed text-encre-douce">
        {examen.description}
        {examen.classe && (
          <>
            {" "}
            Pour réviser le programme chapitre par chapitre, voir les{" "}
            <Link
              href={examen.classe.href}
              className="text-vert underline decoration-trait underline-offset-4 hover:decoration-vert"
            >
              ressources de {examen.classe.nom}
            </Link>
            .
          </>
        )}
      </p>

      {matieres.length === 0 && (
        <p className="mt-12 max-w-[60ch] leading-relaxed text-gris">
          Pas encore d’annale corrigée pour cet examen. Nous les publions au
          fur et à mesure, en commençant par les sujets les plus récents.
        </p>
      )}

      {matieres.length > 1 && (
        <nav aria-label="Matières" className="mt-8">
          <ul className="flex flex-wrap gap-2">
            {matieres.map(({ matiere, annales: liste }) => {
              const choisie = matiere.slug === active?.matiere.slug;
              return (
                <li key={matiere.slug}>
                  <Link
                    href={`?matiere=${matiere.slug}`}
                    scroll={false}
                    aria-current={choisie ? "true" : undefined}
                    className={`inline-flex min-h-11 items-center gap-2 rounded border px-4 ${
                      choisie
                        ? "border-vert bg-vert text-white"
                        : "border-trait text-encre hover:border-vert hover:text-vert"
                    }`}
                  >
                    {matiere.nom}
                    <span className={`text-sm ${choisie ? "text-white" : "text-gris"}`}>
                      {liste.length}
                    </span>
                  </Link>
                </li>
              );
            })}
          </ul>
        </nav>
      )}

      {active && matieres.length === 1 && (
        <p className="mt-8 font-medium text-encre-douce">{active.matiere.nom}</p>
      )}

      {annees.map((annee) => (
        <section key={annee} className="mt-10">
          <h2 className="border-t-2 border-violet pt-4 font-serif text-xl font-medium">
            {annee || "Année non précisée"}
          </h2>
          <ul>
            {parAnnee.get(annee)!.map((annale) => {
              const lien = annale.resource_exams[0];
              const series = lien?.serie
                ? `Séries ${lien.serie}`
                : annale.resource_chapters[0]?.chapters?.series?.nom;
              return (
                <li key={annale.id} className="border-t border-trait">
                  <Link
                    href={`/ressources/fiche/${annale.slug}`}
                    className="flex flex-wrap items-baseline gap-x-4 gap-y-1 py-4 hover:text-violet"
                  >
                    <span className="font-serif text-lg">{annale.titre}</span>
                    {series && <span className="text-sm text-gris">{series}</span>}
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
