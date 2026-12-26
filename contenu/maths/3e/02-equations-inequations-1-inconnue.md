---
titre: Équations et inéquations à une inconnue
slug: 3e-maths-equations-inequations-1-inconnue-cours
genre: fiche_cours
acces: gratuit
statut: publiee
mode: generee_ia_relue
niveau: 3e
serie:
matiere: maths
chapitre: equations-inequations-1-inconnue
duree_minutes: 50
validateur: Omar Nguer
valide_le: 2026-12-26
sources: Programmes de mathématiques du premier cycle, Sénégal (2006), fascicule ADEM Dakar
---

# Équations et inéquations à une inconnue

Une équation, c'est une question : pour quelles valeurs de l'inconnue l'égalité est-elle vraie ? Ce chapitre rassemble toutes les équations et inéquations à une inconnue du programme de 3e. Presque toutes se ramènent au **premier degré**, à condition de savoir **factoriser**.

**À la fin du chapitre, tu dois savoir :**

- factoriser une expression ;
- résoudre une équation produit, une équation $x^2 = a$ et une équation avec valeur absolue ;
- résoudre une inéquation et écrire ses solutions avec un intervalle ;
- étudier le signe d'un produit avec un tableau ;
- mettre un problème en équation.

---

## 1. Rappel : développer et factoriser

**Développer**, c'est transformer un produit en somme. **Factoriser**, c'est l'inverse.

**Méthode pour factoriser :**
1. chercher un **facteur commun** ;
2. sinon, reconnaître une **identité remarquable** ;
3. sinon, factoriser une partie de l'expression pour faire apparaître un facteur commun.

> **Exemples.**
> - Facteur commun : $(x + 3)(2x - 1) + (x + 3)(x + 5) = (x + 3)(2x - 1 + x + 5) = (x + 3)(3x + 4)$.
> - Différence de deux carrés : $4x^2 - 25 = (2x)^2 - 5^2 = (2x - 5)(2x + 5)$.
> - Carré d'une somme : $x^2 + 6x + 9 = (x + 3)^2$.
> - En deux étapes : $x^2 - 9 + 2(x - 3) = (x - 3)(x + 3) + 2(x - 3) = (x - 3)(x + 5)$.

**Vérifie toujours** ta factorisation en remplaçant $x$ par un nombre simple dans les deux écritures.

---

## 2. Équation du premier degré

**Règles.** On obtient une équation équivalente si on :
- ajoute ou soustrait un même nombre aux deux membres ;
- multiplie ou divise les deux membres par un même nombre **non nul**.

> **Exemple.** Résoudre $5x - 7 = 2x + 8$.
> - $5x - 2x = 8 + 7$, donc $3x = 15$ et $x = 5$.
> - Vérification : $5 \times 5 - 7 = 18$ et $2 \times 5 + 8 = 18$.
> - L'ensemble des solutions est $S = \{5\}$.

**Cas particuliers.** $0x = 4$ n'a aucune solution : $S = \varnothing$. $0x = 0$ est toujours vraie : $S = \mathbb{R}$.

---

## 3. Équation produit

**Propriété.** Un produit est nul si, et seulement si, **l'un au moins de ses facteurs est nul** :
$$
A \times B = 0 \quad \text{équivaut à} \quad A = 0 \ \text{ ou } \ B = 0
$$

> **Exemple.** Résoudre $(2x - 5)(x + 4) = 0$.
> $2x - 5 = 0$ ou $x + 4 = 0$, donc $x = \dfrac{5}{2}$ ou $x = -4$ : $S = \left\{-4\,; \dfrac{5}{2}\right\}$.

**Conseil.** Si l'équation contient du $x^2$, ne développe pas : mets tout dans un membre, puis **factorise**.

> **Exemple.** $x^2 = 3x$ s'écrit $x^2 - 3x = 0$, soit $x(x - 3) = 0$ : $S = \{0\,; 3\}$. Si on « simplifie par $x$ », on perd la solution $0$ !

---

## 4. Équation du type x² = a

- Si $a > 0$ : deux solutions opposées, $S = \{-\sqrt{a}\,; \sqrt{a}\}$.
- Si $a = 0$ : une solution, $S = \{0\}$.
- Si $a < 0$ : aucune solution, $S = \varnothing$, car un carré n'est jamais négatif.

*Pourquoi ?* Si $a > 0$, $x^2 - a = (x - \sqrt{a})(x + \sqrt{a})$, et on est ramené à une équation produit.

> **Exemples.**
> - $x^2 = 12$ : $x = \sqrt{12} = 2\sqrt{3}$ ou $x = -2\sqrt{3}$.
> - $x^2 + 16 = 0$, soit $x^2 = -16$ : $S = \varnothing$.
> - $(x - 1)^2 = 9$ : $x - 1 = 3$ ou $x - 1 = -3$, donc $x = 4$ ou $x = -2$.

---

## 5. Équation avec valeur absolue

- Si $b > 0$ : $|A| = b$ équivaut à $A = b$ **ou** $A = -b$.
- Si $b = 0$ : $|A| = 0$ équivaut à $A = 0$.
- Si $b < 0$ : aucune solution, car une valeur absolue n'est jamais négative.

> **Exemple.** $|2x - 3| = 7$ : $2x - 3 = 7$ ou $2x - 3 = -7$, donc $x = 5$ ou $x = -2$. $S = \{-2\,; 5\}$.

**Deux valeurs absolues.** $|A| = |B|$ équivaut à $A = B$ ou $A = -B$.

---

## 6. Intervalles

Un **intervalle** est l'ensemble de tous les réels compris entre deux nombres, ou situés d'un côté d'un nombre.

| Inégalité | Intervalle |
|---|---|
| $a \leq x \leq b$ | $[a\,; b]$ |
| $a < x < b$ | $]a\,; b[$ |
| $a \leq x < b$ | $[a\,; b[$ |
| $x \geq a$ | $[a\,; +\infty[$ |
| $x < a$ | $]{-}\infty\,; a[$ |

Le crochet est tourné **vers l'intérieur** si la borne est comprise, vers l'extérieur sinon. Du côté de l'infini, il est toujours ouvert.

**Intersection et réunion.** $I \cap J$ contient les nombres qui sont dans $I$ **et** dans $J$ ; $I \cup J$, ceux qui sont dans $I$ **ou** dans $J$.

> **Exemple.** $I = [-2\,; 3]$ et $J = \,]1\,; 5[$. $I \cap J = \,]1\,; 3]$ et $I \cup J = [-2\,; 5[$.

---

## 7. Inéquation du premier degré

On utilise les mêmes règles que pour les équations, avec une différence essentielle :

**Quand on multiplie ou divise par un nombre négatif, on change le sens de l'inégalité.**

> **Exemple.** Résoudre $3 - 2x \leq 11$.
> - $-2x \leq 8$.
> - On divise par $-2$, négatif : $x \geq -4$.
> - $S = [-4\,; +\infty[$.

**Système de deux inéquations.** On résout chacune, puis on prend l'**intersection** des solutions.

> **Exemple.** $2x + 1 > -3$ et $x - 4 \leq 1$. On obtient $x > -2$ et $x \leq 5$, donc $S = \,]{-}2\,; 5]$.

---

## 8. Signe d'un produit

**Signe de $ax + b$** (avec $a \neq 0$) : l'expression s'annule pour $x = -\dfrac{b}{a}$. Elle est du signe de $a$ à **droite** de cette valeur, et du signe contraire à gauche.

**Méthode pour résoudre une inéquation produit :**
1. tout mettre dans un membre et **factoriser** ;
2. chercher la valeur qui annule chaque facteur ;
3. dresser un **tableau de signes**, avec les valeurs dans l'ordre croissant ;
4. lire les solutions.

> **Exemple.** Résoudre $(x - 2)(3 - x) \geq 0$. Les facteurs s'annulent pour $x = 2$ et $x = 3$.
>
> | $x$ | $x < 2$ | $2$ | $2 < x < 3$ | $3$ | $x > 3$ |
> |---|---|---|---|---|---|
> | $x - 2$ | $-$ | $0$ | $+$ | $+$ | $+$ |
> | $3 - x$ | $+$ | $+$ | $+$ | $0$ | $-$ |
> | Produit | $-$ | $0$ | $+$ | $0$ | $-$ |
>
> On veut un produit positif ou nul : $S = [2\,; 3]$.

---

## 9. Résoudre un problème

**Les cinq étapes :**
1. **choisir** l'inconnue et préciser ce qu'elle représente ;
2. **traduire** l'énoncé par une équation ou une inéquation ;
3. **résoudre** ;
4. **vérifier** que la solution a un sens ;
5. **répondre** par une phrase.

> **Exemple.** Awa a $32$ ans et sa fille $8$ ans. Dans combien d'années l'âge d'Awa sera-t-il le double de celui de sa fille ?
> - Soit $x$ le nombre d'années. $32 + x = 2(8 + x)$.
> - $32 + x = 16 + 2x$, donc $x = 16$.
> - Vérification : $48 = 2 \times 24$.
> - Ce sera le cas dans $16$ ans.

---

## À retenir

- Avec du $x^2$ : tout dans un membre, puis **factoriser**.
- $A \times B = 0$ équivaut à $A = 0$ ou $B = 0$.
- $x^2 = a$ : deux solutions $\pm\sqrt{a}$ si $a > 0$, aucune si $a < 0$.
- $|A| = b$ avec $b > 0$ : $A = b$ ou $A = -b$.
- Diviser par un nombre **négatif** change le sens d'une inégalité.
- Inéquation produit : **tableau de signes**.

---

## Exercices d'application

**Exercice 1.** On donne $f(x) = (2x - 3)^2 - (x + 1)^2$.
1. Développer et réduire $f(x)$.
2. Factoriser $f(x)$.
3. Résoudre $f(x) = 0$, puis $f(x) \leq 0$.

**Indices.**

- 1) Développe chaque carré avec une identité remarquable. Attention au signe $-$ devant la deuxième parenthèse.
- 2) Reconnais $a^2 - b^2 = (a - b)(a + b)$, avec $a = 2x - 3$ et $b = x + 1$.
- 3) Utilise la forme factorisée : un produit est nul si l'un des facteurs est nul. Pour l'inéquation, fais un tableau de signes.

**Exercice 2.** Résoudre dans $\mathbb{R}$ : a) $4x^2 - 9 = 0$ ; b) $|5 - x| = 2$ ; c) $x^2 + 10x + 25 = 0$ ; d) $|x + 1| = -3$.

**Indices.**

- a) Factorise avec une identité remarquable pour obtenir un produit nul. c) Même idée, avec une autre identité remarquable.
- b) $|X| = 2$ donne deux possibilités : $X = 2$ ou $X = -2$. d) Une valeur absolue peut-elle être négative ?

**Exercice 3.** Résoudre le système $4x - 1 \geq 7$ et $5 - x > 1$. Donner l'ensemble des solutions sous forme d'intervalle.

**Indices.**

- Résous chaque inéquation séparément. Si tu multiplies ou divises par un nombre négatif, l'inégalité change de sens.
- Représente les deux résultats sur une même droite graduée : les solutions du système sont les nombres qui conviennent aux deux.

**Exercice 4.** Un taxi demande $500$ F de prise en charge, puis $250$ F par kilomètre. Moussa a $3\,000$ F. Quelle distance maximale peut-il parcourir ?

**Indices.**

- Appelle $x$ la distance en km, puis écris le prix de la course en fonction de $x$.
- Le prix ne doit pas dépasser $3\,000$ F : tu obtiens une inéquation à résoudre.

### Corrigés

**Exercice 1.**
1. $f(x) = 4x^2 - 12x + 9 - (x^2 + 2x + 1) = 3x^2 - 14x + 8$.
2. $f(x) = (2x - 3 - x - 1)(2x - 3 + x + 1) = (x - 4)(3x - 2)$.
3. $f(x) = 0$ pour $x = 4$ ou $x = \dfrac{2}{3}$. Les deux facteurs ont un coefficient de $x$ positif : le produit est positif à l'extérieur des racines et négatif entre elles. Donc $f(x) \leq 0$ pour $x \in \left[\dfrac{2}{3}\,; 4\right]$.

**Exercice 2.**
- a) $(2x - 3)(2x + 3) = 0$ : $S = \left\{-\dfrac{3}{2}\,; \dfrac{3}{2}\right\}$.
- b) $5 - x = 2$ ou $5 - x = -2$ : $S = \{3\,; 7\}$.
- c) $(x + 5)^2 = 0$ : $S = \{-5\}$.
- d) Une valeur absolue n'est jamais négative : $S = \varnothing$.

**Exercice 3.** $4x \geq 8$ donne $x \geq 2$ ; $-x > -4$ donne $x < 4$. Donc $S = [2\,; 4[$.

**Exercice 4.** Soit $x$ la distance en km : $500 + 250x \leq 3\,000$, donc $250x \leq 2\,500$ et $x \leq 10$. Moussa peut parcourir au maximum $10$ km.
