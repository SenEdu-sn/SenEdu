"use client";

import Link from "next/link";
import { useRef } from "react";

type Lien = { href: string; texte: string };

// Menu du téléphone : un bouton « Menu » qui déplie les liens.
// <details> ouvre et ferme le menu tout seul ; le petit bout de JavaScript
// sert seulement à le refermer quand on clique sur un lien, sinon le menu
// resterait ouvert et cacherait le haut de la page (l'en-tête est fixe).
export function MenuMobile({ liens }: { liens: Lien[] }) {
  const menu = useRef<HTMLDetailsElement>(null);

  return (
    <details
      ref={menu}
      className="group w-full md:hidden [&_summary::-webkit-details-marker]:hidden"
    >
      <summary className="absolute top-3 right-3 flex min-h-11 cursor-pointer list-none items-center rounded px-4 text-encre group-open:bg-vert-pale">
        <span className="group-open:hidden">Menu</span>
        <span className="hidden group-open:inline">Fermer</span>
      </summary>
      <nav aria-label="Menu principal" className="flex flex-col pb-3">
        {liens.map((lien) => (
          <Link
            key={lien.href}
            href={lien.href}
            onClick={() => menu.current?.removeAttribute("open")}
            className="border-t border-trait py-3 text-lg text-encre"
          >
            {lien.texte}
          </Link>
        ))}
      </nav>
    </details>
  );
}
