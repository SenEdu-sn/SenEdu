import Link from "next/link";
import { MenuMobile } from "./MenuMobile";

// Barre du haut du site : le logo à gauche, le menu à droite.
// Les liens qui commencent par « /# » renvoient vers une partie
// de la page d'accueil.
const liens = [
  { href: "/ressources", texte: "Ressources" },
  { href: "/ressources/annales", texte: "Annales" },
  { href: "/#offres", texte: "Cours particuliers" },
  { href: "/#equipe", texte: "Qui nous sommes" },
];

export function EnTeteSite() {
  // « sticky top-0 » : l'en-tête reste collé en haut quand on fait défiler la page.
  return (
    <header className="sticky top-0 z-20 border-b border-trait bg-white">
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

        {/* Téléphone : le menu se replie derrière un bouton. */}
        <MenuMobile liens={liens} />
      </div>
    </header>
  );
}
