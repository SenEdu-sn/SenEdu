// Importe les fiches du dossier contenu/ dans la base Supabase.
//
// Usage :
//   npm run importer -- --essai     vérifie tout, n'écrit rien
//   npm run importer                importe toutes les fiches
//   npm run importer -- contenu/maths/terminale-s2/01-limites-continuite.md
//
// Chaque fichier .md commence par un en-tête entre deux lignes « --- ».
// Le slug identifie la ressource : relancer l'import met la fiche à jour
// au lieu d'en créer une deuxième.
//
// Le script utilise la clé service_role (SUPABASE_SERVICE_ROLE_KEY dans
// .env.local) : elle passe outre les règles RLS. Ne jamais la mettre dans
// le code ni dans un fichier commité.

import { readdir, readFile } from "node:fs/promises";
import path from "node:path";
import { createClient } from "@supabase/supabase-js";

const GENRES = ["fiche_cours", "fiche_methode", "exercices", "annale", "quiz", "article"];
const ACCES = ["gratuit", "inscrit", "premium"];
const STATUTS = ["brouillon", "publiee", "archivee"];
const MODES = ["redigee", "generee_ia_relue"];
const OBLIGATOIRES = ["titre", "slug", "genre", "acces", "statut", "niveau", "matiere"];

// « chapitre: a » ou « chapitres: a, b, c » (une annale couvre plusieurs chapitres).
function slugsChapitres(e) {
  return (e.chapitres || e.chapitre || "")
    .split(",")
    .map((s) => s.trim())
    .filter(Boolean);
}

// « serie: s2 » ou « serie: s1, s2 » (un cours commun à deux séries est
// rattaché au chapitre de chacune). Vide au collège.
function seriesDe(e) {
  const series = (e.serie || "").split(",").map((s) => s.trim()).filter(Boolean);
  return series.length ? series : [null];
}

const args = process.argv.slice(2);
const essai = args.includes("--essai");
const fichiersDemandes = args.filter((a) => !a.startsWith("--"));

function separerEnTete(texte) {
  const resultat = texte.match(/^---\r?\n([\s\S]*?)\r?\n---\r?\n?/);
  if (!resultat) return null;
  const enTete = {};
  for (const ligne of resultat[1].split(/\r?\n/)) {
    const position = ligne.indexOf(":");
    if (position === -1) continue;
    enTete[ligne.slice(0, position).trim()] = ligne.slice(position + 1).trim();
  }
  return { enTete, contenu: texte.slice(resultat[0].length).trim() + "\n" };
}

async function listerFiches(dossier) {
  const entrees = await readdir(dossier, { withFileTypes: true });
  const fichiers = [];
  for (const entree of entrees) {
    const chemin = path.join(dossier, entree.name);
    if (entree.isDirectory()) fichiers.push(...(await listerFiches(chemin)));
    else if (entree.name.endsWith(".md") && entree.name !== "README.md") fichiers.push(chemin);
  }
  return fichiers.sort();
}

// Renvoie la liste des problèmes de l'en-tête (vide si tout va bien).
function verifierEnTete(e) {
  const problemes = [];
  for (const cle of OBLIGATOIRES) if (!e[cle]) problemes.push(`« ${cle} » manque`);
  if (slugsChapitres(e).length === 0) problemes.push("« chapitre » (ou « chapitres ») manque");
  if (e.examen && !/^\d{4}$/.test(e.annee || "")) problemes.push("une annale avec « examen » doit avoir une « annee » sur 4 chiffres");
  if (e.genre && !GENRES.includes(e.genre)) problemes.push(`genre inconnu : ${e.genre}`);
  if (e.acces && !ACCES.includes(e.acces)) problemes.push(`accès inconnu : ${e.acces}`);
  if (e.statut && !STATUTS.includes(e.statut)) problemes.push(`statut inconnu : ${e.statut}`);
  if (e.mode && !MODES.includes(e.mode)) problemes.push(`mode inconnu : ${e.mode}`);
  if (e.slug && !/^[a-z0-9]+(-[a-z0-9]+)*$/.test(e.slug))
    problemes.push(`slug invalide (minuscules, chiffres et tirets) : ${e.slug}`);
  if (e.duree_minutes && !/^\d+$/.test(e.duree_minutes)) problemes.push("duree_minutes doit être un nombre");
  if (e.valide_le && !/^\d{4}-\d{2}-\d{2}$/.test(e.valide_le)) problemes.push("valide_le doit être au format AAAA-MM-JJ");
  if (e.statut === "publiee" && !e.validateur)
    problemes.push("une fiche publiée doit avoir un validateur (le prof qui l'a relue)");
  return problemes;
}

async function trouverChapitre(supabase, e, slugChapitre, serie) {
  let requete = supabase
    .from("chapters")
    .select("id, titre, subjects!inner(slug), levels!inner(slug), series(slug)")
    .eq("slug", slugChapitre)
    .eq("subjects.slug", e.matiere)
    .eq("levels.slug", e.niveau);
  // Au collège, il n'y a pas de série.
  requete = serie
    ? requete.not("serie_id", "is", null)
    : requete.is("serie_id", null);
  const { data, error } = await requete;
  if (error) throw new Error(error.message);
  const trouves = (data ?? []).filter((c) => (serie ? c.series?.slug === serie : true));
  return trouves.length === 1 ? trouves[0] : null;
}

async function main() {
  const url = process.env.NEXT_PUBLIC_SUPABASE_URL;
  // L'essai ne fait que lire le référentiel, qui est public : la clé
  // publique suffit. L'import, lui, exige la clé service_role.
  const cle =
    process.env.SUPABASE_SERVICE_ROLE_KEY ||
    (essai ? process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY : undefined);
  if (!url || !cle) {
    console.error("NEXT_PUBLIC_SUPABASE_URL ou SUPABASE_SERVICE_ROLE_KEY manque dans .env.local.");
    process.exit(1);
  }
  const supabase = createClient(url, cle, { auth: { persistSession: false } });

  const fichiers = fichiersDemandes.length
    ? fichiersDemandes.map((f) => path.resolve(f))
    : await listerFiches(path.resolve("contenu"));

  if (fichiers.length === 0) {
    console.log("Aucune fiche trouvée dans contenu/.");
    return;
  }

  let erreurs = 0;
  for (const fichier of fichiers) {
    const nom = path.relative(process.cwd(), fichier);
    const lu = separerEnTete(await readFile(fichier, "utf8"));
    if (!lu) {
      console.log(`✗ ${nom} : pas d'en-tête entre deux lignes ---`);
      erreurs++;
      continue;
    }
    const e = lu.enTete;

    const problemes = verifierEnTete(e);
    if (problemes.length) {
      console.log(`✗ ${nom}\n    - ${problemes.join("\n    - ")}`);
      erreurs++;
      continue;
    }

    const chapitres = [];
    const introuvables = [];
    for (const serie of seriesDe(e)) {
      for (const slugChapitre of slugsChapitres(e)) {
        const chapitre = await trouverChapitre(supabase, e, slugChapitre, serie);
        if (chapitre) chapitres.push(chapitre);
        else introuvables.push(serie ? `${slugChapitre} (${serie})` : slugChapitre);
      }
    }
    if (introuvables.length) {
      console.log(
        `✗ ${nom} : chapitre introuvable (${e.matiere} / ${e.niveau} / ${introuvables.join(", ")})`,
      );
      erreurs++;
      continue;
    }

    let examen = null;
    if (e.examen) {
      const { data, error } = await supabase.from("exams").select("id, nom").eq("slug", e.examen).maybeSingle();
      if (error) throw new Error(error.message);
      if (!data) {
        console.log(`✗ ${nom} : examen introuvable (${e.examen})`);
        erreurs++;
        continue;
      }
      examen = data;
    }

    // Un cours commun à deux séries a deux chapitres du même nom.
    const titres = [...new Set(chapitres.map((c) => `« ${c.titre} »`))].join(", ") + (e.serie?.includes(",") ? ` [${e.serie}]` : "");
    const libelleExamen = examen ? `, ${examen.nom} ${e.annee}` : "";

    if (essai) {
      console.log(`✓ ${nom} → ${titres}${libelleExamen} (${e.statut}), rien n'est écrit`);
      continue;
    }

    // On garde la date de première publication si la fiche était déjà publiée.
    const { data: existante, error: erreurLecture } = await supabase
      .from("resources")
      .select("id, publie_le")
      .eq("slug", e.slug)
      .maybeSingle();
    if (erreurLecture) throw new Error(erreurLecture.message);

    const maintenant = new Date().toISOString();
    const ligne = {
      slug: e.slug,
      titre: e.titre,
      genre: e.genre,
      acces: e.acces,
      statut: e.statut,
      contenu_md: lu.contenu,
      duree_minutes: e.duree_minutes ? Number(e.duree_minutes) : null,
      sources: e.sources || null,
      mode: e.mode || null,
      validateur: e.validateur || null,
      valide_le: e.valide_le || null,
      publie_le: e.statut === "publiee" ? (existante?.publie_le ?? maintenant) : (existante?.publie_le ?? null),
      maj_le: maintenant,
    };

    const { data: ressource, error: erreurRessource } = await supabase
      .from("resources")
      .upsert(ligne, { onConflict: "slug" })
      .select("id")
      .single();
    if (erreurRessource) throw new Error(`${nom} : ${erreurRessource.message}`);

    // Rattache la fiche à ses chapitres, et à eux seuls.
    const idsChapitres = chapitres.map((c) => c.id);
    const { error: erreurLien } = await supabase
      .from("resource_chapters")
      .upsert(
        idsChapitres.map((chapter_id) => ({ resource_id: ressource.id, chapter_id })),
        { onConflict: "resource_id,chapter_id" },
      );
    if (erreurLien) throw new Error(`${nom} : ${erreurLien.message}`);
    const { error: erreurNettoyage } = await supabase
      .from("resource_chapters")
      .delete()
      .eq("resource_id", ressource.id)
      .not("chapter_id", "in", `(${idsChapitres.join(",")})`);
    if (erreurNettoyage) throw new Error(`${nom} : ${erreurNettoyage.message}`);

    // Rattache l'annale à son examen (la table n'a pas de clé unique :
    // on efface puis on réécrit).
    const { error: erreurEffacement } = await supabase.from("resource_exams").delete().eq("resource_id", ressource.id);
    if (erreurEffacement) throw new Error(`${nom} : ${erreurEffacement.message}`);
    if (examen) {
      const { error: erreurExamen } = await supabase.from("resource_exams").insert({
        resource_id: ressource.id,
        exam_id: examen.id,
        annee: Number(e.annee),
        serie: e.series_examen || null,
      });
      if (erreurExamen) throw new Error(`${nom} : ${erreurExamen.message}`);
    }

    console.log(`✓ ${nom} → ${titres}${libelleExamen} (${existante ? "mise à jour" : "créée"}, ${e.statut})`);
  }

  if (erreurs) {
    console.log(`\n${erreurs} fiche(s) en erreur, non importée(s).`);
    process.exit(1);
  }
}

main().catch((erreur) => {
  console.error(`Import interrompu : ${erreur.message}`);
  process.exit(1);
});
