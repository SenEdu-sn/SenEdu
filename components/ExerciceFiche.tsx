import type { ReactNode } from "react";
import { TexteFiche } from "@/components/TexteFiche";
import type { Bloc } from "@/lib/decouper-fiche";

type Exercice = Extract<Bloc, { type: "exercice" }>;

/**
 * Un exercice : l'énoncé reste visible, les indices puis la correction
 * s'ouvrent un par un. La balise <details> marche sans JavaScript et au
 * clavier, même avec une connexion lente.
 */
export function ExerciceFiche({ exercice }: { exercice: Exercice }) {
  const { nom, enonce, indices, correction } = exercice;

  return (
    <section className="exercice">
      {enonce && <TexteFiche markdown={enonce} />}

      <div className="aides">
        {indices.map((indice, i) => (
          <Aide
            key={i}
            titre={indices.length > 1 ? `Indice ${i + 1}` : "Indice"}
            nom={nom}
          >
            <TexteFiche markdown={indice} />
          </Aide>
        ))}
        {correction && (
          <Aide titre="Voir la correction" nom={nom} correction>
            <TexteFiche markdown={correction} />
          </Aide>
        )}
      </div>
    </section>
  );
}

function Aide({
  titre,
  nom,
  correction = false,
  children,
}: {
  titre: string;
  nom: string;
  correction?: boolean;
  children: ReactNode;
}) {
  return (
    <details className={correction ? "aide aide-correction" : "aide"}>
      <summary>
        <span>
          {titre}
          {/* Lu par les lecteurs d'écran : sinon tous les boutons ont le même nom. */}
          <span className="sr-only"> pour {nom}</span>
        </span>
      </summary>
      <div className="aide-contenu">{children}</div>
    </details>
  );
}
