import Link from "next/link";
import { notFound } from "next/navigation";
import { createClient } from "@/lib/supabase/server";
import { ListeChapitres, type ChapitreListe } from "../../liste-chapitres";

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
      <main className="mx-auto max-w-3xl px-8 py-24">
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
    .select("id, titre, ordre, subjects(nom)")
    .eq("level_id", niveau.id)
    .eq("serie_id", serie.id)
    .eq("archive", false)
    .order("ordre");

  const chapitres = (chapitresData ?? []) as unknown as ChapitreListe[];

  return (
    <main className="mx-auto max-w-4xl px-8 py-20">
      <Link href="/" className="font-serif text-xl font-semibold text-vert">
        SenEdu
      </Link>

      <p className="mt-10 flex flex-wrap gap-x-4 text-sm text-gris">
        <Link href="/ressources" className="hover:text-vert">
          Toutes les classes
        </Link>
        <Link href={`/ressources/${niveau.slug}`} className="hover:text-vert">
          {niveau.nom}
        </Link>
      </p>

      <h1 className="mt-4 font-serif text-4xl leading-tight font-semibold tracking-tight">
        {niveau.nom} {serie.nom}
      </h1>

      <ListeChapitres chapitres={chapitres} />
    </main>
  );
}
