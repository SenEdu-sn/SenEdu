import { FilAriane } from "@/components/FilAriane";
import { notFound } from "next/navigation";
import { createClient } from "@/lib/supabase/server";
import { ListeChapitres, type ChapitreListe } from "../../liste-chapitres";
import { LienAnnales } from "../../lien-annales";

export const instant = false;

export default async function PageSerie({
  params,
}: {
  params: Promise<{ niveau: string; serie: string }>;
}) {
  const { niveau: slugNiveau, serie: slugSerie } = await params;
  const supabase = await createClient();

  const { data: niveauData, error } = await supabase
    .from("levels")
    .select("id, nom, slug")
    .eq("slug", slugNiveau)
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

  if (!niveauData) notFound();
  const niveau = niveauData as { id: number; nom: string; slug: string };

  const { data: serieData } = await supabase
    .from("series")
    .select("id, nom, slug")
    .eq("level_id", niveau.id)
    .eq("slug", slugSerie)
    .maybeSingle();

  if (!serieData) notFound();
  const serie = serieData as { id: number; nom: string; slug: string };

  const { data: chapitresData } = await supabase
    .from("chapters")
    .select("id, titre, ordre, partie, subjects(nom, slug, ordre), notions(titre, ordre)")
    .eq("level_id", niveau.id)
    .eq("serie_id", serie.id)
    .eq("archive", false)
    .order("ordre");

  const chapitres = (chapitresData ?? []) as unknown as ChapitreListe[];

  return (
    <main className="mx-auto max-w-4xl px-5 pt-6 pb-20 sm:px-8">
      <FilAriane
        etapes={[
          { texte: "Accueil", href: "/" },
          { texte: "Ressources", href: "/ressources" },
          { texte: niveau.nom, href: `/ressources/${niveau.slug}` },
          { texte: serie.nom },
        ]}
      />

      <h1 className="mt-4 font-serif text-4xl leading-tight font-semibold tracking-tight">
        {niveau.nom} {serie.nom}
      </h1>
      <LienAnnales niveau={niveau.slug} />

      <ListeChapitres chapitres={chapitres} />
    </main>
  );
}
