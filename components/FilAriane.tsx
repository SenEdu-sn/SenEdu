import Link from "next/link";

type Etape = { texte: string; href?: string };

// Fil d'Ariane : montre où l'on se trouve et permet de remonter d'un clic.
// Exemple : Accueil › Ressources › Terminale S2 › Fonctions logarithmes
// La dernière étape est la page actuelle : elle n'est pas un lien.
export function FilAriane({ etapes }: { etapes: Etape[] }) {
  return (
    <nav aria-label="Fil d’Ariane" className="mt-4">
      <ol className="flex flex-wrap items-center gap-x-2 text-sm text-gris">
        {etapes.map((etape, i) => {
          const derniere = i === etapes.length - 1;
          return (
            // Clé par position : deux étapes peuvent porter le même texte.
            <li key={`${i}-${etape.texte}`} className="flex items-center gap-x-2">
              {etape.href && !derniere ? (
                <Link
                  href={etape.href}
                  className="inline-flex min-h-11 items-center underline decoration-trait underline-offset-4 hover:text-vert hover:decoration-vert"
                >
                  {etape.texte}
                </Link>
              ) : (
                // Sur téléphone, la page actuelle est masquée : son titre est juste en dessous.
                <span aria-current="page" className="hidden min-h-11 items-center text-encre sm:inline-flex">
                  {etape.texte}
                </span>
              )}
              {!derniere && <span aria-hidden="true">›</span>}
            </li>
          );
        })}
      </ol>
    </nav>
  );
}
