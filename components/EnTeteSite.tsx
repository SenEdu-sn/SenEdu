import Link from "next/link";

// Barre du haut du site : le logo à gauche, le menu à droite.
// Les liens qui commencent par « /# » renvoient vers une partie
// de la page d'accueil.
const liens = [
  { href: "/ressources", texte: "Ressources" },
  { href: "/#offres", texte: "Cours particuliers" },
  { href: "/#equipe", texte: "Qui nous sommes" },
];

export function EnTeteSite() {
  return (
    <header className="relative border-b border-trait">
      {/* Lien invisible qui n'apparaît qu'au clavier (touche Tab) :
          il permet de sauter le menu et d'aller directement au contenu. */}
      <a
        href="#contenu"
        className="sr-only focus:not-sr-only focus:absolute focus:top-2 focus:left-2 focus:rounded focus:bg-vert focus:px-4 focus:py-3 focus:text-white"
      >
        Aller au contenu
      </a>

      <div className="mx-auto flex max-w-6xl flex-wrap items-center justify-between gap-x-9 px-5 sm:px-8">
        <Link
          href="/"
          className="py-5 font-serif text-2xl font-semibold tracking-tight text-vert"
        >
          SenEdu
        </Link>

        {/* Ordinateur : le menu tient sur une ligne. */}
        <nav aria-label="Menu principal" className="hidden gap-x-1 md:flex">
          {liens.map((lien) => (
            <Link
              key={lien.href}
              href={lien.href}
              className="px-3 py-5 text-encre hover:text-vert"
            >
              {lien.texte}
            </Link>
          ))}
        </nav>

        {/* Téléphone : un bouton « Menu » qui déplie les mêmes liens.
            <details> fait ça tout seul, sans JavaScript. */}
        <details className="group w-full md:hidden [&_summary::-webkit-details-marker]:hidden">
          <summary className="absolute top-3 right-3 flex min-h-11 cursor-pointer list-none items-center rounded px-4 text-encre group-open:bg-vert-pale">
            <span className="group-open:hidden">Menu</span>
            <span className="hidden group-open:inline">Fermer</span>
          </summary>
          <nav aria-label="Menu principal" className="flex flex-col pb-3">
            {liens.map((lien) => (
              <Link
                key={lien.href}
                href={lien.href}
                className="border-t border-trait py-3 text-lg text-encre"
              >
                {lien.texte}
              </Link>
            ))}
          </nav>
        </details>
      </div>
    </header>
  );
}
