---
titre: Applications affines et isométries du plan
slug: ts1-maths-applications-affines-isometries-cours
genre: fiche_cours
acces: gratuit
statut: publiee
mode: generee_ia_relue
niveau: terminale
serie: s1
matiere: maths
chapitre: applications-affines-isometries
duree_minutes: 60
validateur: Omar Nguer
valide_le: 2026-12-26
sources: Programme officiel de mathématiques, Terminales S1 et S3 (2006), publié par l'Office du Bac
---

# Applications affines et isométries du plan

Une application affine est une transformation du plan qui respecte l'alignement et les barycentres. Les plus importantes sont les **isométries**, qui conservent les distances : translations, rotations, réflexions et symétries glissées. En S1, on doit savoir les reconnaître, les composer et les décomposer, avec ou sans nombres complexes.

**À la fin du chapitre, tu dois savoir :**

- reconnaître une application affine et l'étudier par son expression analytique ;
- utiliser la conservation du barycentre ;
- classer une isométrie : déplacement ou antidéplacement, points invariants ;
- composer deux réflexions, deux rotations, une rotation et une translation ;
- décomposer une rotation ou une translation en deux réflexions ;
- étudier $z' = az + b$ et $z' = a\bar{z} + b$ quand $|a| = 1$.

---

## 1. Applications affines

**Définition.** Une application $f$ du plan dans lui-même est **affine** si elle **conserve le barycentre** : si $G$ est le barycentre de $(A, \alpha)$ et $(B, \beta)$, alors $f(G)$ est le barycentre de $(f(A), \alpha)$ et $(f(B), \beta)$.

**Expression analytique.** Dans un repère, $f$ est affine si et seulement si les coordonnées de $M'(x'\,;y')$, image de $M(x\,;y)$, sont de la forme :
$$
\begin{cases} x' = ax + by + p \\ y' = cx + dy + q \end{cases}
$$

$f$ est **bijective** si et seulement si $ad - bc \neq 0$.

**Propriétés.** Une application affine bijective :
- transforme une droite en une droite, un segment en un segment, un milieu en un milieu ;
- conserve le parallélisme et les rapports de longueurs **sur une même droite** ;
- est entièrement déterminée par les images de **trois points non alignés**.

En général, elle ne conserve ni les distances, ni les angles.

> **Exemple (affinité orthogonale).** $f$ : $x' = x$ et $y' = 2y$. Elle laisse fixes tous les points de l'axe des abscisses et double les ordonnées. L'image du cercle $x^2 + y^2 = 4$ s'obtient avec $x = x'$ et $y = \dfrac{y'}{2}$ : $x'^2 + \dfrac{y'^2}{4} = 4$, soit $\dfrac{x'^2}{4} + \dfrac{y'^2}{16} = 1$. C'est une **ellipse** (voir le chapitre « Coniques »).

---

## 2. Points invariants

Un point $M$ est **invariant** par $f$ si $f(M) = M$. On les trouve en résolvant $x' = x$ et $y' = y$.

L'ensemble des points invariants d'une application affine est : vide, un point, une droite, ou le plan tout entier (dans ce cas, $f$ est l'identité).

**Conséquence importante.** Si une application affine a **trois points invariants non alignés**, c'est l'**identité**. Si deux applications affines coïncident en trois points non alignés, elles sont égales.

> **Exemple (projection).** $f$ : $x' = \dfrac{x + y}{2}$ et $y' = \dfrac{x + y}{2}$. Les points invariants vérifient $x = y$ : c'est la droite $\Delta$ d'équation $y = x$. De plus $M'$ est toujours sur $\Delta$ et $\overrightarrow{MM'}$ a pour coordonnées $\left(\dfrac{y - x}{2}\,;\dfrac{x - y}{2}\right)$ : il est orthogonal à $\Delta$. $f$ est la **projection orthogonale** sur $\Delta$. Elle n'est pas bijective.

---

## 3. Isométries du plan

**Définition.** Une **isométrie** est une application du plan qui conserve les distances : $f(M)f(N) = MN$ pour tous points $M$ et $N$.

**Propriétés.** Une isométrie est une application affine bijective. Elle conserve aussi le produit scalaire, l'orthogonalité, les angles géométriques et les aires, et transforme un cercle en un cercle de même rayon.

**Deux familles.**

| | Déplacement | Antidéplacement |
|---|---|---|
| Angles orientés | conservés | changés en leur opposé |
| Exemples | identité, translation, rotation | réflexion, symétrie glissée |
| Écriture complexe | $z' = az + b$, $\lvert a \rvert = 1$ | $z' = a\bar{z} + b$, $\lvert a \rvert = 1$ |

**Règle de composition** (comme la règle des signes) : la composée de deux déplacements, ou de deux antidéplacements, est un **déplacement** ; la composée d'un déplacement et d'un antidéplacement est un **antidéplacement**.

---

## 4. Composée de deux réflexions

On note $s_\Delta$ la réflexion (symétrie orthogonale) d'axe $\Delta$.

**Axes parallèles.** Si $\Delta_1 \parallel \Delta_2$, alors $s_{\Delta_2} \circ s_{\Delta_1}$ est la **translation** de vecteur $2\overrightarrow{HK}$, où $H$ est un point de $\Delta_1$ et $K$ son projeté orthogonal sur $\Delta_2$.

**Axes sécants.** Si $\Delta_1$ et $\Delta_2$ se coupent en $\Omega$, alors $s_{\Delta_2} \circ s_{\Delta_1}$ est la **rotation** de centre $\Omega$ et d'angle $2(\Delta_1, \Delta_2)$, c'est-à-dire le double de l'angle qui mène de $\Delta_1$ à $\Delta_2$.

![Composée de deux réflexions d'axes sécants : rotation d'angle double](/images/cours/s1-reflexions-secantes.svg)

**Dans l'autre sens (décomposition).** Toute rotation de centre $\Omega$ et d'angle $\theta$ s'écrit $s_{\Delta_2} \circ s_{\Delta_1}$, où l'on choisit **librement** l'un des axes passant par $\Omega$, l'autre étant fixé par $(\Delta_1, \Delta_2) = \dfrac{\theta}{2}$. De même pour une translation, avec deux axes perpendiculaires au vecteur.

C'est l'outil principal pour composer deux rotations : on choisit pour **axe commun** la droite des centres, qui s'élimine.

> **Exemple.** Soit $ABCD$ un carré de sens direct. $s_{(AC)} \circ s_{(AB)}$ est la rotation de centre $A$ et d'angle $2 \times \dfrac{\pi}{4} = \dfrac{\pi}{2}$ : elle transforme $B$ en $D$.

---

## 5. Composer des déplacements

**Composée de deux rotations** d'angles $\theta$ et $\theta'$ :
- si $\theta + \theta' \neq 0\ [2\pi]$, c'est une **rotation d'angle $\theta + \theta'$** ;
- si $\theta + \theta' = 0\ [2\pi]$, c'est une **translation**.

**Composée d'une rotation d'angle $\theta \neq 0\ [2\pi]$ et d'une translation** : c'est une rotation de même angle $\theta$, mais de centre différent.

**Pour trouver le centre :** on cherche le point invariant avec les nombres complexes, ou on décompose en réflexions.

**Déterminer un déplacement.** Si $A \neq B$ et $A'B' = AB$, il existe un **unique déplacement** tel que $A \mapsto A'$ et $B \mapsto B'$. Son angle est $\left(\overrightarrow{AB}, \overrightarrow{A'B'}\right)$. Si cet angle est nul, c'est une translation ; sinon, le centre de la rotation est à l'intersection des médiatrices de $[AA']$ et de $[BB']$.

> **Exemple.** Soient $r$ : $z' = iz$ (rotation de centre $O$ et d'angle $\dfrac{\pi}{2}$) et $t$ : $z' = z + 2$. Alors $t \circ r$ : $z' = iz + 2$. C'est une rotation d'angle $\dfrac{\pi}{2}$, de centre $\omega = \dfrac{2}{1 - i} = 1 + i$.

---

## 6. Antidéplacements et symétrie glissée

**Définition.** Une **symétrie glissée** est la composée d'une réflexion d'axe $\Delta$ et d'une translation de vecteur $\vec{u} \neq \vec{0}$ **parallèle à $\Delta$**. Dans ce cas, les deux applications commutent.

Une symétrie glissée n'a **aucun point invariant**. Le milieu de $[MM']$ est toujours sur l'axe $\Delta$.

**Théorème.** Tout antidéplacement est soit une **réflexion** (s'il a au moins un point invariant), soit une **symétrie glissée** (s'il n'en a pas).

**Méthode.** Pour un antidéplacement $f$, on calcule $f \circ f$ :
- si $f \circ f$ est l'identité, $f$ est une réflexion ;
- sinon, $f \circ f$ est une translation de vecteur $2\vec{u}$ : $f$ est une symétrie glissée de vecteur $\vec{u}$.

![Symétrie glissée : réflexion d'axe Delta suivie d'une translation parallèle à Delta](/images/cours/s1-symetrie-glissee.svg)

---

## 7. Classer une isométrie

| Points invariants | Déplacement | Antidéplacement |
|---|---|---|
| Aucun | translation de vecteur non nul | symétrie glissée |
| Un seul point | rotation d'angle non nul | impossible |
| Une droite | impossible | réflexion |
| Tout le plan | identité | impossible |

**Avec l'écriture complexe** ($|a| = 1$) :
- $z' = z + b$ : translation ;
- $z' = az + b$ avec $a \neq 1$ : rotation d'angle $\arg a$ et de centre $\omega = \dfrac{b}{1 - a}$ ;
- $z' = a\bar{z} + b$ : on calcule $f \circ f$, qui donne $z'' = z + a\bar{b} + b$. Si $a\bar{b} + b = 0$, c'est une réflexion ; sinon, une symétrie glissée de vecteur d'affixe $\dfrac{a\bar{b} + b}{2}$.

> **Exemple.** $f$ : $z' = i\bar{z}$. Ici $b = 0$, donc c'est une réflexion. Son axe est l'ensemble des points invariants : $x + iy = i(x - iy) = y + ix$ donne $y = x$. $f$ est la réflexion d'axe $y = x$.

---

## À retenir

- Affine : conserve le barycentre ; $x' = ax + by + p$, $y' = cx + dy + q$. Déterminée par trois points non alignés.
- Isométrie : conserve les distances. Déplacement $z' = az + b$, antidéplacement $z' = a\bar{z} + b$, avec $|a| = 1$.
- Deux réflexions d'axes parallèles : translation de vecteur $2\overrightarrow{HK}$. D'axes sécants : rotation d'angle double.
- Rotation d'angle $\theta$ suivie d'une rotation d'angle $\theta'$ : rotation d'angle $\theta + \theta'$, ou translation si la somme est nulle modulo $2\pi$.
- Antidéplacement : avec point invariant, réflexion ; sans point invariant, symétrie glissée de vecteur $\vec{u}$ avec $f \circ f = t_{2\vec{u}}$.

---

## Exercices d'application

**Exercice 1.** Soit $f$ l'application du plan définie par $x' = \dfrac{x + 2y - 2}{5}$ et $y' = \dfrac{2x + 4y + 1}{5}$, dans un repère orthonormé.
1. Montrer que l'ensemble des points invariants de $f$ est la droite $\Delta$ d'équation $4x - 2y + 2 = 0$.
2. Montrer que pour tout point $M$, $M'$ est sur $\Delta$ et que $\overrightarrow{MM'}$ est orthogonal à $\Delta$. Quelle est la nature de $f$ ?

**Indices.**

- 1) Résous $x' = x$ et $y' = y$ : les deux équations obtenues doivent être proportionnelles.
- 2) Remplace $x'$ et $y'$ dans l'équation de $\Delta$. Un vecteur directeur de $\Delta$ est $\vec{u}(1\,;2)$ : calcule $\overrightarrow{MM'}\cdot\vec{u}$.

**Exercice 2.** $ABCD$ est un carré de centre $O$, de sens direct. On note $r$ la rotation de centre $A$ et d'angle $\dfrac{\pi}{2}$, et $t$ la translation de vecteur $\overrightarrow{AB}$.
1. Quelle est la nature de $t \circ r$ ? Préciser son angle.
2. Déterminer les images de $A$ et de $B$ par $t \circ r$. En déduire son centre.

**Indices.**

- 1) La composée d'une rotation d'angle non nul et d'une translation est une rotation : quel est son angle ?
- 2) Applique d'abord $r$, puis $t$. Quel point du carré est le centre d'une rotation d'angle $\dfrac{\pi}{2}$ qui envoie $A$ sur $B$ et $B$ sur $C$ ?

**Exercice 3.** $ABC$ est un triangle équilatéral de sens direct. On note $r_A$ et $r_B$ les rotations de centres $A$ et $B$ et d'angle $\dfrac{\pi}{3}$. Déterminer la nature et le centre de $r_B \circ r_A$.

**Indices.**

- Quelle est la somme des angles ? Décompose chaque rotation en deux réflexions, en choisissant la droite $(AB)$ comme axe commun.
- Écris $r_A = s_{(AB)} \circ s_{\Delta}$ et $r_B = s_{\Delta'} \circ s_{(AB)}$. Quels angles font $\Delta$ et $\Delta'$ avec $(AB)$ ? Le centre cherché est leur point d'intersection.

**Exercice 4.** Soit $f$ : $z' = i\bar{z} + 2$.
1. Montrer que $f$ est un antidéplacement et déterminer $f \circ f$.
2. En déduire que $f$ est une symétrie glissée, et préciser son vecteur.
3. Déterminer son axe.

**Indices.**

- 1) Pour $f \circ f$, remplace $\bar{z}$ par le conjugué de $z'$, en faisant attention au conjugué de $i\bar{z} + 2$.
- 3) L'axe est l'ensemble des points $M$ tels que $\overrightarrow{MM'} = \vec{u}$. Pose $z = x + iy$ et sépare la partie réelle et la partie imaginaire.

**Exercice 5.** Dans un repère orthonormé direct, $A(1)$, $B(3)$, $A'(1 + 2i)$ et $B'(1 + 4i)$.
1. Montrer qu'il existe un unique déplacement $d$ tel que $d(A) = A'$ et $d(B) = B'$. Déterminer son écriture complexe, puis sa nature et ses éléments.
2. Déterminer l'antidéplacement $g$ tel que $g(A) = A'$ et $g(B) = B'$. Est-ce une réflexion ?

**Indices.**

- 1) Compare $AB$ et $A'B'$. Cherche ensuite $a$ et $b$ tels que $z' = az + b$ convienne pour les deux points.
- 2) Cherche $z' = a\bar{z} + b$, puis calcule $a\bar{b} + b$ pour savoir s'il s'agit d'une réflexion.

### Corrigés

**Exercice 1.**
1. $x' = x$ donne $x + 2y - 2 = 5x$, soit $4x - 2y + 2 = 0$. $y' = y$ donne $2x + 4y + 1 = 5y$, soit $2x - y + 1 = 0$, qui est la même droite.
2. $4x' - 2y' + 2 = \dfrac{4x + 8y - 8 - 4x - 8y - 2 + 10}{5} = 0$ : $M' \in \Delta$. $\overrightarrow{MM'}$ a pour coordonnées $\left(\dfrac{-4x + 2y - 2}{5}\,;\dfrac{2x - y + 1}{5}\right)$, et avec $\vec{u}(1\,;2)$ : $\overrightarrow{MM'}\cdot\vec{u} = \dfrac{-4x + 2y - 2 + 4x - 2y + 2}{5} = 0$. $f$ est la projection orthogonale sur $\Delta$.

**Exercice 2.**
1. C'est une rotation d'angle $\dfrac{\pi}{2}$.
2. $r(A) = A$ et $t(A) = B$, donc $A \mapsto B$. $r(B) = D$ et $t(D) = C$, donc $B \mapsto C$. La rotation de centre $O$ et d'angle $\dfrac{\pi}{2}$ envoie aussi $A$ sur $B$ et $B$ sur $C$. Un déplacement est déterminé par deux points et leurs images : $t \circ r$ est la rotation de centre $O$ et d'angle $\dfrac{\pi}{2}$.

**Exercice 3.** La somme des angles est $\dfrac{2\pi}{3} \neq 0\ [2\pi]$ : c'est une rotation d'angle $\dfrac{2\pi}{3}$. On écrit $r_A = s_{(AB)} \circ s_{\Delta}$ avec $\Delta$ passant par $A$ et $(\Delta, (AB)) = \dfrac{\pi}{6}$, et $r_B = s_{\Delta'} \circ s_{(AB)}$ avec $\Delta'$ passant par $B$ et $((AB), \Delta') = \dfrac{\pi}{6}$. Donc $r_B \circ r_A = s_{\Delta'} \circ s_{\Delta}$ : le centre est l'intersection $I$ de $\Delta$ et $\Delta'$. Le triangle $IAB$ est isocèle, avec des angles à la base de $\dfrac{\pi}{6}$, du côté opposé à $C$ : $I$ est le centre du triangle équilatéral construit sur $[AB]$ à l'extérieur de $ABC$.

**Exercice 4.**
1. $|i| = 1$ et l'écriture contient $\bar{z}$ : c'est un antidéplacement. $z'' = i\,\overline{(i\bar{z} + 2)} + 2 = i(-iz + 2) + 2 = z + 2 + 2i$ : $f \circ f$ est la translation de vecteur d'affixe $2 + 2i$.
2. $f \circ f$ n'est pas l'identité, donc $f$ est une symétrie glissée, de vecteur $\vec{u}$ d'affixe $1 + i$.
3. $z' = z + 1 + i$ s'écrit $i(x - iy) + 2 = x + iy + 1 + i$, soit $y + 2 = x + 1$ et $x = y + 1$. L'axe est la droite d'équation $y = x - 1$, bien dirigée par $\vec{u}(1\,;1)$.

**Exercice 5.**
1. $AB = 2 = A'B'$ et $A \neq B$ : $d$ existe et est unique. $a = \dfrac{z_{B'} - z_{A'}}{z_B - z_A} = \dfrac{2i}{2} = i$ et $b = 1 + 2i - i = 1 + i$. $d$ : $z' = iz + 1 + i$. C'est la rotation d'angle $\dfrac{\pi}{2}$ et de centre $\omega = \dfrac{1 + i}{1 - i} = i$.
2. $a(3 - 1) = 2i$ donne $a = i$, puis $b = 1 + i$. $g$ : $z' = i\bar{z} + 1 + i$. $a\bar{b} + b = i(1 - i) + 1 + i = 2 + 2i \neq 0$ : $g$ est une symétrie glissée, pas une réflexion.
