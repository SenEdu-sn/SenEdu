// La rubrique sous laquelle un chapitre est rangé : la partie quand la
// matière est découpée (Physique, Chimie), sinon la matière elle-même.
export function rubrique(chapitre: {
  partie: string | null;
  subjects: { nom: string; slug: string } | null;
}): { nom: string; slug: string } {
  if (chapitre.partie) {
    return { nom: chapitre.partie, slug: chapitre.partie.toLowerCase() };
  }
  return chapitre.subjects ?? { nom: "Autres", slug: "autres" };
}
