---
titre: Calcul barycentrique et lignes de niveau
slug: ts1-maths-calcul-barycentrique-cours
genre: fiche_cours
acces: gratuit
statut: publiee
mode: generee_ia_relue
niveau: terminale
serie: s1
matiere: maths
chapitre: calcul-barycentrique
duree_minutes: 55
validateur: Omar Nguer
valide_le: 2026-12-26
sources: Programme officiel de mathématiques, Terminales S1 et S3 (2006), publié par l'Office du Bac
---

# Calcul barycentrique et lignes de niveau

Le barycentre permet de remplacer une somme de vecteurs ou de carrés de distances par une expression beaucoup plus simple. En S1, on s'en sert pour déterminer des **lignes de niveau** : ce sont les ensembles de points $M$ pour lesquels une expression garde la même valeur. Le chapitre se termine par les points cocycliques, qui reviennent souvent en géométrie.

**À la fin du chapitre, tu dois savoir :**

- utiliser les propriétés du barycentre (associativité, coordonnées) ;
- réduire $\sum \alpha_i\overrightarrow{MA_i}$ et $\sum \alpha_i MA_i^2$ ;
- déterminer les lignes de niveau de $MA^2 + MB^2$, $MA^2 - MB^2$ et $\dfrac{MA}{MB}$ ;
- déterminer l'ensemble des points $M$ tels que $\left(\overrightarrow{MA}, \overrightarrow{MB}\right) = \theta$, modulo $2\pi$ ou modulo $\pi$ ;
- démontrer que quatre points sont cocycliques.

---

## 1. Rappels sur le barycentre

Soient $(A_1, \alpha_1), \dots, (A_n, \alpha_n)$ des points pondérés dont la somme des coefficients $s = \alpha_1 + \dots + \alpha_n$ n'est **pas nulle**. Leur **barycentre** est l'unique point $G$ tel que :
$$
\alpha_1\overrightarrow{GA_1} + \dots + \alpha_n\overrightarrow{GA_n} = \vec{0}
$$

**Propriétés.**
- **Homogénéité :** on peut multiplier tous les coefficients par un même réel non nul.
- **Associativité :** on peut remplacer plusieurs points par leur barycentre partiel, affecté de la somme de leurs coefficients (si elle n'est pas nulle).
- **Deux points :** le barycentre de $(A, \alpha)$ et $(B, \beta)$ est sur la droite $(AB)$, avec $\overrightarrow{AG} = \dfrac{\beta}{\alpha + \beta}\overrightarrow{AB}$.
- **Coordonnées :** ce sont les moyennes pondérées des coordonnées. C'est aussi vrai pour les affixes.

> **Exemple.** Soit $G$ le barycentre de $(A, 1)$, $(B, 1)$, $(C, 2)$, et $I$ le milieu de $[AB]$. Par associativité, $G$ est le barycentre de $(I, 2)$ et $(C, 2)$ : c'est le milieu de $[IC]$.

---

## 2. Réduire une somme de vecteurs

On considère la fonction $\vec{f}(M) = \alpha_1\overrightarrow{MA_1} + \dots + \alpha_n\overrightarrow{MA_n}$ et $s = \alpha_1 + \dots + \alpha_n$.

| Cas | Forme réduite |
|---|---|
| $s \neq 0$ | $\vec{f}(M) = s\,\overrightarrow{MG}$, où $G$ est le barycentre |
| $s = 0$ | $\vec{f}(M)$ est un **vecteur constant** : il ne dépend pas de $M$ |

*Pourquoi ?* On introduit un point $O$ avec la relation de Chasles : $\vec{f}(M) = s\,\overrightarrow{MO} + \vec{f}(O)$. Si $s \neq 0$, on choisit $O = G$, et $\vec{f}(G) = \vec{0}$. Si $s = 0$, il reste $\vec{f}(M) = \vec{f}(O)$.

**Dans le cas $s = 0$**, on calcule le vecteur constant en prenant pour $M$ l'un des points donnés.

> **Exemple.** Soit $ABC$ un triangle. Cherchons les points $M$ tels que $\left\lVert\overrightarrow{MA} + \overrightarrow{MB} + \overrightarrow{MC}\right\rVert = \left\lVert 2\overrightarrow{MA} - \overrightarrow{MB} - \overrightarrow{MC}\right\rVert$.
> - À gauche, $s = 3$ : la somme vaut $3\overrightarrow{MG}$, avec $G$ le centre de gravité.
> - À droite, $s = 0$ : le vecteur est constant. En prenant $M = A$, il vaut $-\overrightarrow{AB} - \overrightarrow{AC} = -2\overrightarrow{AI}$, avec $I$ le milieu de $[BC]$.
> - La condition devient $3MG = 2AI$. Comme $AG = \dfrac{2}{3}AI$, on obtient $MG = AG$ : c'est le cercle de centre $G$ qui passe par $A$.

---

## 3. Réduire une somme de carrés de distances

On considère $\varphi(M) = \alpha_1 MA_1^2 + \dots + \alpha_n MA_n^2$ et $s = \alpha_1 + \dots + \alpha_n$.

**Si $s \neq 0$**, avec $G$ le barycentre :
$$
\varphi(M) = s\,MG^2 + \varphi(G)
$$

*Pourquoi ?* On écrit $MA_i^2 = \left(\overrightarrow{MG} + \overrightarrow{GA_i}\right)^2 = MG^2 + 2\overrightarrow{MG}\cdot\overrightarrow{GA_i} + GA_i^2$, on multiplie par $\alpha_i$ et on additionne. Le terme du milieu vaut $2\overrightarrow{MG}\cdot\sum\alpha_i\overrightarrow{GA_i} = 0$.

L'ensemble des points $M$ tels que $\varphi(M) = k$ s'obtient avec $MG^2 = \dfrac{k - \varphi(G)}{s}$ : c'est un **cercle de centre $G$** si le second membre est positif, le point $G$ s'il est nul, et l'ensemble vide s'il est négatif.

**Si $s = 0$**, $\varphi(M) = \varphi(O) + 2\overrightarrow{MO}\cdot\vec{u}$, où $\vec{u} = \sum\alpha_i\overrightarrow{OA_i}$ est constant. Si $\vec{u} \neq \vec{0}$, les lignes de niveau sont des **droites perpendiculaires à $\vec{u}$**.

> **Exemple.** $A$ et $B$ sont deux points avec $AB = 4$, et $I$ est le milieu de $[AB]$. Alors $MA^2 + MB^2 = 2MI^2 + IA^2 + IB^2 = 2MI^2 + 8$. L'ensemble des points $M$ tels que $MA^2 + MB^2 = 26$ est donné par $MI^2 = 9$ : c'est le cercle de centre $I$ et de rayon $3$.

---

## 4. Lignes de niveau usuelles avec deux points

Soient $A$ et $B$ deux points distincts, et $I$ le milieu de $[AB]$.

| Expression | Transformation | Ensemble des points $M$ |
|---|---|---|
| $\overrightarrow{AB}\cdot\overrightarrow{AM} = k$ | $\overrightarrow{AB}\cdot\overrightarrow{AH}$, $H$ projeté de $M$ sur $(AB)$ | droite perpendiculaire à $(AB)$ |
| $\overrightarrow{MA}\cdot\overrightarrow{MB} = k$ | $MI^2 - \dfrac{AB^2}{4}$ | cercle de centre $I$, point ou vide |
| $MA^2 + MB^2 = k$ | $2MI^2 + \dfrac{AB^2}{2}$ | cercle de centre $I$, point ou vide |
| $MA^2 - MB^2 = k$ | $2\overrightarrow{IM}\cdot\overrightarrow{AB}$ | droite perpendiculaire à $(AB)$ |

**Rapport de distances.** Soit $k > 0$, $k \neq 1$. $\dfrac{MA}{MB} = k$ équivaut à $MA^2 - k^2MB^2 = 0$. L'ensemble est le **cercle de diamètre $[JK]$**, où $J$ est le barycentre de $(A, 1)$ et $(B, k)$, et $K$ celui de $(A, 1)$ et $(B, -k)$. Si $k = 1$, c'est la médiatrice de $[AB]$.

*Pourquoi ?* $MA^2 - k^2MB^2 = \left(\overrightarrow{MA} + k\overrightarrow{MB}\right)\cdot\left(\overrightarrow{MA} - k\overrightarrow{MB}\right) = (1 + k)\overrightarrow{MJ}\cdot(1 - k)\overrightarrow{MK}$. Le produit scalaire est nul quand l'angle $\widehat{JMK}$ est droit.

![Ensemble des points M tels que MA = 2MB : cercle de diamètre JK](/images/cours/s1-rapport-distances.svg)

---

## 5. Lignes de niveau de l'angle (MA, MB)

Soient $A$ et $B$ deux points distincts et $\theta$ un réel. On cherche les points $M$, distincts de $A$ et $B$, d'où l'on voit $[AB]$ sous un angle donné.

**Modulo $\pi$ : $\left(\overrightarrow{MA}, \overrightarrow{MB}\right) = \theta\ [\pi]$.**
- Si $\theta = 0\ [\pi]$ : la droite $(AB)$ privée de $A$ et $B$.
- Sinon : un **cercle passant par $A$ et $B$**, privé de $A$ et $B$.

**Modulo $2\pi$ : $\left(\overrightarrow{MA}, \overrightarrow{MB}\right) = \theta\ [2\pi]$.** On ne garde qu'une partie de l'ensemble précédent :
- $\theta = \pi\ [2\pi]$ : le segment $[AB]$ privé de $A$ et $B$ ;
- $\theta = 0\ [2\pi]$ : la droite $(AB)$ privée du segment $[AB]$ ;
- sinon : un **arc de cercle** d'extrémités $A$ et $B$, appelé **arc capable**.

**Construction du cercle.** Soit $(AT)$ la droite telle que $\left(\overrightarrow{AT}, \overrightarrow{AB}\right) = \theta\ [\pi]$ : elle est tangente au cercle en $A$. Le centre est à l'intersection de la médiatrice de $[AB]$ et de la perpendiculaire à $(AT)$ en $A$.

![Arc capable : tous les points M de l'arc voient le segment AB sous le même angle](/images/cours/s1-arc-capable.svg)

> **Exemple.** L'ensemble des points $M$ tels que $\left(\overrightarrow{MA}, \overrightarrow{MB}\right) = \dfrac{\pi}{2}\ [\pi]$ est le cercle de diamètre $[AB]$, privé de $A$ et $B$. Modulo $2\pi$, on n'obtient qu'un demi-cercle.

---

## 6. Points cocycliques

Des points sont **cocycliques** s'ils sont sur un même cercle.

**Théorème.** Soient $A$, $B$, $C$, $D$ quatre points distincts tels que $A$, $B$, $C$ ne soient pas alignés. $A$, $B$, $C$, $D$ sont cocycliques si et seulement si :
$$
\left(\overrightarrow{CA}, \overrightarrow{CB}\right) = \left(\overrightarrow{DA}, \overrightarrow{DB}\right)\ [\pi]
$$
Si les deux angles sont égaux à $0$ modulo $\pi$, les quatre points sont alignés.

**Avec les complexes.** Si $A$, $B$, $C$, $D$ ne sont pas alignés, ils sont cocycliques si et seulement si $\dfrac{z_B - z_C}{z_A - z_C} \times \dfrac{z_A - z_D}{z_B - z_D}$ est un **réel**.

**Autres moyens.** On peut aussi montrer que les quatre points sont à la même distance d'un point $\Omega$, ou que deux triangles rectangles ont la même hypoténuse (elle est alors un diamètre).

> **Exemple.** $A(1)$, $B(i)$, $C(-1)$, $D\left(\dfrac{3 + 4i}{5}\right)$ : tous ces nombres ont pour module $1$, donc les points sont sur le cercle de centre $O$ et de rayon $1$.

---

## À retenir

- $s \neq 0$ : $\sum\alpha_i\overrightarrow{MA_i} = s\,\overrightarrow{MG}$. $s = 0$ : le vecteur est constant.
- $s \neq 0$ : $\sum\alpha_i MA_i^2 = s\,MG^2 + \sum\alpha_i GA_i^2$. On obtient un cercle, un point ou l'ensemble vide.
- $MA^2 - MB^2 = 2\overrightarrow{IM}\cdot\overrightarrow{AB}$ : droite perpendiculaire à $(AB)$.
- $\dfrac{MA}{MB} = k$ avec $k \neq 1$ : cercle de diamètre $[JK]$, où $J$ et $K$ sont les barycentres de $(A, 1)$, $(B, \pm k)$.
- Angle constant modulo $\pi$ : cercle passant par $A$ et $B$. Modulo $2\pi$ : un seul arc.
- Cocycliques : $\left(\overrightarrow{CA}, \overrightarrow{CB}\right) = \left(\overrightarrow{DA}, \overrightarrow{DB}\right)\ [\pi]$, non nul.

---

## Exercices d'application

**Exercice 1.** $ABC$ est un triangle équilatéral de côté $6$ et de centre de gravité $G$.
1. Calculer $GA^2 + GB^2 + GC^2$.
2. Déterminer l'ensemble des points $M$ tels que $MA^2 + MB^2 + MC^2 = 63$.

**Indices.**

- 1) Dans un triangle équilatéral de côté $a$, la hauteur mesure $\dfrac{a\sqrt{3}}{2}$, et $G$ est aux deux tiers de chaque médiane.
- 2) Réduis l'expression avec le point $G$ : elle s'écrit $3MG^2 + \dots$

**Exercice 2.** $A$ et $B$ sont deux points tels que $AB = 6$.
1. Déterminer l'ensemble des points $M$ tels que $MA^2 - MB^2 = 12$.
2. Déterminer l'ensemble des points $M$ tels que $MA = 2MB$.

**Indices.**

- 1) Avec $I$ milieu de $[AB]$, montre que $MA^2 - MB^2 = 2\overrightarrow{IM}\cdot\overrightarrow{AB}$, puis projette $M$ sur $(AB)$.
- 2) Place les barycentres $J$ de $(A, 1)$, $(B, 2)$ et $K$ de $(A, 1)$, $(B, -2)$. Quel est l'ensemble des points d'où l'on voit $[JK]$ sous un angle droit ?

**Exercice 3.** $ABC$ est un triangle rectangle en $C$. On note $D$ le barycentre de $(A, 1)$, $(B, 1)$, $(C, -1)$.
1. Montrer que $ACBD$ est un rectangle.
2. Montrer que $DA^2 + DB^2 - DC^2 = 0$.
3. En déduire l'ensemble des points $M$ tels que $MA^2 + MB^2 - MC^2 = 4$.

**Indices.**

- 1) Écris $\overrightarrow{DA} + \overrightarrow{DB} - \overrightarrow{DC} = \vec{0}$ et transforme pour obtenir l'égalité de deux vecteurs.
- 2) Dans un rectangle, les diagonales ont la même longueur : utilise le théorème de Pythagore. 3) Réduis avec le point $D$ : quelle est la somme des coefficients ?

**Exercice 4.** Soient $A$ et $B$ deux points tels que $AB = 4$. Déterminer et construire l'ensemble des points $M$ tels que $\left(\overrightarrow{MA}, \overrightarrow{MB}\right) = \dfrac{\pi}{4}\ [\pi]$. Préciser son rayon.

**Indices.**

- L'ensemble est un cercle passant par $A$ et $B$. Rappelle-toi qu'un angle au centre est le double de l'angle inscrit qui intercepte le même arc.
- Si $\Omega$ est le centre, que vaut l'angle $\widehat{A\Omega B}$ ? Quelle est la nature du triangle $\Omega AB$ ?

**Exercice 5.** $ABC$ est un triangle dont les trois angles sont aigus. $E$ est le pied de la hauteur issue de $B$, $F$ le pied de la hauteur issue de $C$, et $H$ l'orthocentre.
1. Montrer que $B$, $C$, $E$, $F$ sont cocycliques, puis que $A$, $E$, $H$, $F$ le sont aussi.
2. En déduire que $\left((EF), (EA)\right) = \left((BA), (BC)\right)\ [\pi]$.

**Indices.**

- 1) Repère les angles droits : deux triangles rectangles qui ont la même hypoténuse sont inscrits dans le même cercle.
- 2) Écris l'égalité d'angles donnée par la cocyclicité de $B$, $C$, $E$, $F$, vus depuis $E$ et depuis $B$. Remplace ensuite $(EC)$ par $(EA)$ : pourquoi est-ce la même droite ?

### Corrigés

**Exercice 1.**
1. $GA = \dfrac{2}{3} \times \dfrac{6\sqrt{3}}{2} = 2\sqrt{3}$, donc $GA^2 = 12$ et la somme vaut $36$.
2. $MA^2 + MB^2 + MC^2 = 3MG^2 + 36 = 63$ donne $MG^2 = 9$ : c'est le cercle de centre $G$ et de rayon $3$.

**Exercice 2.**
1. $MA^2 - MB^2 = \left(\overrightarrow{MA} - \overrightarrow{MB}\right)\cdot\left(\overrightarrow{MA} + \overrightarrow{MB}\right) = \overrightarrow{BA}\cdot 2\overrightarrow{MI} = 2\overrightarrow{IM}\cdot\overrightarrow{AB}$. Avec $H$ le projeté de $M$ sur $(AB)$ : $2\,\overline{IH} \times 6 = 12$, donc $\overline{IH} = 1$. C'est la perpendiculaire à $(AB)$ passant par le point $H$ de $[IB]$ tel que $IH = 1$.
2. $\overrightarrow{AJ} = \dfrac{2}{3}\overrightarrow{AB}$, donc $AJ = 4$ ; $\overrightarrow{AK} = \dfrac{-2}{1 - 2}\overrightarrow{AB} = 2\overrightarrow{AB}$, donc $AK = 12$. L'ensemble est le cercle de diamètre $[JK]$, de rayon $4$. Son centre est sur la demi-droite $[AB)$, à la distance $8$ de $A$.

**Exercice 3.**
1. $\overrightarrow{DA} = \overrightarrow{DC} - \overrightarrow{DB} = \overrightarrow{BC}$ : $ACBD$ est un parallélogramme, et son angle en $C$ est droit. C'est un rectangle.
2. $DA = BC$, $DB = AC$ et $DC = AB$ (diagonales). $DA^2 + DB^2 - DC^2 = BC^2 + AC^2 - AB^2 = 0$, d'après Pythagore.
3. La somme des coefficients est $1$, donc $MA^2 + MB^2 - MC^2 = MD^2 + 0$. La condition devient $MD = 2$ : c'est le cercle de centre $D$ et de rayon $2$.

**Exercice 4.** C'est un cercle passant par $A$ et $B$, privé de $A$ et $B$. L'angle au centre vaut $2 \times \dfrac{\pi}{4} = \dfrac{\pi}{2}$ : le triangle $\Omega AB$ est rectangle isocèle en $\Omega$, avec $\left(\overrightarrow{\Omega A}, \overrightarrow{\Omega B}\right) = \dfrac{\pi}{2}$. Donc $AB = R\sqrt{2}$ et $R = \dfrac{4}{\sqrt{2}} = 2\sqrt{2}$. On construit $\Omega$ comme le sommet du triangle rectangle isocèle de base $[AB]$, du côté où cet angle est direct.

**Exercice 5.**
1. $BEC$ est rectangle en $E$ et $BFC$ est rectangle en $F$ : $E$ et $F$ sont sur le cercle de diamètre $[BC]$. De même, $AEH$ est rectangle en $E$ et $AFH$ en $F$ : $E$ et $F$ sont sur le cercle de diamètre $[AH]$.
2. $B$, $C$, $E$, $F$ sont cocycliques, donc $\left((EF), (EC)\right) = \left((BF), (BC)\right)\ [\pi]$. Or $(EC) = (EA)$ et $(BF) = (BA)$, donc $\left((EF), (EA)\right) = \left((BA), (BC)\right)\ [\pi]$.
