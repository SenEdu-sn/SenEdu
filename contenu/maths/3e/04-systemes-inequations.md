---
titre: Inéquations et systèmes d'inéquations à deux inconnues
slug: 3e-maths-systemes-inequations-cours
genre: fiche_cours
acces: gratuit
statut: publiee
mode: generee_ia_relue
niveau: 3e
serie:
matiere: maths
chapitre: systemes-inequations
duree_minutes: 35
validateur: Omar Nguer
valide_le: 2026-12-26
sources: Programmes de mathématiques du premier cycle, Sénégal (2006), fascicule ADEM Dakar
---

# Inéquations et systèmes d'inéquations à deux inconnues

« J'ai au plus $5\,000$ F pour acheter des beignets et des jus. » Une contrainte comme celle-là ne donne pas une seule solution, mais toute une **région** du plan. On la trouve avec un graphique, en traçant des droites et en hachurant ce qui ne convient pas.

**À la fin du chapitre, tu dois savoir :**

- vérifier qu'un couple est solution d'une inéquation à deux inconnues ;
- représenter graphiquement les solutions d'une inéquation ;
- résoudre graphiquement un système d'inéquations ;
- utiliser ces méthodes pour prendre une décision.

---

## 1. Inéquation du premier degré à deux inconnues

Elle s'écrit $ax + by + c \leq 0$, ou avec $<$, $\geq$, $>$. Une solution est un couple $(x\,; y)$ qui vérifie l'inégalité.

> **Exemple.** $2x + y - 4 \leq 0$.
> - $(1\,; 1)$ est solution : $2 + 1 - 4 = -1 \leq 0$.
> - $(3\,; 0)$ n'est pas solution : $6 + 0 - 4 = 2$, qui est positif.

Il y a une infinité de solutions : on les représente par une partie du plan.

---

## 2. Demi-plans

La droite $(D)$ d'équation $ax + by + c = 0$ partage le plan en **deux demi-plans**. Dans l'un, tous les points vérifient $ax + by + c > 0$ ; dans l'autre, tous vérifient $ax + by + c < 0$.

Il suffit donc de tester **un seul point** pour savoir quel côté convient.

---

## 3. Résolution graphique d'une inéquation

**Méthode :**
1. tracer la droite $(D)$ d'équation $ax + by + c = 0$ ;
2. choisir un **point test** qui n'est pas sur $(D)$ : l'origine $O(0\,; 0)$ si c'est possible ;
3. remplacer ses coordonnées dans l'inéquation : si elle est vraie, le bon demi-plan est celui qui **contient** ce point ; sinon, c'est l'autre ;
4. **hachurer le demi-plan qui ne convient pas**.

**La droite frontière :**
- avec $\leq$ ou $\geq$, elle fait partie des solutions : on la trace en **trait plein** ;
- avec $<$ ou $>$, elle n'en fait pas partie : on la trace en **pointillés**.

> **Exemple.** Résoudre graphiquement $2x + y - 4 \leq 0$.
> - $(D)$ : $2x + y - 4 = 0$ passe par $(0\,; 4)$ et $(2\,; 0)$. Elle est en trait plein.
> - Point test $O(0\,; 0)$ : $0 + 0 - 4 = -4 \leq 0$ est **vrai**.
> - Les solutions sont les couples de coordonnées des points du demi-plan qui contient $O$, droite comprise. On hachure l'autre.

![Demi-plan solution de l'inéquation 2x + y − 4 ≤ 0, l'autre demi-plan étant hachuré](/images/cours/3e-demi-plan.svg)

---

## 4. Système d'inéquations

On représente chaque inéquation sur le **même graphique**, en hachurant à chaque fois ce qui ne convient pas. Les solutions du système correspondent à la partie qui reste **non hachurée**.

> **Exemple.** Résoudre graphiquement :
> $$
> \begin{cases} x + y - 5 \leq 0 \\ x - y + 1 \geq 0 \\ y \geq 0 \end{cases}
> $$
> - $(D_1)$ : $x + y - 5 = 0$ passe par $(5\,; 0)$ et $(0\,; 5)$. Pour $O$ : $-5 \leq 0$ est vrai, on garde le côté de $O$.
> - $(D_2)$ : $x - y + 1 = 0$ passe par $(-1\,; 0)$ et $(0\,; 1)$. Pour $O$ : $1 \geq 0$ est vrai, on garde le côté de $O$.
> - $(D_3)$ : $y = 0$ est l'axe des abscisses. On garde le dessus.
>
> Les solutions sont les points du **triangle** de sommets $(-1\,; 0)$, $(5\,; 0)$ et $(2\,; 3)$, côtés compris.

![Région triangulaire solution du système, le reste du plan étant hachuré](/images/cours/3e-systeme-inequations.svg)

Le sommet $(2\,; 3)$ se calcule en résolvant le système d'équations $x + y = 5$ et $x - y = -1$.

---

## 5. Application : choisir sous contraintes

> **Exemple.** Pour une fête, une classe veut acheter $x$ packs d'eau à $1\,000$ F et $y$ packs de jus à $2\,000$ F. Elle a $12\,000$ F, et veut au moins $7$ packs.
> - Contraintes : $x \geq 0$, $y \geq 0$, $1\,000x + 2\,000y \leq 12\,000$, soit $x + 2y \leq 12$, et $x + y \geq 7$.
> - Le choix $(4\,; 4)$ convient : $4 + 8 = 12$ et $4 + 4 = 8$.
> - Le choix $(2\,; 6)$ ne convient pas : $2 + 12 = 14$ dépasse $12$.
> - Pour avoir le plus de jus possible : $x + y \geq 7$ et $x + 2y \leq 12$. Les droites frontières se coupent en $(2\,; 5)$. La classe peut donc acheter au maximum $5$ packs de jus, avec $2$ packs d'eau.

**Attention :** ici, $x$ et $y$ sont des nombres de packs. Seuls les points à coordonnées **entières** ont un sens.

---

## À retenir

- Les solutions de $ax + by + c \leq 0$ forment un **demi-plan** limité par la droite $ax + by + c = 0$.
- Un **point test** suffit pour choisir le bon côté.
- Trait **plein** pour $\leq$ et $\geq$ ; **pointillés** pour $<$ et $>$.
- On **hachure** ce qui ne convient pas : la solution d'un système est la partie non hachurée.
- Dans un problème, vérifier si les solutions doivent être entières ou positives.

---

## Exercices d'application

**Exercice 1.** Les couples $(2\,; -1)$, $(0\,; 3)$ et $(1\,; 1)$ sont-ils solutions de $3x - 2y + 1 > 0$ ?

**Indices.**

- Dans un couple, le premier nombre est $x$ et le deuxième est $y$.
- Remplace $x$ et $y$ dans $3x - 2y + 1$, calcule, puis regarde si le résultat est strictement positif.

**Exercice 2.** Résoudre graphiquement $x - 2y + 4 > 0$.

**Indices.**

- Trace d'abord la droite $x - 2y + 4 = 0$ : cherche ses points pour $x = 0$ et pour $y = 0$. L'inégalité est stricte : trait plein ou pointillés ?
- Teste un point facile, par exemple l'origine $O(0\,;0)$, pour savoir quel côté de la droite garder.

**Exercice 3.** Résoudre graphiquement le système $\begin{cases} x \geq 1 \\ y \geq 0 \\ x + y \leq 4 \end{cases}$ Quelle est la nature de la région obtenue ? Calculer son aire (unité : le carreau du repère orthonormé).

**Indices.**

- Trace les trois droites $x = 1$, $y = 0$ et $x + y = 4$. Pour chacune, hachure le côté qui ne convient pas.
- Cherche les sommets de la région qui reste, puis regarde si elle a un angle droit pour calculer son aire.

**Exercice 4.** Un menuisier fabrique $x$ tables et $y$ chaises par semaine. Une table demande $4$ heures, une chaise $2$ heures. Il travaille au plus $40$ heures et veut fabriquer au moins $5$ tables.
1. Écrire le système des contraintes.
2. Peut-il fabriquer $6$ tables et $9$ chaises ? $7$ tables et $6$ chaises ?
3. Combien de chaises peut-il fabriquer au maximum ?

**Indices.**

- 1) Traduis chaque phrase par une inégalité : le temps total ne dépasse pas $40$ heures, il y a au moins $5$ tables, et le nombre de chaises n'est pas négatif.
- 2) Remplace $x$ et $y$ dans tes inégalités. 3) Pour faire le plus de chaises, combien de tables faut-il fabriquer ?

### Corrigés

**Exercice 1.** $(2\,; -1)$ : $6 + 2 + 1 = 9 > 0$, oui. $(0\,; 3)$ : $0 - 6 + 1 = -5$, non. $(1\,; 1)$ : $3 - 2 + 1 = 2 > 0$, oui.

**Exercice 2.** La droite $x - 2y + 4 = 0$ passe par $(-4\,; 0)$ et $(0\,; 2)$. On la trace en **pointillés**. Avec $O$ : $4 > 0$ est vrai. Les solutions sont les points du demi-plan qui contient $O$, sans la droite.

**Exercice 3.** Les droites $x = 1$, $y = 0$ et $x + y = 4$ délimitent un **triangle** de sommets $(1\,; 0)$, $(4\,; 0)$ et $(1\,; 3)$. Il est rectangle en $(1\,; 0)$, et ses côtés de l'angle droit mesurent $3$. Son aire est $\dfrac{3 \times 3}{2} = 4{,}5$ carreaux.

**Exercice 4.**
1. $x \geq 5$, $y \geq 0$ et $4x + 2y \leq 40$, soit $2x + y \leq 20$.
2. $(6\,; 9)$ : $12 + 9 = 21 > 20$, non. $(7\,; 6)$ : $14 + 6 = 20$, oui.
3. $y \leq 20 - 2x$ : $y$ est le plus grand quand $x$ est le plus petit, c'est-à-dire $x = 5$. Il peut fabriquer au maximum $10$ chaises.
