import Link from "next/link";
import { FilAriane } from "@/components/FilAriane";
import { notFound } from "next/navigation";
import { createClient } from "@/lib/supabase/server";

export const instant = false;

type Chapitre = {
  id: number;
  titre: string;
  ordre: number;
  subjects: { nom: string } | null;
  levels: { nom: string; slug: string } | null;
  series: { nom: string; slug: string } | null;
};

type Notion = { id: number; titre: string; ordre: number };

type Ressource = {
  id: string;
  titre: string;
  slug: string;
  genre: string;
  acces: string;
  duree_minutes: number | null;
};

const NOMS_GENRES: Record<string, string> = {
  fiche_cours: "Fiche de cours",
  fiche_methode: "Fiche méthode",
  exercices: "Exercices",
  annale: "Annale",
  quiz: "Quiz",
  article: "Article",
};

export default async function PageChapitre({
  params,
}: {
  params: Promise<{ id: string }>;
}) {
  const { id } = await params;
  const supabase = await createClient();

  // Trois requêtes en parallèle : le chapitre, ses notions, ses ressources.
  const [chapitreRes, notionsRes, ressourcesRes] = await Promise.all([
    supabase
      .from("chapters")
      .select(
        "id, titre, ordre, subjects(nom), levels(nom, slug), series(nom, slug)",
      )
      .eq("id", id)
      .eq("archive", false)
      .maybeSingle(),
    supabase
      .from("notions")
      .select("id, titre, ordre")
      .eq("chapter_id", id)
      .order("ordre"),
    supabase
      .from("resources")
      .select(
        "id, titre, slug, genre, acces, duree_minutes, resource_chapters!inner(chapter_id)",
      )
      .eq("resource_chapters.chapter_id", id)
      .eq("statut", "publiee")
      .order("titre"),
  ]);

  if (chapitreRes.error) {
    return (
      <main className="mx-auto max-w-3xl px-5 pt-10 pb-24 sm:px-8">
        <h1 className="font-serif text-3xl font-semibold">
          Ce chapitre est indisponible
        </h1>
        <p className="mt-4 text-gris">{chapitreRes.error.message}</p>
      </main>
    );
  }

  if (!chapitreRes.data) notFound();

  const chapitre = chapitreRes.data as unknown as Chapitre;
  const notions = (notionsRes.data ?? []) as unknown as Notion[];
  const ressources = (ressourcesRes.data ?? []) as unknown as Ressource[];

  // Remonte vers la classe du chapitre : avec série au lycée, sans au collège.
  const lienClasse = chapitre.levels
    ? chapitre.series
      ? `/ressources/${chapitre.levels.slug}/${chapitre.series.slug}`
      : `/ressources/${chapitre.levels.slug}`
    : "/ressources";

  const nomClasse = [chapitre.levels?.nom, chapitre.series?.nom]
    .filter(Boolean)
    .join(" ");

  return (
    <main className="mx-auto max-w-4xl px-5 pt-6 pb-20 sm:px-8">
      <FilAriane
        etapes={[
          { texte: "Accueil", href: "/" },
          { texte: "Ressources", href: "/ressources" },
          ...(nomClasse ? [{ texte: nomClasse, href: lienClasse }] : []),
          { texte: chapitre.titre },
        ]}
      />

      <h1 className="mt-4 font-serif text-4xl leading-tight font-semibold tracking-tight">
        {chapitre.titre}
      </h1>
      <p className="mt-3 text-encre-douce">
        {chapitre.subjects?.nom ?? "Matière"}
      </p>

      <section className="mt-14">
        <h2 className="border-t-2 border-vert pt-4 font-serif text-xl font-medium">
          Ce que couvre le chapitre
        </h2>

        {notions.length === 0 ? (
          <p className="border-t border-trait py-6 text-gris">
            Les notions de ce chapitre ne sont pas encore découpées dans le
            référentiel.
          </p>
        ) : (
          <ul>
            {notions.map((notion) => (
              <li
                key={notion.id}
                className="flex items-baseline gap-4 border-t border-trait py-4"
              >
                <span className="w-6 shrink-0 text-sm text-gris">
                  {notion.ordre}
                </span>
                <span className="font-serif text-lg">{notion.titre}</span>
              </li>
            ))}
          </ul>
        )}
      </section>

      <section className="mt-14">
        <h2 className="border-t-2 border-violet pt-4 font-serif text-xl font-medium">
          Les ressources
        </h2>

        {ressources.length === 0 ? (
          <p className="border-t border-trait py-6 text-gris">
            Aucune ressource publiée pour ce chapitre. Les fiches, exercices
            corrigés et annales arrivent au fur et à mesure.
          </p>
        ) : (
          <ul>
            {ressources.map((ressource) => (
              <li key={ressource.id} className="border-t border-trait">
                <Link
                  href={`/ressources/fiche/${ressource.slug}`}
                  className="flex flex-wrap items-baseline gap-x-4 gap-y-1 py-4 hover:text-violet"
                >
                  <span className="w-32 shrink-0 text-sm text-gris">
                    {NOMS_GENRES[ressource.genre] ?? ressource.genre}
                  </span>
                  <span className="font-serif text-lg">{ressource.titre}</span>
                  {ressource.duree_minutes && (
                    <span className="text-sm text-gris">
                      {ressource.duree_minutes} min
                    </span>
                  )}
                  {ressource.acces === "premium" && (
                    <span className="text-sm text-violet">Premium</span>
                  )}
                </Link>
              </li>
            ))}
          </ul>
        )}
      </section>
    </main>
  );
}
