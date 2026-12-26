---
titre: Acides α-aminés
slug: ts2-pc-acides-alpha-amines-cours
genre: fiche_cours
acces: gratuit
statut: publiee
mode: generee_ia_relue
niveau: terminale
serie: s1, s2
matiere: physique-chimie
chapitre: acides-alpha-amines
duree_minutes: 45
validateur: Omar Nguer
valide_le: 2026-12-26
sources: Programme officiel de sciences physiques, Terminales S1 et S2 (2008)
---

# Acides α-aminés

Les protéines de notre corps (muscles, enzymes, hémoglobine) sont de longues chaînes formées à partir d'une vingtaine de petites molécules seulement : les **acides α-aminés**. Ce chapitre étudie leur structure dans l'espace, leur comportement selon le pH et la façon dont ils s'assemblent.

**À la fin du chapitre, tu dois savoir :**

- reconnaître et nommer un acide α-aminé ;
- repérer un carbone asymétrique et représenter des énantiomères, y compris selon Fischer ;
- donner l'espèce prédominante selon le pH ;
- écrire la formation d'une liaison peptidique ;
- expliquer les étapes de la synthèse sélective d'un dipeptide.

Masses molaires : H : $1$ ; C : $12$ ; N : $14$ ; O : $16\ \text{g}\cdot\text{mol}^{-1}$.

---

## 1. Structure et nomenclature

Un **acide α-aminé** porte un groupe **carboxyle** ${-}\text{COOH}$ et un groupe **amine** ${-}\text{NH}_2$ fixés sur le **même carbone**, appelé carbone α :
$$
\text{R}{-}\text{CH(NH}_2){-}\text{COOH}
$$

**Nom officiel :** on nomme l'acide carboxylique, avec le préfixe « amino » et le numéro $2$. Dans la pratique, on utilise les noms usuels et des symboles de trois lettres.

| Nom usuel | Symbole | $\text{R}$ | Nom officiel |
|---|---|---|---|
| Glycine | Gly | $\text{H}$ | acide 2-aminoéthanoïque |
| Alanine | Ala | $\text{CH}_3$ | acide 2-aminopropanoïque |
| Valine | Val | $(\text{CH}_3)_2\text{CH}$ | acide 2-amino-3-méthylbutanoïque |
| Leucine | Leu | $(\text{CH}_3)_2\text{CH}{-}\text{CH}_2$ | acide 2-amino-4-méthylpentanoïque |

Quand $\text{R}$ est un groupe alkyle ou $\text{H}$, la formule brute est $\text{C}_n\text{H}_{2n+1}\text{NO}_2$, de masse molaire $M = 14n + 47$.

---

## 2. Carbone asymétrique et chiralité

Un **carbone asymétrique**, noté $\text{C}^*$, est un carbone tétraédrique lié à **quatre groupes différents**.

Une molécule est **chirale** si elle n'est pas superposable à son image dans un miroir, comme une main. Une molécule qui possède **un seul** carbone asymétrique est chirale : elle existe sous deux formes, images l'une de l'autre, appelées **énantiomères**.

Tous les acides α-aminés du tableau sont chiraux, **sauf la glycine**, dont le carbone α porte deux atomes H.

**Configuration et conformation :**
- la **configuration** est la disposition des groupes autour du carbone asymétrique. Pour en changer, il faut **rompre des liaisons** ;
- les **conformations** se déduisent les unes des autres par simple **rotation autour d'une liaison simple**.

---

## 3. Représentation de Fischer, configurations D et L

**Conventions de Fischer :**
- la chaîne carbonée est verticale, avec le carbone le plus oxydé (${-}\text{COOH}$) **en haut** ;
- les liaisons **verticales** partent vers l'arrière de la figure ;
- les liaisons **horizontales** viennent vers l'avant.

![Représentations de Fischer des énantiomères L et D d'un acide alpha-aminé](/images/cours/c9-fischer.svg)

- Groupe ${-}\text{NH}_2$ à **gauche** : configuration **L**.
- Groupe ${-}\text{NH}_2$ à **droite** : configuration **D**.

Les acides α-aminés des protéines naturelles sont presque tous de configuration **L**.

---

## 4. Activité optique

Les deux énantiomères ont les mêmes propriétés physiques courantes, mais agissent différemment sur la **lumière polarisée** : chacun fait tourner son plan de polarisation, d'angles **opposés**. On dit qu'ils sont **optiquement actifs**.

- Molécule **dextrogyre**, notée $(+)$ : rotation vers la droite pour l'observateur qui reçoit la lumière.
- Molécule **lévogyre**, notée $(-)$ : rotation vers la gauche.

Cet angle se mesure avec un polarimètre et permet de définir le **pouvoir rotatoire**. Un mélange en quantités égales des deux énantiomères est un **mélange racémique** : il est optiquement **inactif**.

**Attention :** il n'y a pas de lien entre la configuration (D ou L) et le signe de la rotation ($+$ ou $-$). Une molécule L peut être dextrogyre.

---

## 5. Comportement selon le pH : l'amphion

Un acide α-aminé possède un groupe acide et un groupe basique. Le proton du carboxyle passe sur l'amine, et l'on obtient un ion à deux charges opposées, l'**amphion** (ou zwittérion), globalement neutre :
$$
{}^{+}\text{H}_3\text{N}{-}\text{CH(R)}{-}\text{COO}^-
$$

L'amphion est un **ampholyte**. Il appartient à deux couples :

- en milieu acide, il capte un proton et donne le **cation** :
$$
{}^{+}\text{H}_3\text{N}{-}\text{CH(R)}{-}\text{COOH} \rightleftharpoons {}^{+}\text{H}_3\text{N}{-}\text{CH(R)}{-}\text{COO}^- + \text{H}^+ \qquad (\text{p}K_{a_1})
$$
- en milieu basique, il cède un proton et donne l'**anion** :
$$
{}^{+}\text{H}_3\text{N}{-}\text{CH(R)}{-}\text{COO}^- \rightleftharpoons \text{H}_2\text{N}{-}\text{CH(R)}{-}\text{COO}^- + \text{H}^+ \qquad (\text{p}K_{a_2})
$$

| pH | $\text{pH} < \text{p}K_{a_1}$ | $\text{p}K_{a_1} < \text{pH} < \text{p}K_{a_2}$ | $\text{pH} > \text{p}K_{a_2}$ |
|---|---|---|---|
| Espèce prédominante | cation | **amphion** | anion |

> **Exemple (alanine, $\text{p}K_{a_1} = 2{,}3$ et $\text{p}K_{a_2} = 9{,}7$).** À pH $1$, le cation prédomine ; à pH $6$, l'amphion ; à pH $12$, l'anion.

---

## 6. Liaison peptidique

Le carboxyle d'un acide α-aminé peut réagir avec l'amine d'un autre, avec élimination d'eau. On obtient un **dipeptide** :
$$
\text{H}_2\text{N}{-}\text{CH(R)}{-}\text{COOH} + \text{H}_2\text{N}{-}\text{CH(R}'){-}\text{COOH}
$$
$$
\rightarrow\quad \text{H}_2\text{N}{-}\text{CH(R)}{-}\text{CO}{-}\text{NH}{-}\text{CH(R}'){-}\text{COOH} + \text{H}_2\text{O}
$$
Le groupe ${-}\text{CO}{-}\text{NH}-$ est un groupe amide. La liaison entre le carbone et l'azote est la **liaison peptidique**.

Par convention, on écrit l'acide aminé dont l'**amine est libre à gauche**, et celui dont le **carboxyle est libre à droite**. **Gly-Ala et Ala-Gly sont donc deux dipeptides différents.**

En continuant, on obtient des **polypeptides**, puis des **protéines**, qui comptent de cinquante à plusieurs milliers d'acides aminés. L'hydrolyse des protéines redonne les acides α-aminés : c'est ce qui se passe lors de la digestion.

---

## 7. Synthèse sélective d'un dipeptide

Si on mélange simplement deux acides α-aminés, par exemple Gly et Ala, on obtient **quatre** dipeptides : Gly-Gly, Ala-Ala, Gly-Ala et Ala-Gly. Pour n'en obtenir **qu'un seul**, par exemple **Gly-Ala**, il faut :

1. **Bloquer** le groupe ${-}\text{NH}_2$ de la glycine, en le transformant en amide.
2. **Bloquer** le groupe ${-}\text{COOH}$ de l'alanine, en le transformant en ester.
3. **Activer** le groupe ${-}\text{COOH}$ de la glycine, en le transformant en chlorure d'acyle, plus réactif.
4. **Faire réagir** les deux molécules : une seule liaison peptidique est possible.
5. **Débloquer** les deux groupes protégés, sans casser la liaison peptidique.

---

## À retenir

- Acide α-aminé : $\text{R}{-}\text{CH(NH}_2){-}\text{COOH}$. Tous sont chiraux, sauf la glycine.
- Fischer : ${-}\text{COOH}$ en haut, ${-}\text{NH}_2$ à gauche pour **L**, à droite pour **D**.
- Énantiomères : pouvoirs rotatoires opposés. Mélange racémique : inactif.
- Cation en milieu très acide, **amphion** entre $\text{p}K_{a_1}$ et $\text{p}K_{a_2}$, anion en milieu très basique.
- Liaison peptidique ${-}\text{CO}{-}\text{NH}-$, avec élimination d'une molécule d'eau.
- Synthèse sélective : bloquer, activer, faire réagir, débloquer.

---

## Exercices d'application

**Exercice 1.** Un acide α-aminé $\text{R}{-}\text{CH(NH}_2){-}\text{COOH}$, où $\text{R}$ est un groupe alkyle, a une masse molaire de $117\ \text{g}\cdot\text{mol}^{-1}$.
1. Déterminer sa formule brute.
2. Sachant que sa chaîne est ramifiée, donner sa formule semi-développée, son nom officiel et son nom usuel.
3. Est-il chiral ? Donner la représentation de Fischer de son énantiomère L.

**Indices.**

- 1) Quand $\text{R}$ est un groupe alkyle, la formule est $\text{C}_n\text{H}_{2n+1}\text{NO}_2$, donc $M = 14n + 47$.
- 2) Enlève les $2$ carbones du squelette $\text{CH(NH}_2){-}\text{COOH}$ : combien en reste-t-il pour $\text{R}$ ? La chaîne est ramifiée.
- 3) Un carbone est asymétrique s'il porte quatre groupes différents. En Fischer, $\text{COOH}$ est en haut ; pour l'énantiomère L, $\text{NH}_2$ est à gauche.

**Exercice 2.** Pour la glycine, $\text{p}K_{a_1} = 2{,}3$ et $\text{p}K_{a_2} = 9{,}6$. Donner la formule de l'espèce prédominante à pH $= 1{,}5$, pH $= 6$ et pH $= 11$.

**Indices.**

- Place $2{,}3$ et $9{,}6$ sur un axe de pH : ils séparent trois domaines, celui du cation, de l'amphion et de l'anion.
- Plus le milieu est acide, plus la molécule porte de protons. Dans quel domaine se trouve chaque pH ?

**Exercice 3.**
1. Écrire la formule semi-développée du dipeptide Ala-Gly et calculer sa masse molaire.
2. Quels groupes faut-il bloquer et activer pour le préparer sélectivement ?

**Indices.**

- 1) Dans Ala-Gly, l'alanine vient en premier : c'est elle qui garde son groupe $\text{NH}_2$ libre. La liaison peptidique $\text{CO}{-}\text{NH}$ se forme en perdant une molécule d'eau.
- 2) Repère les deux groupes qui doivent réagir ensemble. Tous les autres doivent être bloqués, et le carboxyle qui réagit doit être activé.

### Corrigés

**Exercice 1.**
1. $14n + 47 = 117$ donne $n = 5$ : $\text{C}_5\text{H}_{11}\text{NO}_2$.
2. $\text{R}$ contient $5 - 2 = 3$ carbones. Chaîne ramifiée : $(\text{CH}_3)_2\text{CH}{-}\text{CH(NH}_2){-}\text{COOH}$, acide 2-amino-3-méthylbutanoïque, c'est-à-dire la **valine**.
3. Oui : le carbone $2$ est lié à $\text{H}$, $\text{NH}_2$, $\text{COOH}$ et $(\text{CH}_3)_2\text{CH}$, tous différents. En Fischer, énantiomère L : $\text{COOH}$ en haut, $(\text{CH}_3)_2\text{CH}$ en bas, $\text{NH}_2$ à gauche, $\text{H}$ à droite.

**Exercice 2.**
- pH $1{,}5 < 2{,}3$ : cation ${}^{+}\text{H}_3\text{N}{-}\text{CH}_2{-}\text{COOH}$.
- pH $6$, entre $2{,}3$ et $9{,}6$ : amphion ${}^{+}\text{H}_3\text{N}{-}\text{CH}_2{-}\text{COO}^-$.
- pH $11 > 9{,}6$ : anion $\text{H}_2\text{N}{-}\text{CH}_2{-}\text{COO}^-$.

**Exercice 3.**
1. $\text{H}_2\text{N}{-}\text{CH(CH}_3){-}\text{CO}{-}\allowbreak\text{NH}{-}\text{CH}_2{-}\text{COOH}$. $M = 89 + 75 - 18 = 146\ \text{g}\cdot\text{mol}^{-1}$.
2. On bloque l'amine de l'alanine et le carboxyle de la glycine. On active le carboxyle de l'alanine.
