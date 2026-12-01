import Image from "next/image";
import Link from "next/link";
import { createClient } from "@/lib/supabase/server";
import { EnTeteSite } from "@/components/EnTeteSite";
import { PiedDePage } from "@/components/PiedDePage";

export const instant = false;

// Classe mise en avant sur l'accueil : c'est la seule dont le
// programme de maths est en base pour l'instant.
const CLASSE_VITRINE = { niveau: "terminale", serie: "s2", nom: "Terminale S2" };

type Chapitre = {
  id: number;
  titre: string;
  ordre: number;
  subjects: { nom: string } | null;
};

export default async function Accueil() {
  const supabase = await createClient();

  // « !inner » permet de filtrer sur une table liée : on ne garde que
  // les chapitres dont le niveau et la série correspondent à la vitrine.
  const { data } = await supabase
    .from("chapters")
    .select("id, titre, ordre, subjects(nom), levels!inner(slug), series!inner(slug)")
    .eq("levels.slug", CLASSE_VITRINE.niveau)
    .eq("series.slug", CLASSE_VITRINE.serie)
    .eq("archive", false)
    .order("ordre");

  const tous = (data ?? []) as unknown as Chapitre[];

  // On affiche une seule matière : les maths si elles existent, sinon la première.
  const matiere =
    tous.find((c) => c.subjects?.nom === "Mathématiques")?.subjects?.nom ??
    tous[0]?.subjects?.nom;
  const chapitres = tous.filter((c) => c.subjects?.nom === matiere);

  return (
    <>
      <EnTeteSite />

      <main id="contenu">
        {/* 1. L'accroche */}
        <section className="mx-auto max-w-6xl px-5 pt-12 sm:px-8 md:pt-20">
          <div className="flex flex-wrap items-end gap-x-16 gap-y-8">
            <h1 className="max-w-[15ch] min-w-0 flex-[999_1_540px] font-serif text-5xl leading-[1.1] font-semibold tracking-tight md:text-[4rem]">
              Le programme sénégalais, chapitre par chapitre.
            </h1>

            <div className="flex min-w-0 flex-[1_1_360px] flex-col gap-6 pb-1">
              <p className="max-w-[46ch] text-xl leading-relaxed text-encre-douce">
                Des fiches de cours et des annales corrigées pour le BFEM, le
                bac et les concours des grandes écoles. Un assistant qui répond
                aux questions à toute heure. Et, à Dakar, des professeurs à
                domicile.
              </p>
              <div className="flex flex-wrap gap-3">
                <Link
                  href="/ressources"
                  className="flex min-h-13 items-center rounded bg-violet px-6 font-medium text-white hover:bg-violet-sombre"
                >
                  Ouvrir les ressources
                </Link>
                <Link
                  href="#offres"
                  className="flex min-h-13 items-center rounded border border-vert px-6 font-medium text-vert hover:bg-vert-pale"
                >
                  Découvrir les cours particuliers
                </Link>
              </div>
            </div>
          </div>
        </section>

        {/* 2. Le sommaire d'un vrai programme, lu dans la base */}
        <section
          aria-label="Sommaire d'un programme"
          className="mx-auto max-w-6xl px-5 pt-14 pb-20 sm:px-8 md:pb-22"
        >
          {chapitres.length > 0 && (
            <div className="border-t-2 border-vert">
              <div className="flex flex-wrap justify-between gap-x-6 gap-y-1 pt-4 pb-3">
                <h2 className="font-serif text-xl font-medium">
                  {matiere} en {CLASSE_VITRINE.nom}
                </h2>
                <span className="text-gris">{chapitres.length} chapitres</span>
              </div>

              {/* Sur ordinateur, deux colonnes qui se lisent de haut en bas. */}
              <ul
                className="md:grid md:grid-flow-col md:grid-cols-2 md:gap-x-10"
                style={{
                  gridTemplateRows: `repeat(${Math.ceil(chapitres.length / 2)}, auto)`,
                }}
              >
                {chapitres.map((chapitre) => (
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
            </div>
          )}

          <Link
            href="/ressources"
            className="mt-4 inline-block py-2 font-medium text-vert hover:text-vert-sombre"
          >
            Voir toutes les classes
          </Link>
        </section>

        {/* 3. Un corrigé complet, pour montrer la qualité */}
        <section id="corrige" className="border-y border-trait bg-papier">
          <div className="mx-auto flex max-w-6xl flex-wrap gap-x-16 gap-y-10 px-5 py-16 sm:px-8 md:py-20">
            <div className="flex min-w-0 flex-[1_1_340px] flex-col gap-5">
              <h2 className="max-w-[16ch] font-serif text-4xl leading-tight font-semibold tracking-tight">
                Un corrigé va jusqu’au bout.
              </h2>
              <p className="max-w-[44ch] text-lg leading-relaxed text-encre-douce">
                La plupart des corrigés qui circulent donnent le résultat. Les
                nôtres écrivent chaque étape, dans la forme attendue le jour de
                l’épreuve, parce que c’est là que se jouent les points.
              </p>
              <p className="max-w-[44ch] text-lg leading-relaxed text-encre-douce">
                Chaque corrigé est relu par un professeur de la matière avant
                d’être publié.
              </p>
            </div>

            <div className="flex min-w-0 flex-[1_1_440px] flex-col gap-5 rounded-md border border-trait bg-white p-6 sm:p-8">
              <p className="text-gris">
                Baccalauréat S2, épreuve de mathématiques
              </p>
              <p className="font-serif text-lg leading-relaxed">
                Soit f la fonction définie sur ]0 ; +∞[ par f(x) = x − 2 +
                ln(x). Étudier les variations de f.
              </p>

              <ol className="flex flex-col gap-4 border-l-2 border-vert pl-6">
                {etapes.map((etape) => (
                  <li key={etape.titre} className="flex flex-col gap-1">
                    <span className="text-sm font-medium text-vert">
                      {etape.titre}
                    </span>
                    <span className="font-serif leading-relaxed">
                      {etape.texte}
                    </span>
                  </li>
                ))}
              </ol>
            </div>
          </div>
        </section>

        {/* 4. Les deux offres */}
        <section id="offres" className="mx-auto max-w-6xl px-5 py-16 sm:px-8 md:py-22">
          <h2 className="font-serif text-4xl leading-tight font-semibold tracking-tight">
            Deux façons d’utiliser SenEdu
          </h2>

          <div className="mt-8 flex flex-wrap gap-6">
            <div className="flex min-w-0 flex-[1_1_420px] flex-col gap-4 rounded-md bg-violet-pale p-6 sm:p-9">
              <span className="text-violet-sombre">Pour l’élève</span>
              <h3 className="font-serif text-3xl font-semibold">
                Les ressources
              </h3>
              <p className="max-w-[44ch] text-lg leading-relaxed">
                Tout le programme en fiches, exercices corrigés, quiz et
                annales. L’assistant répond à partir de ces fiches et montre
                d’où vient sa réponse.
              </p>
              <ul className="flex list-disc flex-col gap-2 pl-5 text-lg leading-relaxed">
                <li>Lisible et téléchargeable sur un téléphone simple</li>
                <li>Les annales du BFEM et du bac en accès libre</li>
                <li>
                  Les concours EPT, ESP, IPSL, ENSAE, INSA et EMS avec
                  l’abonnement
                </li>
              </ul>
              <div className="mt-2">
                <Link
                  href="/ressources"
                  className="inline-flex min-h-12 items-center rounded bg-violet px-5 font-medium text-white hover:bg-violet-sombre"
                >
                  Ouvrir les ressources
                </Link>
              </div>
              <span className="text-violet-sombre">
                Gratuit pour commencer, sans carte bancaire.
              </span>
            </div>

            <div className="flex min-w-0 flex-[1_1_420px] flex-col gap-4 rounded-md bg-vert-pale p-6 sm:p-9">
              <span className="text-vert">Pour la famille</span>
              <h3 className="font-serif text-3xl font-semibold">
                Les cours particuliers
              </h3>
              <p className="max-w-[44ch] text-lg leading-relaxed">
                Nous choisissons le professeur, nous le suivons, et vous savez
                ce qui a été travaillé après chaque séance.
              </p>
              <ul className="flex list-disc flex-col gap-2 pl-5 text-lg leading-relaxed">
                <li>Un compte rendu écrit après chaque séance</li>
                <li>
                  Un autre professeur sous 72 heures si celui-ci ne convient
                  pas
                </li>
                <li>Forfait mensuel réglé par Wave ou Orange Money</li>
              </ul>
              <div className="mt-2">
                <a
                  href="mailto:senedusn@gmail.com?subject=Cours%20particuliers%20%E2%80%94%20me%20pr%C3%A9venir%20de%20l'ouverture"
                  className="inline-flex min-h-12 items-center rounded bg-vert px-5 font-medium text-white hover:bg-vert-sombre"
                >
                  Être prévenu de l’ouverture
                </a>
              </div>
              <span className="text-vert">
                À Dakar, à partir de la rentrée 2027.
              </span>
            </div>
          </div>
        </section>

        {/* 5. Comment les professeurs sont choisis */}
        <section className="bg-vert text-white">
          <div className="mx-auto flex max-w-6xl flex-col gap-9 px-5 py-16 sm:px-8 md:py-20">
            <div className="flex flex-wrap items-end gap-x-16 gap-y-5">
              <h2 className="max-w-[20ch] min-w-0 flex-[1_1_400px] font-serif text-4xl leading-tight font-semibold tracking-tight">
                Comment nous choisissons les professeurs
              </h2>
              <p className="max-w-[48ch] min-w-0 flex-[1_1_360px] text-lg leading-relaxed text-[#cfe0d7]">
                Nous n’avons pas encore d’anciens élèves à citer. À la place,
                voici ce que chaque professeur passe avant sa première séance.
              </p>
            </div>

            <ol className="flex flex-wrap gap-y-7">
              {selection.map((etape) => (
                <li
                  key={etape.titre}
                  className="min-w-0 flex-[1_1_200px] border-l border-[#3e705c] pr-7 pl-5"
                >
                  <span className="block pb-2 font-serif text-[#9dc3b0]">
                    {etape.titre}
                  </span>
                  <span className="text-lg leading-normal">{etape.texte}</span>
                </li>
              ))}
            </ol>
          </div>
        </section>

        {/* 6. L'équipe */}
        <section
          id="equipe"
          className="mx-auto flex max-w-6xl flex-wrap items-start gap-x-16 gap-y-10 px-5 py-16 sm:px-8 md:py-22"
        >
          <div className="flex min-w-0 flex-[1_1_380px] flex-col gap-5">
            <h2 className="font-serif text-4xl leading-tight font-semibold tracking-tight">
              Qui construit SenEdu
            </h2>
            <p className="max-w-[50ch] text-lg leading-relaxed text-encre-douce">
              Omar Nguer et Babacar Moussa Kane, deux élèves-ingénieurs
              sénégalais. Nous sommes passés par le bac S1 et S2, puis par les
              classes préparatoires et les concours des grandes écoles. Nous
              écrivons les fiches, nous les faisons relire par des professeurs,
              et nous recrutons les professeurs un par un.
            </p>
            <p className="max-w-[50ch] text-lg leading-relaxed text-encre-douce">
              Nous construisons SenEdu parce que nous aurions aimé l’avoir avant
              notre bac, et parce que donner des cours doit pouvoir faire vivre
              un étudiant à Dakar.
            </p>
            <a
              href="mailto:senedusn@gmail.com"
              className="self-start py-3 font-medium text-vert hover:text-vert-sombre"
            >
              Nous écrire
            </a>
          </div>

          <div className="flex min-w-0 flex-[1_1_400px] flex-wrap gap-5">
            {equipe.map((personne) => (
              <figure
                key={personne.nom}
                className="flex min-w-0 flex-[1_1_140px] flex-col gap-3"
              >
                <Image
                  src={personne.photo}
                  alt={`Portrait de ${personne.nom}`}
                  width={600}
                  height={800}
                  sizes="(min-width: 768px) 260px, 45vw"
                  className="aspect-[3/4] w-full rounded-md bg-papier object-cover"
                />
                <figcaption>
                  <span className="block font-medium">{personne.nom}</span>
                  {personne.parcours.map((ligne) => (
                    <span
                      key={ligne}
                      className="mt-1.5 block text-sm leading-snug text-gris sm:text-base"
                    >
                      {ligne}
                    </span>
                  ))}
                </figcaption>
              </figure>
            ))}
          </div>
        </section>
      </main>

      <PiedDePage />
    </>
  );
}

// Les étapes du corrigé d'exemple.
const etapes = [
  {
    titre: "Étape 1",
    texte:
      "f est dérivable sur ]0 ; +∞[ comme somme de fonctions dérivables sur cet intervalle.",
  },
  { titre: "Étape 2", texte: "Pour tout x > 0, f ′(x) = 1 + 1/x." },
  {
    titre: "Étape 3",
    texte: "Sur ]0 ; +∞[, on a x > 0 donc 1/x > 0, d’où f ′(x) > 1 > 0.",
  },
  { titre: "Conclusion", texte: "f est strictement croissante sur ]0 ; +∞[." },
];

// Les étapes de sélection des professeurs.
const selection = [
  {
    titre: "Première étape",
    texte: "Candidature en ligne avec les matières et les niveaux enseignés",
  },
  {
    titre: "Deuxième",
    texte: "Pièce d’identité, carte d’étudiant ou diplômes et relevés de notes",
  },
  {
    titre: "Troisième",
    texte: "Test écrit dans la matière, au niveau qu’il souhaite enseigner",
  },
  {
    titre: "Quatrième",
    texte: "Entretien avec notre équipe à Dakar et mise en situation",
  },
  {
    titre: "Dernière",
    texte: "Première séance suivie, puis un appel à la famille",
  },
];

// Les deux fondateurs. Photos dans public/equipe/.
const equipe = [
  {
    nom: "Omar Nguer",
    parcours: [
      "Bac S1, mention Bien",
      "Prépa MPSI/MP, lycée Emmanuel d’Alzon",
      "Centrale Méditerranée, spécialité IA",
    ],
    photo: "/equipe/omar.jpg",
  },
  {
    nom: "Babacar Moussa Kane",
    parcours: [
      "Bac S2, mention Très bien",
      "Prépa PC au Sénégal",
      "Centrale Méditerranée, spécialité IA",
    ],
    photo: "/equipe/babacar.jpg",
  },
];
