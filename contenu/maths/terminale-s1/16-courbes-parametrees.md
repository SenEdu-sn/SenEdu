---
titre: Courbes paramétrées
slug: ts1-maths-courbes-parametrees-cours
genre: fiche_cours
acces: gratuit
statut: publiee
mode: generee_ia_relue
niveau: terminale
serie: s1
matiere: maths
chapitre: courbes-parametrees
duree_minutes: 45
validateur: Omar Nguer
valide_le: 2026-12-26
sources: Programme officiel de mathématiques, Terminales S1 et S3 (2006), publié par l'Office du Bac
---

# Courbes paramétrées

La trajectoire d'un point mobile n'est pas toujours la courbe d'une fonction : un cercle, par exemple, a deux points de même abscisse. On décrit alors la position par deux fonctions du temps, $x(t)$ et $y(t)$. Ce chapitre donne la méthode pour étudier et tracer ces courbes, et fait le lien avec la vitesse et l'accélération en physique.

**À la fin du chapitre, tu dois savoir :**

- étudier les variations de $x(t)$ et $y(t)$ dans un même tableau ;
- réduire le domaine d'étude grâce à la périodicité et aux symétries ;
- calculer le vecteur dérivé et trouver la tangente en un point ;
- interpréter le vecteur vitesse et le vecteur accélération ;
- tracer une courbe paramétrée ;
- trouver une équation cartésienne en éliminant le paramètre.

---

## 1. Définition

Le plan est muni d'un repère $(O\,;\vec{i}, \vec{j})$. Soient $x$ et $y$ deux fonctions définies sur un intervalle $I$. L'ensemble des points $M(t)$ tels que :
$$
\overrightarrow{OM}(t) = x(t)\,\vec{i} + y(t)\,\vec{j}, \qquad t \in I
$$
est une **courbe paramétrée**. Le système $\begin{cases} x = x(t) \\ y = y(t) \end{cases}$ est une **représentation paramétrique** de la courbe, et $t$ est le **paramètre** (souvent le temps ou un angle).

**Éliminer le paramètre.** On trouve parfois une équation cartésienne en exprimant $t$ en fonction de $x$, ou avec $\cos^2 t + \sin^2 t = 1$. Il faut alors préciser **quelle partie** de la courbe est décrite.

> **Exemple.** $x = \cos t$ et $y = \cos 2t$, avec $t \in \mathbb{R}$. Comme $\cos 2t = 2\cos^2 t - 1$, on a $y = 2x^2 - 1$. Mais $x = \cos t$ reste entre $-1$ et $1$ : la courbe est seulement l'**arc** de parabole avec $-1 \leq x \leq 1$.

---

## 2. Vecteur dérivé et tangente

Si $x$ et $y$ sont dérivables en $t_0$, le **vecteur dérivé** en $t_0$ est :
$$
\vec{V}(t_0) = x'(t_0)\,\vec{i} + y'(t_0)\,\vec{j}
$$

**Théorème.** Si $\vec{V}(t_0) \neq \vec{0}$, la courbe admet au point $M(t_0)$ une **tangente dirigée par $\vec{V}(t_0)$**.

- Si $x'(t_0) = 0$ et $y'(t_0) \neq 0$ : tangente **verticale**.
- Si $y'(t_0) = 0$ et $x'(t_0) \neq 0$ : tangente **horizontale**.
- Si $x'(t_0) \neq 0$ : le coefficient directeur est $\dfrac{y'(t_0)}{x'(t_0)}$.

Si $\vec{V}(t_0) = \vec{0}$, le point est **stationnaire** : on ne peut pas conclure directement. L'énoncé donne alors une indication.

> **Exemple.** $x = t^2$, $y = t^3 - t$, au point de paramètre $1$ : $M(1\,;0)$, $x'(1) = 2$ et $y'(1) = 2$. La tangente est dirigée par $\vec{V}(2\,;2)$ : elle a pour équation $y = x - 1$.

---

## 3. Interprétation cinématique

Si $t$ est le temps, la courbe est la **trajectoire** du point $M$.
- $\vec{V}(t) = x'(t)\,\vec{i} + y'(t)\,\vec{j}$ est le **vecteur vitesse**. Il est tangent à la trajectoire.
- $\vec{a}(t) = x''(t)\,\vec{i} + y''(t)\,\vec{j}$ est le **vecteur accélération**.
- La vitesse est la norme : $v(t) = \sqrt{x'(t)^2 + y'(t)^2}$.

Le mouvement est **uniforme** si $v$ est constante. Il est **accéléré** quand $v$ augmente, c'est-à-dire quand $\vec{V}\cdot\vec{a} > 0$, et **retardé** quand $\vec{V}\cdot\vec{a} < 0$.

> **Exemple.** $x = R\cos\omega t$, $y = R\sin\omega t$, avec $R > 0$ et $\omega > 0$. $\vec{V}(-R\omega\sin\omega t\,;R\omega\cos\omega t)$, donc $v = R\omega$ est constante : le mouvement est circulaire uniforme. De plus $\vec{a} = -\omega^2\,\overrightarrow{OM}$ : l'accélération est dirigée vers le centre.

---

## 4. Réduire le domaine d'étude

**Périodicité.** Si $x$ et $y$ ont une période commune $T$, on étudie la courbe sur un intervalle de longueur $T$ : on obtient toute la courbe.

**Symétries.** On calcule $x(-t)$ et $y(-t)$. Si $x$ et $y$ ont une parité, on étudie seulement pour $t \geq 0$, puis on complète :

| $x(-t)$ | $y(-t)$ | Symétrie par rapport à |
|---|---|---|
| $x(t)$ | $-y(t)$ | l'axe des abscisses |
| $-x(t)$ | $y(t)$ | l'axe des ordonnées |
| $-x(t)$ | $-y(t)$ | l'origine $O$ |
| $x(t)$ | $y(t)$ | (la même partie est parcourue deux fois) |

On peut aussi calculer $x(\pi - t)$ et $y(\pi - t)$, ou $x\left(\dfrac{\pi}{2} - t\right)$ et $y\left(\dfrac{\pi}{2} - t\right)$, pour réduire encore.

> **Exemple.** $x = 2\cos t$, $y = \sin 2t$. Période commune : $2\pi$. $x(-t) = x(t)$ et $y(-t) = -y(t)$ : symétrie par rapport à l'axe des abscisses, on étudie sur $[0\,;\pi]$. Puis $x(\pi - t) = -x(t)$ et $y(\pi - t) = -y(t)$ : symétrie par rapport à $O$, on étudie sur $\left[0\,;\dfrac{\pi}{2}\right]$.

---

## 5. Plan d'étude d'une courbe paramétrée

1. **Domaine** de définition, puis réduction (périodicité, symétries).
2. **Dérivées** $x'(t)$ et $y'(t)$, et leur signe.
3. **Tableau de variations conjoint** : une même ligne pour $t$, puis $x'$, $x$, $y$ et $y'$.
4. **Points particuliers** : tangentes horizontales et verticales, intersections avec les axes.
5. **Tracé** : on place les points et leurs tangentes, on relie en suivant les variations, puis on complète par symétrie.

L'étude des branches infinies d'une courbe paramétrée n'est pas au programme.

> **Exemple (suite).** $x = 2\cos t$, $y = \sin 2t$ sur $\left[0\,;\dfrac{\pi}{2}\right]$ : $x' = -2\sin t$ et $y' = 2\cos 2t$.
>
> | $t$ | $0$ | | $\dfrac{\pi}{4}$ | | $\dfrac{\pi}{2}$ |
> |---|---|---|---|---|---|
> | $x'(t)$ | $0$ | $-$ | $-\sqrt{2}$ | $-$ | $-2$ |
> | $x(t)$ | $2$ | $\searrow$ | $\sqrt{2}$ | $\searrow$ | $0$ |
> | $y(t)$ | $0$ | $\nearrow$ | $1$ | $\searrow$ | $0$ |
> | $y'(t)$ | $2$ | $+$ | $0$ | $-$ | $-2$ |
>
> Au point $(2\,;0)$, la tangente est verticale ; au point $\left(\sqrt{2}\,;1\right)$, elle est horizontale ; en $O$, elle est dirigée par $(-2\,;-2)$, donc c'est la droite $y = x$. En complétant par symétrie, on obtient une courbe en forme de $8$ couché.

---

## 6. Deux exemples célèbres : cycloïde et astroïde

**La cycloïde** est la trajectoire d'un point de la roue d'un vélo qui roule sans glisser. Pour une roue de rayon $R$ :
$$
x = R(t - \sin t) \qquad y = R(1 - \cos t)
$$
$x(t + 2\pi) = x(t) + 2\pi R$ et $y(t + 2\pi) = y(t)$ : la courbe se répète, décalée de $2\pi R$. On étudie une seule arche, sur $[0\,;2\pi]$. $x'(t) = R(1 - \cos t) \geq 0$ et $y'(t) = R\sin t$ : le point le plus haut, atteint pour $t = \pi$, est à la hauteur $2R$. Quand le point touche le sol ($t = 0$), le vecteur dérivé est nul : sa vitesse s'annule un instant.

![Une arche de cycloïde, trajectoire d'un point d'une roue qui roule sans glisser](/images/cours/s1-cycloide.svg)

**L'astroïde** a pour représentation, avec $a > 0$ :
$$
x = a\cos^3 t \qquad y = a\sin^3 t
$$
Elle est symétrique par rapport aux deux axes et à la droite $y = x$ : on l'étudie sur $\left[0\,;\dfrac{\pi}{4}\right]$. Elle a quatre points de rebroussement, sur les axes.

![Astroïde et une de ses tangentes](/images/cours/s1-astroide.svg)

---

## À retenir

- Courbe paramétrée : $x = x(t)$, $y = y(t)$. Tangente dirigée par $\vec{V}(x'(t)\,;y'(t))$ s'il n'est pas nul.
- $x' = 0$ (et $y' \neq 0$) : tangente verticale. $y' = 0$ (et $x' \neq 0$) : tangente horizontale.
- On réduit le domaine avec la période et les symétries, puis on dresse un **seul tableau** pour $x$ et $y$.
- Vitesse : $v = \sqrt{x'^2 + y'^2}$. Accélération : $(x''\,;y'')$.
- Pour éliminer $t$ : $\cos^2 t + \sin^2 t = 1$, ou exprimer $t$ avec $x$, en précisant la partie décrite.

---

## Exercices d'application

**Exercice 1.** On considère la courbe $x = t^2$, $y = t^3 - 3t$, avec $t \in \mathbb{R}$.
1. Montrer que la courbe a un axe de symétrie et réduire le domaine d'étude.
2. Dresser le tableau de variations de $x$ et $y$ sur $[0\,;+\infty[$.
3. Déterminer les points où la tangente est horizontale ou verticale.
4. Montrer que la courbe passe deux fois par le point $(3\,;0)$ et déterminer les deux tangentes en ce point.

**Indices.**

- 1) Calcule $x(-t)$ et $y(-t)$, puis regarde le tableau des symétries. 3) Cherche où $x'$ et $y'$ s'annulent.
- 4) Résous $x(t) = 3$ et $y(t) = 0$ : tu trouves deux valeurs de $t$. Calcule le vecteur dérivé pour chacune.

**Exercice 2.** Une échelle $[AB]$ de longueur $3$ glisse, $A$ restant sur l'axe des abscisses et $B$ sur l'axe des ordonnées. On note $\theta$ l'angle tel que $A(3\cos\theta\,;0)$ et $B(0\,;3\sin\theta)$. Soit $M$ le point tel que $\overrightarrow{BM} = \dfrac{1}{3}\overrightarrow{BA}$.
1. Déterminer une représentation paramétrique du lieu de $M$.
2. En donner une équation cartésienne. Quelle courbe reconnaît-on ?

**Indices.**

- 1) Exprime $\overrightarrow{OM} = \overrightarrow{OB} + \dfrac{1}{3}\overrightarrow{BA}$ avec les coordonnées de $A$ et $B$.
- 2) Isole $\cos\theta$ et $\sin\theta$, puis utilise $\cos^2\theta + \sin^2\theta = 1$. La courbe est étudiée au chapitre « Coniques ».

**Exercice 3.** Un point $M$ a pour coordonnées $x = e^t\cos t$ et $y = e^t\sin t$ à l'instant $t$.
1. Calculer les coordonnées du vecteur vitesse, puis la vitesse $v(t)$.
2. Montrer que l'angle géométrique entre $\overrightarrow{OM}$ et $\vec{V}$ est constant.
3. Le mouvement est-il accéléré ou retardé ?

**Indices.**

- 1) Dérive les produits et mets $e^t$ en facteur. Dans le calcul de $v^2$, les termes en $\sin t\cos t$ se simplifient.
- 2) Calcule $\overrightarrow{OM}\cdot\vec{V}$ et divise par le produit des normes pour obtenir le cosinus de l'angle.

**Exercice 4.** On considère l'astroïde $x = \cos^3 t$, $y = \sin^3 t$, et un point $M(t)$ avec $t \in \left]0\,;\dfrac{\pi}{2}\right[$.
1. Déterminer un vecteur directeur simple de la tangente en $M(t)$, puis une équation de cette tangente.
2. Cette tangente coupe les axes en $A$ et $B$. Montrer que la longueur $AB$ ne dépend pas de $t$.

**Indices.**

- 1) Factorise les coordonnées du vecteur dérivé : il est colinéaire à $(-\cos t\,;\sin t)$.
- 1) L'équation se simplifie en utilisant $\cos^2 t + \sin^2 t = 1$. 2) Fais $y = 0$, puis $x = 0$.

**Exercice 5.** Un projectile a pour équations horaires $x = 20t$ et $y = -5t^2 + 15t$ (en mètres, $t$ en secondes, $t \geq 0$).
1. Donner une équation cartésienne de la trajectoire.
2. Déterminer le point le plus haut et la portée (abscisse du point où $y = 0$, avec $t > 0$).
3. Calculer la vitesse au départ et au sommet.

**Indices.**

- 1) Exprime $t$ en fonction de $x$. 2) Au sommet, la tangente est horizontale : quelle coordonnée du vecteur vitesse s'annule ?
- 3) $v = \sqrt{x'^2 + y'^2}$ : calcule les deux coordonnées à chaque instant.

### Corrigés

**Exercice 1.**
1. $x(-t) = x(t)$ et $y(-t) = -y(t)$ : la courbe est symétrique par rapport à l'axe des abscisses. On étudie sur $[0\,;+\infty[$.
2. $x'(t) = 2t \geq 0$ et $y'(t) = 3t^2 - 3 = 3(t - 1)(t + 1)$. $x$ croît de $0$ à $+\infty$ ; $y$ décroît de $0$ à $-2$ sur $[0\,;1]$, puis croît vers $+\infty$.
3. Tangente horizontale pour $t = 1$, au point $(1\,;-2)$, et par symétrie au point $(1\,;2)$. Tangente verticale pour $t = 0$, en $O$ (car $y'(0) = -3 \neq 0$).
4. $t^2 = 3$ et $t(t^2 - 3) = 0$ donnent $t = \sqrt{3}$ ou $t = -\sqrt{3}$. $\vec{V}(\sqrt{3})$ a pour coordonnées $(2\sqrt{3}\,;6)$, de coefficient directeur $\sqrt{3}$ : $y = \sqrt{3}(x - 3)$. L'autre tangente est sa symétrique : $y = -\sqrt{3}(x - 3)$.

**Exercice 2.**
1. $\overrightarrow{OM} = \dfrac{2}{3}\overrightarrow{OB} + \dfrac{1}{3}\overrightarrow{OA}$, donc $x = \cos\theta$ et $y = 2\sin\theta$.
2. $x^2 + \dfrac{y^2}{4} = 1$ : c'est une ellipse de centre $O$ (entière si $\theta$ décrit un intervalle de longueur $2\pi$).

**Exercice 3.**
1. $x' = e^t(\cos t - \sin t)$ et $y' = e^t(\sin t + \cos t)$. $v^2 = e^{2t}\left[(\cos t - \sin t)^2 + (\cos t + \sin t)^2\right] = 2e^{2t}$, donc $v = \sqrt{2}\,e^t$.
2. $\overrightarrow{OM}\cdot\vec{V} = e^{2t}\,A$, avec $A = \cos t(\cos t - \sin t) + \sin t(\sin t + \cos t)$. En développant, $A = \cos^2 t + \sin^2 t = 1$, donc $\overrightarrow{OM}\cdot\vec{V} = e^{2t}$. Avec $OM = e^t$, le cosinus vaut $\dfrac{e^{2t}}{e^t \times \sqrt{2}\,e^t} = \dfrac{\sqrt{2}}{2}$ : l'angle est constant, égal à $\dfrac{\pi}{4}$.
3. $v(t) = \sqrt{2}\,e^t$ est croissante : le mouvement est accéléré.

**Exercice 4.**
1. $x' = -3\cos^2 t\sin t$ et $y' = 3\sin^2 t\cos t$, donc $\vec{V} = 3\sin t\cos t\,(-\cos t\,;\sin t)$. La tangente passe par $M$ et est dirigée par $(-\cos t\,;\sin t)$ : $\sin t\,(x - \cos^3 t) + \cos t\,(y - \sin^3 t) = 0$, soit $x\sin t + y\cos t = \sin t\cos t(\cos^2 t + \sin^2 t) = \sin t\cos t$.
2. $y = 0$ donne $A(\cos t\,;0)$ et $x = 0$ donne $B(0\,;\sin t)$. $AB = \sqrt{\cos^2 t + \sin^2 t} = 1$ : la longueur est constante.

**Exercice 5.**
1. $t = \dfrac{x}{20}$, donc $y = -\dfrac{x^2}{80} + \dfrac{3x}{4}$, avec $x \geq 0$ : c'est un arc de parabole.
2. $y'(t) = -10t + 15 = 0$ pour $t = 1{,}5$ s : le sommet est $(30\,;11{,}25)$. $y = 0$ pour $t = 3$ s : la portée est $60$ m.
3. Au départ, $\vec{V}(20\,;15)$ : $v = 25$ m/s. Au sommet, $\vec{V}(20\,;0)$ : $v = 20$ m/s.
