---
titre: Applications affines et applications affines par intervalles
slug: 3e-maths-applications-affines-cours
genre: fiche_cours
acces: gratuit
statut: publiee
mode: generee_ia_relue
niveau: 3e
serie:
matiere: maths
chapitre: applications-affines
duree_minutes: 40
validateur: Omar Nguer
valide_le: 2026-12-26
sources: Programmes de mathématiques du premier cycle, Sénégal (2006), fascicule ADEM Dakar
---

# Applications affines et applications affines par intervalles

Une facture d'eau comprend une part fixe et une part qui dépend de la consommation. Le prix d'un trajet en taxi, le montant d'un forfait, la température selon l'altitude suivent souvent le même modèle : une **application affine**. Sa représentation est une droite, ce qui la rend facile à lire et à comparer.

**À la fin du chapitre, tu dois savoir :**

- reconnaître une application linéaire ou affine ;
- calculer une image et un antécédent ;
- déterminer une application affine à partir de deux images ;
- donner son sens de variation et la représenter ;
- étudier une application affine par intervalles.

---

## 1. Application linéaire

Une **application linéaire** est une application qui, à tout réel $x$, associe le nombre $ax$, où $a$ est un réel donné, appelé **coefficient** :
$$
f(x) = ax
$$

Elle traduit une situation de **proportionnalité**.

> **Exemple.** Le kilogramme de riz coûte $450$ F. Le prix de $x$ kg est $f(x) = 450x$.

**Propriétés.** Pour une application linéaire $f$, et pour tous réels $x$, $y$ et $k$ :
$$
f(x + y) = f(x) + f(y) \qquad\qquad f(kx) = k\,f(x)
$$

---

## 2. Application affine

Une **application affine** est de la forme :
$$
f(x) = ax + b
$$
$a$ est le **coefficient** de $f$ et $b$ son **terme constant**, égal à $f(0)$.

- Si $b = 0$, $f$ est **linéaire**.
- Si $a = 0$, $f$ est **constante**.

> **Exemples.** $f(x) = 3x - 2$ est affine ($a = 3$, $b = -2$). $g(x) = 5 - x$ est affine ($a = -1$, $b = 5$). $h(x) = x^2 + 1$ n'est pas affine.

**Image et antécédent.** Avec $f(x) = 3x - 2$ :
- l'**image** de $4$ est $f(4) = 3 \times 4 - 2 = 10$ ;
- l'**antécédent** de $7$ est le nombre $x$ tel que $3x - 2 = 7$, donc $x = 3$.

Si $a \neq 0$, chaque réel a **un seul** antécédent.

---

## 3. Déterminer une application affine

**Propriété.** Si $x_1 \neq x_2$, le coefficient de $f$ est :
$$
a = \frac{f(x_2) - f(x_1)}{x_2 - x_1}
$$
On calcule ensuite $b$ avec l'une des deux images : $b = f(x_1) - a\,x_1$.

> **Exemple.** Trouver $f$ affine telle que $f(1) = 5$ et $f(3) = -1$.
> - $a = \dfrac{-1 - 5}{3 - 1} = \dfrac{-6}{2} = -3$.
> - $b = f(1) - (-3) \times 1 = 5 + 3 = 8$.
> - Donc $f(x) = -3x + 8$. Vérification : $f(3) = -9 + 8 = -1$.

---

## 4. Sens de variation

- Si $a > 0$, $f$ est **croissante** : quand $x$ augmente, $f(x)$ augmente.
- Si $a < 0$, $f$ est **décroissante** : quand $x$ augmente, $f(x)$ diminue.
- Si $a = 0$, $f$ est **constante**.

> **Application.** Comparer $f(\sqrt{2})$ et $f(1{,}5)$ avec $f(x) = -3x + 8$, sans les calculer. $\sqrt{2} < 1{,}5$ et $f$ est décroissante, donc $f(\sqrt{2}) > f(1{,}5)$.

---

## 5. Représentation graphique

La représentation graphique de $f(x) = ax + b$ est la **droite** d'équation $y = ax + b$.

- $a$ est le **coefficient directeur** : quand $x$ augmente de $1$, $y$ varie de $a$.
- $b$ est l'**ordonnée à l'origine** : la droite passe par le point $(0\,; b)$.
- Si $f$ est linéaire, la droite passe par l'**origine**.

Pour la tracer, on place **deux points**, assez éloignés l'un de l'autre.

> **Exemple.** $f(x) = 2x - 1$ : $f(0) = -1$ et $f(2) = 3$. La droite passe par $A(0\,; -1)$ et $B(2\,; 3)$.

![Représentation graphique de l'application affine f(x) = 2x − 1](/images/cours/3e-affine.svg)

**Lire une application sur un graphique.** On repère $b$ sur l'axe des ordonnées, puis on calcule $a$ avec deux points de la droite.

---

## 6. Application affine par intervalles

Une application est **affine par intervalles** si elle est affine sur chaque intervalle, avec des expressions différentes. Sa représentation est formée de segments et de demi-droites.

**Exemple type : une valeur absolue.** Soit $f(x) = |x - 2| + 1$.
- Si $x \geq 2$, $x - 2 \geq 0$ donc $|x - 2| = x - 2$ et $f(x) = x - 1$.
- Si $x \leq 2$, $x - 2 \leq 0$ donc $|x - 2| = -x + 2$ et $f(x) = -x + 3$.

$$
f(x) = \begin{cases} -x + 3 & \text{si } x \leq 2 \\ x - 1 & \text{si } x \geq 2 \end{cases}
$$

$f$ est décroissante sur $]{-}\infty\,; 2]$ et croissante sur $[2\,; +\infty[$. Les deux morceaux se rejoignent au point $(2\,; 1)$.

![Représentation graphique de f(x) = |x − 2| + 1, formée de deux demi-droites](/images/cours/3e-affine-intervalles.svg)

---

## 7. Résoudre un problème concret

> **Exemple.** Deux salles de sport proposent :
> - tarif $A$ : $1\,500$ F par séance ;
> - tarif $B$ : un abonnement de $6\,000$ F, puis $500$ F par séance.
>
> Pour $x$ séances : $A(x) = 1\,500x$ (linéaire) et $B(x) = 500x + 6\,000$ (affine).
>
> Les prix sont égaux quand $1\,500x = 500x + 6\,000$, soit $1\,000x = 6\,000$ et $x = 6$.
>
> - Pour moins de $6$ séances, le tarif $A$ est plus avantageux : $A(4) = 6\,000$ et $B(4) = 8\,000$.
> - Pour plus de $6$ séances, c'est le tarif $B$ : $A(10) = 15\,000$ et $B(10) = 11\,000$.

Sur un graphique, le tarif le plus avantageux est celui dont la droite est **en dessous**.

---

## À retenir

- Linéaire : $f(x) = ax$ (proportionnalité). Affine : $f(x) = ax + b$, avec $b = f(0)$.
- $a = \dfrac{f(x_2) - f(x_1)}{x_2 - x_1}$.
- $a > 0$ : croissante ; $a < 0$ : décroissante.
- Représentation : droite d'équation $y = ax + b$ ; elle passe par l'origine si $f$ est linéaire.
- Avec une valeur absolue : chercher où l'intérieur change de signe, puis écrire $f$ sur chaque intervalle.

---

## Exercices d'application

**Exercice 1.** Soit $f(x) = -2x + 5$.
1. Calculer les images de $0$, de $-3$ et de $\dfrac{1}{2}$.
2. Déterminer l'antécédent de $-7$.
3. Quel est le sens de variation de $f$ ?

**Indices.**

- 1) Pour calculer une image, remplace $x$ par le nombre. Attention aux signes avec $-3$.
- 2) L'antécédent est le nombre $x$ tel que $f(x) = -7$ : résous une équation. 3) Regarde le signe du coefficient de $x$.

**Exercice 2.** Déterminer l'application affine $g$ telle que $g(-2) = 1$ et $g(4) = 13$. Est-elle linéaire ?

**Indices.**

- Une application affine s'écrit $g(x) = ax + b$, et $a = \dfrac{g(x_2) - g(x_1)}{x_2 - x_1}$.
- Une fois $a$ trouvé, remplace dans $g(4) = 13$ pour trouver $b$. Elle est linéaire seulement si $b = 0$.

**Exercice 3.** Soit $h(x) = |2x - 6|$.
1. Écrire $h$ sans valeur absolue, sur deux intervalles.
2. Donner son sens de variation.
3. Résoudre $h(x) = 4$.

**Indices.**

- 1) $|X| = X$ si $X \geq 0$, et $|X| = -X$ si $X \leq 0$. Cherche pour quels $x$ l'expression $2x - 6$ est positive.
- 2) Regarde le signe du coefficient de $x$ sur chaque intervalle. 3) $|2x - 6| = 4$ donne deux équations.

**Exercice 4.** Une compagnie facture l'eau $200$ F le mètre cube jusqu'à $20\ \text{m}^3$, puis $800$ F par mètre cube au-delà (tarifs inventés pour l'exercice).
1. Calculer le prix pour $15\ \text{m}^3$ et pour $25\ \text{m}^3$.
2. Exprimer le prix $p(x)$ en fonction de $x$, sur $[0\,; 20]$ puis pour $x \geq 20$.
3. Une famille a payé $10\,400$ F. Quelle est sa consommation ?

**Indices.**

- 1) Pour $25\ \text{m}^3$, sépare la consommation en deux : les $20$ premiers mètres cubes, puis le reste.
- 2) Au-delà de $20\ \text{m}^3$, le nombre de mètres cubes au tarif fort est $x - 20$. N'oublie pas d'ajouter le prix des $20$ premiers.
- 3) Compare d'abord $10\,400$ F avec le prix de $20\ \text{m}^3$ pour savoir quelle formule utiliser.

### Corrigés

**Exercice 1.**
1. $f(0) = 5$, $f(-3) = 6 + 5 = 11$ et $f\left(\dfrac{1}{2}\right) = -1 + 5 = 4$.
2. $-2x + 5 = -7$ donne $x = 6$.
3. $a = -2 < 0$ : $f$ est décroissante.

**Exercice 2.** $a = \dfrac{13 - 1}{4 - (-2)} = \dfrac{12}{6} = 2$ et $b = 1 - 2 \times (-2) = 5$. $g(x) = 2x + 5$. Comme $b \neq 0$, elle n'est pas linéaire.

**Exercice 3.**
1. $2x - 6 \geq 0$ pour $x \geq 3$. Donc $h(x) = -2x + 6$ si $x \leq 3$, et $h(x) = 2x - 6$ si $x \geq 3$.
2. $h$ est décroissante sur $]{-}\infty\,; 3]$ et croissante sur $[3\,; +\infty[$.
3. $2x - 6 = 4$ ou $2x - 6 = -4$ : $x = 5$ ou $x = 1$. $S = \{1\,; 5\}$.

**Exercice 4.**
1. $15 \times 200 = 3\,000$ F. Pour $25\ \text{m}^3$ : $20 \times 200 + 5 \times 800 = 4\,000 + 4\,000 = 8\,000$ F.
2. Sur $[0\,; 20]$ : $p(x) = 200x$. Pour $x \geq 20$ : $p(x) = 4\,000 + 800(x - 20) = 800x - 12\,000$.
3. $10\,400 > 4\,000$, donc $x > 20$ : $800x - 12\,000 = 10\,400$ donne $x = 28$. La famille a consommé $28\ \text{m}^3$.
