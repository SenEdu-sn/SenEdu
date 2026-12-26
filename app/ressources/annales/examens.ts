// Les examens et concours présentés dans la section Annales, dans l'ordre
// d'affichage. Le slug est celui de la table `exams` de la base.
// Pour en ajouter un, l'ajouter d'abord à la table `exams`, puis ici.
export type Examen = {
  slug: string;
  nom: string;
  // Le nom précédé de son article, pour « Annales du BFEM », « de l’EPT ».
  duNom: string;
  description: string;
  famille: "examen" | "concours";
  // La classe qui prépare à cet examen, pour relier les deux parties du site.
  classe?: { nom: string; href: string };
};

export const EXAMENS: Examen[] = [
  {
    slug: "bfem",
    nom: "BFEM",
    duNom: "du BFEM",
    description: "Brevet de fin d’études moyennes, à la fin de la 3e.",
    famille: "examen",
    classe: { nom: "3e", href: "/ressources/3e" },
  },
  {
    slug: "bac",
    nom: "Baccalauréat",
    duNom: "du bac",
    description: "Les épreuves du 1er et du 2e groupe, toutes séries.",
    famille: "examen",
    classe: { nom: "Terminale", href: "/ressources/terminale" },
  },
  {
    slug: "ept",
    nom: "EPT",
    duNom: "de l’EPT",
    description: "Concours d’entrée à l’École polytechnique de Thiès.",
    famille: "concours",
  },
  {
    slug: "esp",
    nom: "ESP",
    duNom: "de l’ESP",
    description: "Concours d’entrée à l’École supérieure polytechnique de Dakar.",
    famille: "concours",
  },
  {
    slug: "ipsl",
    nom: "IPSL",
    duNom: "de l’IPSL",
    description: "Concours d’entrée à l’Institut polytechnique de Saint-Louis.",
    famille: "concours",
  },
  {
    slug: "ensae",
    nom: "ENSAE",
    duNom: "de l’ENSAE",
    description: "Concours d’entrée à l’École nationale de la statistique et de l’analyse économique de Dakar.",
    famille: "concours",
  },
  {
    slug: "insa",
    nom: "INSA",
    duNom: "de l’INSA",
    description: "Concours d’entrée aux Instituts nationaux des sciences appliquées.",
    famille: "concours",
  },
  {
    slug: "ems",
    nom: "EMS",
    duNom: "de l’EMS",
    description: "Concours d’entrée à l’École militaire de santé de Dakar.",
    famille: "concours",
  },
];

export const FAMILLES = [
  { famille: "examen", titre: "Examens nationaux" },
  { famille: "concours", titre: "Concours des grandes écoles" },
] as const;

export function trouverExamen(slug: string): Examen | undefined {
  return EXAMENS.find((e) => e.slug === slug);
}
