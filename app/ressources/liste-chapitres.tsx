import Link from "next/link";

export type ChapitreListe = {
  id: number;
  titre: string;
  ordre: number;
  subjects: { nom: string } | null;
};

// Affiche les chapitres d'une classe, regroupés par matière.
export function ListeChapitres({
  chapitres,
}: {
  chapitres: ChapitreListe[];
}) {
  if (chapitres.length === 0) {
    return (
      <p className="mt-12 max-w-[60ch] leading-relaxed text-gris">
        Le programme de cette classe n’est pas encore en ligne. Nous le
        publions matière par matière, en commençant par les classes d’examen.
      </p>
    );
  }

  const matieres = new Map<string, ChapitreListe[]>();
  for (const chapitre of chapitres) {
    const cle = chapitre.subjects?.nom ?? "Matière";
    matieres.set(cle, [...(matieres.get(cle) ?? []), chapitre]);
  }

  return (
    <>
      {[...matieres].map(([matiere, liste]) => (
        <section key={matiere} className="mt-14">
          <h2 className="border-t-2 border-vert pt-4 font-serif text-xl font-medium">
            {matiere}
          </h2>
          <ul>
            {liste.map((chapitre) => (
              <li key={chapitre.id} className="border-t border-trait">
                <Link
                  href={`/ressources/chapitre/${chapitre.id}`}
                  className="flex items-baseline gap-4 py-4 hover:text-vert"
                >
                  <span className="w-6 shrink-0 text-sm text-gris">
                    {chapitre.ordre}
                  </span>
                  <span className="font-serif text-lg">{chapitre.titre}</span>
                </Link>
              </li>
            ))}
          </ul>
        </section>
      ))}
    </>
  );
}
