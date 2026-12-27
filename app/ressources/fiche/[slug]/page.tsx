import Link from "next/link";
import { notFound } from "next/navigation";
import { ContenuFiche } from "@/components/ContenuFiche";
import { FilAriane } from "@/components/FilAriane";
import { createClient } from "@/lib/supabase/server";
import { rubrique } from "../../rubrique";
import { trouverExamen } from "../../annales/examens";

export const instant = false;

type ChapitreLie = {
  id: number;
  titre: string;
  ordre: number;
  partie: string | null;
  subjects: { nom: string; slug: string } | null;
  levels: { nom: string; slug: string } | null;
  series: { nom: string; slug: string } | null;
};

type Fiche = {
  id: string;
  titre: string;
  genre: string;
  acces: "gratuit" | "inscrit" | "premium";
  contenu_md: string | null;
  duree_minutes: number | null;
  validateur: string | null;
  maj_le: string;
  resource_chapters: { chapters: ChapitreLie | null }[];
  resource_exams: { exams: { slug: string } | null }[];
};

const NOMS_GENRES: Record<string, string> = {
  fiche_cours: "Fiche de cours",
  fiche_methode: "Fiche méthode",
  exercices: "Exercices corrigés",
  annale: "Annale corrigée",
  quiz: "Quiz",
  article: "Article",
};

export default async function PageFiche({
  params,
  searchParams,
}: {
  params: Promise<{ slug: string }>;
  searchParams: Promise<{ chapitre?: string }>;
}) {
  const { slug } = await params;
  const { chapitre: idChapitre } = await searchParams;
  const supabase = await createClient();

  // Seules les ressources publiées sont lisibles (règle RLS de la base).
  const { data, error } = await supabase
    .from("resources")
    .select(
      "id, titre, genre, acces, contenu_md, duree_minutes, validateur, maj_le, resource_chapters(chapters(id, titre, ordre, partie, subjects(nom, slug), levels(nom, slug), series(nom, slug))), resource_exams(exams(slug))",
    )
    .eq("slug", slug)
    .eq("statut", "publiee")
    .maybeSingle();

  if (error) {
    return (
      <main className="mx-auto max-w-3xl px-5 pt-10 pb-24 sm:px-8">
        <h1 className="font-serif text-3xl font-semibold">
          Cette fiche est indisponible
        </h1>
        <p className="mt-4 text-gris">{error.message}</p>
      </main>
    );
  }

  if (!data) notFound();

  const fiche = data as unknown as Fiche;
  // Une fiche de cours a un chapitre par série (un cours peut être commun à
  // la S1 et à la S2) ; une annale en couvre plusieurs.
  const chapitres = fiche.resource_chapters
    .map((lien) => lien.chapters)
    .filter((c): c is ChapitreLie => c !== null)
    .sort((a, b) => a.ordre - b.ordre);
  // On reprend le chapitre d'où vient l'élève, sinon le premier.
  const chapitre =
    chapitres.find((c) => String(c.id) === idChapitre) ?? chapitres[0] ?? null;
  const estAnnale = fiche.genre === "annale";
  const examen = trouverExamen(fiche.resource_exams[0]?.exams?.slug ?? "");

  const nomClasse = [chapitre?.levels?.nom, chapitre?.series?.nom]
    .filter(Boolean)
    .join(" ");
  // « ?matiere= » rouvre la liste sur la bonne matière.
  const matiere = chapitre ? rubrique(chapitre) : null;
  const choixMatiere = matiere ? `?matiere=${matiere.slug}` : "";
  const lienClasse = chapitre?.levels
    ? chapitre.series
      ? `/ressources/${chapitre.levels.slug}/${chapitre.series.slug}${choixMatiere}`
      : `/ressources/${chapitre.levels.slug}${choixMatiere}`
    : "/ressources";

  return (
    <main className="mx-auto max-w-3xl px-5 pt-6 pb-20 sm:px-8">
      <FilAriane
        etapes={[
          { texte: "Accueil", href: "/" },
          { texte: "Ressources", href: "/ressources" },
          ...(estAnnale
            ? [
                { texte: "Annales", href: "/ressources/annales" },
                ...(examen
                  ? [
                      {
                        texte: examen.nom,
                        // La page de l'examen se rouvre sur la matière de l'épreuve.
                        href: `/ressources/annales/${examen.slug}${
                          chapitre?.subjects ? `?matiere=${chapitre.subjects.slug}` : ""
                        }`,
                      },
                    ]
                  : []),
              ]
            : [
                ...(nomClasse ? [{ texte: nomClasse, href: lienClasse }] : []),
                ...(chapitre
                  ? [
                      {
                        texte: chapitre.titre,
                        href: `/ressources/chapitre/${chapitre.id}`,
                      },
                    ]
                  : []),
              ]),
          // Un cours porte souvent le titre de son chapitre : on affiche
          // alors son type (« Fiche de cours ») pour ne pas répéter le titre.
          {
            texte:
              !estAnnale && chapitre && chapitre.titre === fiche.titre
                ? (NOMS_GENRES[fiche.genre] ?? fiche.genre)
                : fiche.titre,
          },
        ]}
      />

      <p className="mt-6 text-sm font-medium tracking-wide text-violet uppercase">
        {NOMS_GENRES[fiche.genre] ?? fiche.genre}
        {matiere ? ` · ${matiere.nom}` : ""}
        {nomClasse ? ` · ${nomClasse}` : ""}
      </p>
      <h1 className="mt-2 font-serif text-4xl leading-tight font-semibold tracking-tight">
        {fiche.titre}
      </h1>
      {(fiche.duree_minutes || fiche.validateur) && (
        <p className="mt-3 text-gris">
          {fiche.duree_minutes ? `${fiche.duree_minutes} min de lecture` : ""}
          {fiche.duree_minutes && fiche.validateur ? " · " : ""}
          {fiche.validateur ? `Relue par ${fiche.validateur}` : ""}
        </p>
      )}

      {estAnnale && chapitres.length > 0 && (
        <nav aria-label="Chapitres couverts" className="mt-6">
          <p className="text-sm text-gris">Chapitres couverts</p>
          <ul className="mt-2 flex flex-wrap gap-2">
            {chapitres.map((c) => (
              <li key={c.id}>
                <Link
                  href={`/ressources/chapitre/${c.id}`}
                  className="inline-flex min-h-11 items-center rounded border border-trait px-3 text-sm text-encre-douce hover:border-vert hover:text-vert"
                >
                  {c.titre}
                </Link>
              </li>
            ))}
          </ul>
        </nav>
      )}

      {fiche.acces === "gratuit" ? (
        fiche.contenu_md ? (
          <ContenuFiche markdown={fiche.contenu_md} />
        ) : (
          <p className="mt-10 text-gris">Le contenu de cette fiche arrive bientôt.</p>
        )
      ) : (
        // Les comptes élèves ne sont pas encore en place : on annonce le
        // contenu sans l'afficher.
        <p className="mt-10 max-w-[60ch] border-t border-trait pt-6 leading-relaxed text-gris">
          Cette fiche sera réservée aux élèves inscrits
          {fiche.acces === "premium" ? " à l’offre Premium" : ""}. Les comptes
          élèves ouvrent bientôt.
        </p>
      )}
    </main>
  );
}
