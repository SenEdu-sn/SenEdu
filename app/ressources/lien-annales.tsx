import Link from "next/link";
import { EXAMENS } from "./annales/examens";

// Sur la page d'une classe d'examen (3e, Terminale), un lien vers les
// annales de l'examen qui la termine. Rien pour les autres classes.
export function LienAnnales({ niveau }: { niveau: string }) {
  const examen = EXAMENS.find((e) => e.classe?.href === `/ressources/${niveau}`);
  if (!examen) return null;

  return (
    <p className="mt-3">
      <Link
        href={`/ressources/annales/${examen.slug}`}
        className="inline-flex min-h-11 items-center text-violet underline decoration-trait underline-offset-4 hover:decoration-violet"
      >
        Annales corrigées {examen.duNom}
      </Link>
    </p>
  );
}
