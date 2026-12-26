"use client";

import Link from "next/link";
import { useSearchParams } from "next/navigation";
import { useId, useState, type MouseEvent } from "react";
import { rubrique } from "./rubrique";

export type ChapitreListe = {
  id: number;
  titre: string;
  ordre: number;
  partie: string | null;
  subjects: { nom: string; slug: string; ordre: number } | null;
  notions: { titre: string; ordre: number }[];
};

// « numero » est la place du chapitre dans sa rubrique : la chimie
// commence à 1, elle ne continue pas la numérotation de la physique.
type ChapitreNumerote = ChapitreListe & { numero: number };

type Matiere = { nom: string; slug: string; ordre: number; chapitres: ChapitreNumerote[] };

// Affiche les chapitres d'une classe : une matière à la fois, avec une
// recherche qui porte sur toutes les matières.
//
// La matière et la recherche sont gardées dans l'adresse de la page
// (?matiere=chimie). Ainsi, on les retrouve en revenant en arrière,
// et on peut partager le lien.
export function ListeChapitres({ chapitres }: { chapitres: ChapitreListe[] }) {
  const parametres = useSearchParams();
  const [recherche, setRecherche] = useState(parametres.get("q") ?? "");
  const idChamp = useId();

  if (chapitres.length === 0) {
    return (
      <p className="mt-12 max-w-[60ch] leading-relaxed text-gris">
        Le programme de cette classe n’est pas encore en ligne. Nous le
        publions matière par matière, en commençant par les classes d’examen.
      </p>
    );
  }

  const matieres = regrouperParMatiere(chapitres);
  const active =
    matieres.find((m) => m.slug === parametres.get("matiere")) ?? matieres[0];

  const mots = simplifier(recherche).split(/\s+/).filter(Boolean);
  const enRecherche = mots.length > 0;
  const resultats = enRecherche ? chercher(matieres, mots) : [];
  const nombre = resultats.reduce((n, m) => n + m.trouves.length, 0);

  function choisirMatiere(evenement: MouseEvent, slug: string) {
    // Ctrl/Cmd + clic : on laisse le navigateur ouvrir un nouvel onglet.
    if (evenement.metaKey || evenement.ctrlKey || evenement.shiftKey) return;
    evenement.preventDefault();
    setRecherche("");
    changerAdresse({ matiere: slug, q: "" });
  }

  function effacer() {
    setRecherche("");
    changerAdresse({ q: "" });
  }

  return (
    <>
      <div role="search" className="mt-8 max-w-xl">
        <label htmlFor={idChamp} className="text-sm text-gris">
          Chercher un chapitre ou une notion
        </label>
        <input
          id={idChamp}
          type="search"
          value={recherche}
          onChange={(e) => setRecherche(e.target.value)}
          // On note la recherche dans l'adresse quand on quitte le champ,
          // par exemple en cliquant sur un résultat.
          onBlur={() => changerAdresse({ q: recherche.trim() })}
          autoComplete="off"
          className="mt-2 block min-h-12 w-full rounded border border-gris bg-white px-4 text-lg focus:border-vert focus:outline-2 focus:outline-vert"
        />
      </div>

      {matieres.length > 1 && (
        <nav aria-label="Matières" className="mt-6">
          <ul className="flex flex-wrap gap-2">
            {matieres.map((m) => {
              const choisie = !enRecherche && m.slug === active.slug;
              return (
                <li key={m.slug}>
                  <a
                    href={`?matiere=${m.slug}`}
                    onClick={(e) => choisirMatiere(e, m.slug)}
                    aria-current={choisie ? "true" : undefined}
                    className={`inline-flex min-h-11 items-center gap-2 rounded border px-4 ${
                      choisie
                        ? "border-vert bg-vert text-white"
                        : "border-trait text-encre hover:border-vert hover:text-vert"
                    }`}
                  >
                    {m.nom}
                    <span className={`text-sm ${choisie ? "text-white" : "text-gris"}`}>
                      {m.chapitres.length}
                    </span>
                  </a>
                </li>
              );
            })}
          </ul>
        </nav>
      )}

      {/* Annoncé par les lecteurs d'écran à chaque nouvelle recherche. */}
      <p aria-live="polite" className={enRecherche && nombre > 0 ? "mt-8 text-gris" : "sr-only"}>
        {enRecherche
          ? nombre === 0
            ? "Aucun chapitre trouvé"
            : `${nombre} ${nombre > 1 ? "chapitres trouvés" : "chapitre trouvé"}`
          : ""}
      </p>

      {enRecherche && nombre === 0 && (
        <div className="mt-8 border-t-2 border-vert pt-6">
          <p className="max-w-[60ch] leading-relaxed text-encre-douce">
            Aucun chapitre ne correspond à « {recherche.trim()} ». Essayez un
            mot plus court, ou parcourez une matière.
          </p>
          <button
            type="button"
            onClick={effacer}
            className="mt-4 inline-flex min-h-11 cursor-pointer items-center rounded border border-vert px-4 text-vert hover:bg-vert-pale"
          >
            Effacer la recherche
          </button>
        </div>
      )}

      {enRecherche
        ? resultats.map((m) => (
            <section key={m.slug} className="mt-6">
              <h2 className="border-t-2 border-vert pt-4 pb-2 font-serif text-xl font-medium">
                {m.nom}
              </h2>
              <ul>
                {m.trouves.map(({ chapitre, notions }) => (
                  <LigneChapitre key={chapitre.id} chapitre={chapitre} notions={notions} />
                ))}
              </ul>
            </section>
          ))
        : (
            <section className="mt-8 border-t-2 border-vert pt-2">
              <h2 className={matieres.length > 1 ? "sr-only" : "py-2 font-serif text-xl font-medium"}>
                {active.nom}
              </h2>
              {/* Sur ordinateur, deux colonnes : la liste est deux fois moins haute. */}
              <ul className="md:columns-2 md:gap-x-12">
                {active.chapitres.map((chapitre) => (
                  <LigneChapitre key={chapitre.id} chapitre={chapitre} />
                ))}
              </ul>
            </section>
          )}
    </>
  );
}

function LigneChapitre({
  chapitre,
  notions = [],
}: {
  chapitre: ChapitreNumerote;
  notions?: string[];
}) {
  return (
    <li className="break-inside-avoid border-b border-trait">
      <Link
        href={`/ressources/chapitre/${chapitre.id}`}
        className="flex min-h-12 items-baseline gap-4 py-3 hover:text-vert"
      >
        <span className="w-6 shrink-0 text-sm text-gris">{chapitre.numero}</span>
        <span>
          <span className="font-serif text-lg leading-snug">{chapitre.titre}</span>
          {notions.length > 0 && (
            <span className="mt-1 block text-sm text-gris">
              {notions.join(" · ")}
            </span>
          )}
        </span>
      </Link>
    </li>
  );
}

function regrouperParMatiere(chapitres: ChapitreListe[]): Matiere[] {
  const groupes = new Map<string, Matiere>();
  for (const chapitre of chapitres) {
    const { nom, slug } = rubrique(chapitre);
    const groupe = groupes.get(slug) ?? {
      nom,
      slug,
      ordre: chapitre.subjects?.ordre ?? 999,
      chapitres: [],
    };
    groupe.chapitres.push({ ...chapitre, numero: groupe.chapitres.length + 1 });
    groupes.set(slug, groupe);
  }
  return [...groupes.values()].sort((a, b) => a.ordre - b.ordre);
}

// Tous les mots doivent être dans le titre du chapitre ou dans ses notions.
// Les chapitres dont le titre correspond passent en premier.
function chercher(matieres: Matiere[], mots: string[]) {
  const contient = (texte: string) => {
    const simple = simplifier(texte);
    return mots.every((mot) => simple.includes(mot));
  };

  return matieres
    .map((m) => {
      const trouves = m.chapitres
        .map((chapitre) => {
          const notions = chapitre.notions.filter((n) => contient(n.titre)).map((n) => n.titre);
          return { chapitre, notions, titre: contient(chapitre.titre) };
        })
        .filter((r) => r.titre || r.notions.length > 0)
        .sort((a, b) => Number(b.titre) - Number(a.titre));
      return { slug: m.slug, nom: m.nom, trouves };
    })
    .filter((m) => m.trouves.length > 0);
}

// « Théorème » et « theoreme » doivent donner le même résultat.
function simplifier(texte: string) {
  return texte
    .normalize("NFD")
    .replace(/[\u0300-\u036f]/g, "")
    .replace(/[’`]/g, "'")
    .replace(/œ/g, "oe")
    .toLowerCase()
    .trim();
}

// Change l'adresse sans recharger la page ni ajouter une étape au bouton Retour.
function changerAdresse(valeurs: Record<string, string>) {
  const p = new URLSearchParams(window.location.search);
  for (const [cle, valeur] of Object.entries(valeurs)) {
    if (valeur) p.set(cle, valeur);
    else p.delete(cle);
  }
  const suite = p.toString();
  const adresse = window.location.pathname + (suite ? `?${suite}` : "");
  if (adresse !== window.location.pathname + window.location.search) {
    window.history.replaceState(null, "", adresse);
  }
}
