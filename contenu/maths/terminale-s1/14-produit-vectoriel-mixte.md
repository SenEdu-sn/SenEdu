---
titre: Produit vectoriel et produit mixte
slug: ts1-maths-produit-vectoriel-mixte-cours
genre: fiche_cours
acces: gratuit
statut: publiee
mode: generee_ia_relue
niveau: terminale
serie: s1
matiere: maths
chapitre: produit-vectoriel-mixte
duree_minutes: 60
validateur: Omar Nguer
valide_le: 2026-12-26
sources: Programme officiel de mathématiques, Terminales S1 et S3 (2006), publié par l'Office du Bac
---

# Produit vectoriel et produit mixte

Le produit vectoriel fabrique, à partir de deux vecteurs de l'espace, un troisième vecteur **orthogonal aux deux premiers**. C'est l'outil idéal pour trouver un vecteur normal, écrire l'équation d'un plan, calculer une aire ou une distance. Le produit mixte donne les volumes. On les retrouve en physique, avec la force de Laplace et la force magnétique.

**À la fin du chapitre, tu dois savoir :**

- reconnaître un repère orthonormé direct ;
- calculer un produit vectoriel, géométriquement et avec les coordonnées ;
- calculer l'aire d'un triangle ou d'un parallélogramme ;
- trouver l'équation cartésienne d'un plan ;
- calculer la distance d'un point à une droite ou à un plan, et entre deux droites ;
- calculer un produit mixte et le volume d'un tétraèdre ;
- déterminer un ensemble de points défini par un produit vectoriel.

---

## 1. Orientation de l'espace

Un repère orthonormé $(O\,;\vec{i}, \vec{j}, \vec{k})$ est **direct** s'il respecte la règle de la main droite : pouce selon $\vec{i}$, index selon $\vec{j}$, le majeur donne $\vec{k}$. Sinon, il est **indirect**.

**Autre règle (le tire-bouchon) :** si on tourne de $\vec{i}$ vers $\vec{j}$, un tire-bouchon avance dans le sens de $\vec{k}$.

- Si on **échange deux vecteurs**, un repère direct devient indirect.
- Si on fait une **permutation circulaire** ($\vec{i} \to \vec{j} \to \vec{k} \to \vec{i}$), il reste direct : $(\vec{j}, \vec{k}, \vec{i})$ et $(\vec{k}, \vec{i}, \vec{j})$ sont directs.

---

## 2. Définition du produit vectoriel

Soient $\vec{u}$ et $\vec{v}$ deux vecteurs de l'espace orienté. Le **produit vectoriel** de $\vec{u}$ par $\vec{v}$, noté $\vec{u} \wedge \vec{v}$, est le vecteur défini ainsi :
- si $\vec{u}$ et $\vec{v}$ sont **colinéaires**, $\vec{u} \wedge \vec{v} = \vec{0}$ ;
- sinon, $\vec{u} \wedge \vec{v}$ est :
  - **orthogonal** à $\vec{u}$ et à $\vec{v}$ ;
  - de sens tel que $(\vec{u}, \vec{v}, \vec{u} \wedge \vec{v})$ soit direct ;
  - de norme $\lVert\vec{u} \wedge \vec{v}\rVert = \lVert\vec{u}\rVert \times \lVert\vec{v}\rVert \times \sin(\vec{u}, \vec{v})$, où l'angle géométrique est entre $0$ et $\pi$.

![Produit vectoriel de deux vecteurs : vecteur orthogonal au plan, de norme égale à l'aire du parallélogramme](/images/cours/s1-produit-vectoriel.svg)

Dans un repère orthonormé direct : $\vec{i} \wedge \vec{j} = \vec{k}$, $\vec{j} \wedge \vec{k} = \vec{i}$ et $\vec{k} \wedge \vec{i} = \vec{j}$.

---

## 3. Propriétés et expression analytique

**Propriétés.**
- **Antisymétrie :** $\vec{v} \wedge \vec{u} = -\,\vec{u} \wedge \vec{v}$. L'ordre compte !
- **Linéarité :** $\vec{u} \wedge (\vec{v} + \vec{w}) = \vec{u} \wedge \vec{v} + \vec{u} \wedge \vec{w}$ et $(k\vec{u}) \wedge \vec{v} = k(\vec{u} \wedge \vec{v})$.
- **Colinéarité :** $\vec{u} \wedge \vec{v} = \vec{0}$ si et seulement si $\vec{u}$ et $\vec{v}$ sont colinéaires.

**Avec les coordonnées.** Dans une base orthonormée directe, si $\vec{u}(x\,;y\,;z)$ et $\vec{v}(x'\,;y'\,;z')$ :
$$
\vec{u} \wedge \vec{v} \begin{pmatrix} yz' - zy' \\ zx' - xz' \\ xy' - yx' \end{pmatrix}
$$

**Vérifie toujours ton résultat** : son produit scalaire avec $\vec{u}$ et avec $\vec{v}$ doit être nul.

> **Exemple.** $\vec{u}(1\,;2\,;0)$ et $\vec{v}(3\,;1\,;1)$. Les coordonnées de $\vec{u} \wedge \vec{v}$ sont $2 \times 1 - 0 \times 1 = 2$ ; $0 \times 3 - 1 \times 1 = -1$ ; $1 \times 1 - 2 \times 3 = -5$. Vérification : $(2\,;-1\,;-5)\cdot(1\,;2\,;0) = 0$ et $(2\,;-1\,;-5)\cdot(3\,;1\,;1) = 6 - 1 - 5 = 0$.

---

## 4. Aires et alignement

**Aire du parallélogramme** $ABCD$ : $\left\lVert\overrightarrow{AB} \wedge \overrightarrow{AD}\right\rVert$.

**Aire du triangle** $ABC$ : $\dfrac{1}{2}\left\lVert\overrightarrow{AB} \wedge \overrightarrow{AC}\right\rVert$.

**Alignement.** $A$, $B$, $C$ sont alignés si et seulement si $\overrightarrow{AB} \wedge \overrightarrow{AC} = \vec{0}$.

> **Exemple.** $A(1\,;0\,;0)$, $B(0\,;1\,;0)$, $C(0\,;0\,;1)$. $\overrightarrow{AB}(-1\,;1\,;0)$ et $\overrightarrow{AC}(-1\,;0\,;1)$, donc $\overrightarrow{AB} \wedge \overrightarrow{AC}$ a pour coordonnées $(1\,;1\,;1)$. L'aire du triangle est $\dfrac{\sqrt{3}}{2}$.

---

## 5. Équation d'un plan

Un vecteur $\vec{n}$ non nul est **normal** à un plan $P$ s'il est orthogonal à $P$. Le plan qui passe par $A$ et de vecteur normal $\vec{n}(a\,;b\,;c)$ est l'ensemble des points $M$ tels que $\overrightarrow{AM}\cdot\vec{n} = 0$. Son équation est de la forme :
$$
ax + by + cz + d = 0
$$

**Méthode pour le plan $(ABC)$ :** si $A$, $B$, $C$ ne sont pas alignés, $\vec{n} = \overrightarrow{AB} \wedge \overrightarrow{AC}$ est un vecteur normal. On lit $a$, $b$, $c$, puis on trouve $d$ avec les coordonnées de $A$.

**Droite d'intersection de deux plans.** Si $P$ et $P'$ sont sécants, de vecteurs normaux $\vec{n}$ et $\vec{n'}$, leur droite d'intersection est dirigée par $\vec{n} \wedge \vec{n'}$.

> **Exemple (suite).** $\vec{n}(1\,;1\,;1)$ : l'équation est $x + y + z + d = 0$, et $A(1\,;0\,;0)$ donne $d = -1$. Le plan $(ABC)$ a pour équation $x + y + z - 1 = 0$, et $B$ et $C$ la vérifient.

---

## 6. Distances

**D'un point à un plan.** Si $P$ a pour équation $ax + by + cz + d = 0$ dans un repère orthonormé :
$$
d(M, P) = \frac{|ax_M + by_M + cz_M + d|}{\sqrt{a^2 + b^2 + c^2}}
$$

**D'un point à une droite.** Si $\Delta$ passe par $A$ et est dirigée par $\vec{u}$ :
$$
d(M, \Delta) = \frac{\left\lVert\overrightarrow{AM} \wedge \vec{u}\right\rVert}{\lVert\vec{u}\rVert}
$$

*Pourquoi ?* $\left\lVert\overrightarrow{AM} \wedge \vec{u}\right\rVert$ est l'aire du parallélogramme construit sur $\overrightarrow{AM}$ et $\vec{u}$. Sa base est $\lVert\vec{u}\rVert$ et sa hauteur est la distance cherchée.

> **Exemple.** Distance de $M(1\,;2\,;3)$ à l'axe $(O\,;\vec{k})$ : $\overrightarrow{OM} \wedge \vec{k}$ a pour coordonnées $(2\,;-1\,;0)$, de norme $\sqrt{5}$. La distance est $\sqrt{5}$.

---

## 7. Produit mixte et volumes

**Définition.** Le **produit mixte** de trois vecteurs est le réel $[\vec{u}, \vec{v}, \vec{w}] = (\vec{u} \wedge \vec{v})\cdot\vec{w}$.

**Propriétés.**
- Il ne change pas par permutation circulaire : $[\vec{u}, \vec{v}, \vec{w}] = [\vec{v}, \vec{w}, \vec{u}] = [\vec{w}, \vec{u}, \vec{v}]$. Il change de signe si on échange deux vecteurs.
- **Coplanarité :** $\vec{u}$, $\vec{v}$, $\vec{w}$ sont coplanaires si et seulement si $[\vec{u}, \vec{v}, \vec{w}] = 0$. Donc $A$, $B$, $C$, $D$ sont coplanaires si et seulement si $\left[\overrightarrow{AB}, \overrightarrow{AC}, \overrightarrow{AD}\right] = 0$.

**Volumes.**
- Parallélépipède construit sur $\vec{u}$, $\vec{v}$, $\vec{w}$ : $V = \big|[\vec{u}, \vec{v}, \vec{w}]\big|$.
- Tétraèdre $ABCD$ : $V = \dfrac{1}{6}\left|\left[\overrightarrow{AB}, \overrightarrow{AC}, \overrightarrow{AD}\right]\right|$.

**Distance entre deux droites non coplanaires.** $\Delta_1$ passe par $A$ et est dirigée par $\vec{u}$ ; $\Delta_2$ passe par $B$ et est dirigée par $\vec{v}$ :
$$
d(\Delta_1, \Delta_2) = \frac{\left|\left[\vec{u}, \vec{v}, \overrightarrow{AB}\right]\right|}{\lVert\vec{u} \wedge \vec{v}\rVert}
$$

> **Exemple (suite).** Avec $O$, $A$, $B$, $C$ : $\left[\overrightarrow{OA}, \overrightarrow{OB}, \overrightarrow{OC}\right] = (\vec{i} \wedge \vec{j})\cdot\vec{k} = 1$, donc le volume du tétraèdre $OABC$ est $\dfrac{1}{6}$.

---

## 8. Ensembles de points

Soient $A$ et $B$ deux points distincts.

| Condition | Ensemble des points $M$ |
|---|---|
| $\overrightarrow{AM} \wedge \overrightarrow{AB} = \vec{0}$ | la droite $(AB)$ |
| $\left\lVert\overrightarrow{AM} \wedge \overrightarrow{AB}\right\rVert = k$, avec $k > 0$ | le cylindre d'axe $(AB)$ et de rayon $\dfrac{k}{AB}$ |
| $\overrightarrow{AM} \wedge \vec{u} = \vec{v}$, avec $\vec{u} \cdot \vec{v} = 0$ et $\vec{u} \neq \vec{0}$ | une droite dirigée par $\vec{u}$ |

**Méthode.** On regroupe avec la linéarité pour se ramener à $\overrightarrow{AM} \wedge \vec{u} = \vec{0}$, qui signifie que $\overrightarrow{AM}$ et $\vec{u}$ sont colinéaires.

> **Exemple.** Cherchons les points $M$ tels que $\overrightarrow{MA} \wedge \overrightarrow{MB} = \vec{0}$. Les vecteurs $\overrightarrow{MA}$ et $\overrightarrow{MB}$ sont colinéaires, donc $M$, $A$, $B$ sont alignés : c'est la droite $(AB)$.

---

## À retenir

- $\vec{u} \wedge \vec{v}$ est orthogonal à $\vec{u}$ et à $\vec{v}$, de norme $\lVert\vec{u}\rVert\,\lVert\vec{v}\rVert\sin(\vec{u}, \vec{v})$, et $\vec{v} \wedge \vec{u} = -\,\vec{u} \wedge \vec{v}$.
- Coordonnées : $(yz' - zy'\,;zx' - xz'\,;xy' - yx')$. On vérifie avec deux produits scalaires.
- Aire du triangle : $\dfrac{1}{2}\left\lVert\overrightarrow{AB} \wedge \overrightarrow{AC}\right\rVert$. Vecteur normal à $(ABC)$ : $\overrightarrow{AB} \wedge \overrightarrow{AC}$.
- Distance de $M$ à la droite $(A\,;\vec{u})$ : $\dfrac{\left\lVert\overrightarrow{AM} \wedge \vec{u}\right\rVert}{\lVert\vec{u}\rVert}$.
- Produit mixte : $(\vec{u} \wedge \vec{v})\cdot\vec{w}$, nul si les vecteurs sont coplanaires. Tétraèdre : $\dfrac{1}{6}\left|\left[\overrightarrow{AB}, \overrightarrow{AC}, \overrightarrow{AD}\right]\right|$.

---

## Exercices d'application

L'espace est muni d'un repère orthonormé direct.

**Exercice 1.** On donne $A(1\,;2\,;0)$, $B(0\,;1\,;1)$, $C(2\,;0\,;1)$ et $D(3\,;1\,;4)$.
1. Calculer $\overrightarrow{AB} \wedge \overrightarrow{AC}$, puis l'aire du triangle $ABC$.
2. Déterminer une équation du plan $(ABC)$.
3. Calculer le volume du tétraèdre $ABCD$ et la distance de $D$ au plan $(ABC)$. Vérifier la cohérence des résultats.

**Indices.**

- 1) Calcule d'abord les coordonnées des vecteurs, et vérifie ton produit vectoriel avec deux produits scalaires. 2) Le vecteur trouvé est normal au plan.
- 3) $V = \dfrac{1}{6}\left|\left(\overrightarrow{AB} \wedge \overrightarrow{AC}\right)\cdot\overrightarrow{AD}\right|$. Pour vérifier, utilise $V = \dfrac{1}{3} \times \text{aire de la base} \times \text{hauteur}$.

**Exercice 2.** $ABCDEFGH$ est un cube d'arête $1$, avec le repère $\left(A\,;\overrightarrow{AB}, \overrightarrow{AD}, \overrightarrow{AE}\right)$. Calculer la distance du point $B$ à la diagonale $(AG)$.

**Indices.**

- Donne les coordonnées de $B$ et de $G$ dans ce repère.
- Utilise la formule de la distance d'un point à une droite, avec $\vec{u} = \overrightarrow{AG}$.

**Exercice 3.** Soit $\Delta_1$ la droite passant par $A(1\,;0\,;0)$ et dirigée par $\vec{u}(1\,;1\,;0)$, et $\Delta_2$ la droite passant par $B(0\,;0\,;2)$ et dirigée par $\vec{v}(0\,;1\,;1)$.
1. Montrer que $\Delta_1$ et $\Delta_2$ ne sont pas coplanaires.
2. Calculer leur distance.

**Indices.**

- 1) Calcule le produit mixte $\left[\vec{u}, \vec{v}, \overrightarrow{AB}\right]$ : que se passerait-il si les droites étaient dans un même plan ?
- 2) Tu as déjà tout calculé : il reste la norme de $\vec{u} \wedge \vec{v}$.

**Exercice 4.** Soit $ABC$ un triangle avec $AB = 4$. Déterminer l'ensemble des points $M$ de l'espace tels que :
1. $\overrightarrow{MA} \wedge \overrightarrow{MB} = \overrightarrow{MA} \wedge \overrightarrow{MC}$ ;
2. $\left\lVert\overrightarrow{MA} \wedge \overrightarrow{MB}\right\rVert = 12$.

**Indices.**

- 1) Passe tout d'un côté et utilise la linéarité : que vaut $\overrightarrow{MB} - \overrightarrow{MC}$ ?
- 2) Montre que $\overrightarrow{MA} \wedge \overrightarrow{MB} = \overrightarrow{MA} \wedge \overrightarrow{AB}$, puis fais apparaître la distance de $M$ à $(AB)$.

**Exercice 5.** Soit $ABC$ un triangle.
1. Montrer que $\overrightarrow{AB} \wedge \overrightarrow{AC} = \overrightarrow{BC} \wedge \overrightarrow{BA} = \overrightarrow{CA} \wedge \overrightarrow{CB}$.
2. En déduire, avec $a = BC$, $b = CA$ et $c = AB$, que $\dfrac{a}{\sin\widehat{A}} = \dfrac{b}{\sin\widehat{B}} = \dfrac{c}{\sin\widehat{C}}$.

**Indices.**

- 1) Écris $\overrightarrow{AC} = \overrightarrow{AB} + \overrightarrow{BC}$ et utilise $\overrightarrow{AB} \wedge \overrightarrow{AB} = \vec{0}$.
- 2) Prends les normes des trois produits vectoriels, puis divise par $abc$.

### Corrigés

**Exercice 1.**
1. $\overrightarrow{AB}(-1\,;-1\,;1)$ et $\overrightarrow{AC}(1\,;-2\,;1)$. $\overrightarrow{AB} \wedge \overrightarrow{AC}$ a pour coordonnées $(1\,;2\,;3)$. L'aire est $\dfrac{\sqrt{1 + 4 + 9}}{2} = \dfrac{\sqrt{14}}{2}$.
2. $x + 2y + 3z + d = 0$, et $A$ donne $1 + 4 + d = 0$, donc $d = -5$. Le plan a pour équation $x + 2y + 3z - 5 = 0$.
3. $\overrightarrow{AD}(2\,;-1\,;4)$. Le produit mixte vaut $2 - 2 + 12 = 12$, donc $V = 2$. $d(D, (ABC)) = \dfrac{|3 + 2 + 12 - 5|}{\sqrt{14}} = \dfrac{12}{\sqrt{14}}$. Vérification : $\dfrac{1}{3} \times \dfrac{\sqrt{14}}{2} \times \dfrac{12}{\sqrt{14}} = 2$.

**Exercice 2.** $B(1\,;0\,;0)$ et $G(1\,;1\,;1)$. $\overrightarrow{AB} \wedge \overrightarrow{AG}$ a pour coordonnées $(0\,;-1\,;1)$, de norme $\sqrt{2}$, et $AG = \sqrt{3}$. La distance est $\dfrac{\sqrt{2}}{\sqrt{3}} = \dfrac{\sqrt{6}}{3}$.

**Exercice 3.**
1. $\vec{u} \wedge \vec{v}$ a pour coordonnées $(1\,;-1\,;1)$ et $\overrightarrow{AB}(-1\,;0\,;2)$. Le produit mixte vaut $-1 + 0 + 2 = 1 \neq 0$ : les droites ne sont pas coplanaires.
2. $\lVert\vec{u} \wedge \vec{v}\rVert = \sqrt{3}$, donc la distance est $\dfrac{1}{\sqrt{3}} = \dfrac{\sqrt{3}}{3}$.

**Exercice 4.**
1. $\overrightarrow{MA} \wedge \left(\overrightarrow{MB} - \overrightarrow{MC}\right) = \vec{0}$, soit $\overrightarrow{MA} \wedge \overrightarrow{CB} = \vec{0}$ : $\overrightarrow{MA}$ et $\overrightarrow{CB}$ sont colinéaires. C'est la droite passant par $A$ et parallèle à $(BC)$.
2. $\overrightarrow{MA} \wedge \overrightarrow{MB} = \overrightarrow{MA} \wedge \left(\overrightarrow{MA} + \overrightarrow{AB}\right) = \overrightarrow{MA} \wedge \overrightarrow{AB}$. Sa norme est $AB \times d(M, (AB)) = 4\,d(M, (AB))$. La condition donne $d(M, (AB)) = 3$ : c'est le cylindre d'axe $(AB)$ et de rayon $3$.

**Exercice 5.**
1. $\overrightarrow{AB} \wedge \overrightarrow{AC} = \overrightarrow{AB} \wedge \left(\overrightarrow{AB} + \overrightarrow{BC}\right) = \overrightarrow{AB} \wedge \overrightarrow{BC} = \overrightarrow{BC} \wedge \overrightarrow{BA}$ (deux changements de signe). On montre la deuxième égalité de la même façon.
2. Les normes sont $bc\sin\widehat{A} = ca\sin\widehat{B} = ab\sin\widehat{C}$. On divise par $abc$ : $\dfrac{\sin\widehat{A}}{a} = \dfrac{\sin\widehat{B}}{b} = \dfrac{\sin\widehat{C}}{c}$, puis on prend les inverses.
