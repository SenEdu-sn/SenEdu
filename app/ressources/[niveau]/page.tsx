import Link from "next/link";
import { FilAriane } from "@/components/FilAriane";
import { notFound } from "next/navigation";
import { createClient } from "@/lib/supabase/server";
import { ListeChapitres, type ChapitreListe } from "../liste-chapitres";
import { LienAnnales } from "../lien-annales";

export const instant = false;

type Serie = { id: number; nom: string; slug: string; ordre: number };

type Niveau = {
  id: number;
  nom: string;
  slug: string;
  cycles: { nom: string } | null;
  series: Serie[];
};

export default async function PageNiveau({
  params,
}: {
  params: Promise<{ niveau: string }>;
}) {
  const { niveau: slug } = await params;
  const supabase = await createClient();

  const { data, error } = await supabase
    .from("levels")
    .select("id, nom, slug, cycles(nom), series(id, nom, slug, ordre)")
    .eq("slug", slug)
    .maybeSingle();

  if (error) {
    return (
      <main className="mx-auto max-w-3xl px-5 pt-10 pb-24 sm:px-8">
        <h1 className="font-serif text-3xl font-semibold">
          Cette classe est indisponible
        </h1>
        <p className="mt-4 text-gris">{error.message}</p>
      </main>
    );
  }

  if (!data) notFound();

  const niveau = data as unknown as Niveau;
  const series = [...niveau.series].sort((a, b) => a.ordre - b.ordre);

  // Au lycée, le niveau seul ne suffit pas : on fait choisir la série.
  if (series.length > 0) {
    return (
      <main className="mx-auto max-w-4xl px-5 pt-6 pb-20 sm:px-8">
        <EnTete niveau={niveau.nom} cycle={niveau.cycles?.nom} />

        <h1 className="mt-4 font-serif text-4xl leading-tight font-semibold tracking-tight">
          {niveau.nom}
        </h1>
        <LienAnnales niveau={niveau.slug} />
        <p className="mt-4 text-encre-douce">
          Choisissez votre série pour voir le programme correspondant.
        </p>

        <section className="mt-14">
          <ul>
            {series.map((serie) => (
              <li key={serie.id} className="border-t border-trait">
                <Link
                  href={`/ressources/${niveau.slug}/${serie.slug}`}
                  className="block py-4 font-serif text-lg hover:text-vert"
                >
                  {serie.nom}
                </Link>
              </li>
            ))}
          </ul>
        </section>
      </main>
    );
  }

  // Au collège, pas de série : on affiche directement les chapitres.
  const { data: chapitresData } = await supabase
    .from("chapters")
    .select("id, titre, ordre, partie, subjects(nom, slug, ordre), notions(titre, ordre)")
    .eq("level_id", niveau.id)
    .is("serie_id", null)
    .eq("archive", false)
    .order("ordre");

  const chapitres = (chapitresData ?? []) as unknown as ChapitreListe[];

  return (
    <main className="mx-auto max-w-4xl px-5 pt-6 pb-20 sm:px-8">
      <EnTete niveau={niveau.nom} cycle={niveau.cycles?.nom} />

      <h1 className="mt-4 font-serif text-4xl leading-tight font-semibold tracking-tight">
        {niveau.nom}
      </h1>
      <LienAnnales niveau={niveau.slug} />

      <ListeChapitres chapitres={chapitres} />
    </main>
  );
}

function EnTete({ niveau }: { niveau: string; cycle?: string }) {
  return (
    <FilAriane
      etapes={[
        { texte: "Accueil", href: "/" },
        { texte: "Ressources", href: "/ressources" },
        { texte: niveau },
      ]}
    />
  );
}
