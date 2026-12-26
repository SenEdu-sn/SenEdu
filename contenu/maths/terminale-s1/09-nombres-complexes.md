---
titre: Nombres complexes
slug: ts1-maths-nombres-complexes-cours
genre: fiche_cours
acces: gratuit
statut: publiee
mode: generee_ia_relue
niveau: terminale
serie: s1
matiere: maths
chapitre: nombres-complexes
duree_minutes: 60
validateur: Omar Nguer
valide_le: 2026-12-26
sources: Programme officiel de mathématiques, Terminales S1 et S3 (2006), publié par l'Office du Bac
---

# Nombres complexes

Les nombres complexes prolongent les réels : on y ajoute un nombre $i$ tel que $i^2 = -1$. En S1, ils servent autant à calculer (équations, sommes, linéarisation) qu'à faire de la géométrie : lieux de points, configurations, transformations du plan. C'est un chapitre présent presque chaque année au bac.

**À la fin du chapitre, tu dois savoir :**

- passer d'une forme à l'autre (algébrique, trigonométrique, exponentielle) ;
- utiliser les formules de Moivre et d'Euler, linéariser, calculer des sommes trigonométriques ;
- transformer $p\cos x + q\sin x$ ;
- résoudre une équation du second degré, ou du troisième degré connaissant une racine ;
- calculer et placer des racines $n$-ièmes ;
- traduire une propriété géométrique et déterminer un ensemble de points.

---

## 1. Forme algébrique et opérations

Tout nombre complexe $z$ s'écrit de façon unique $z = a + ib$, où $a$ et $b$ sont des réels et $i^2 = -1$. C'est la **forme algébrique** de $z$.
- $a$ est la **partie réelle** : $a = \text{Re}(z)$ ;
- $b$ est la **partie imaginaire** : $b = \text{Im}(z)$ ;
- $z$ est réel si $b = 0$, et **imaginaire pur** si $a = 0$.

Deux nombres complexes sont égaux si et seulement si ils ont la même partie réelle et la même partie imaginaire.

On calcule comme avec les réels, en remplaçant $i^2$ par $-1$.

> **Exemple.** $(2 + 3i)(1 - i) = 2 - 2i + 3i - 3i^2 = 2 + i + 3 = 5 + i$.

---

## 2. Conjugué d'un nombre complexe

Le **conjugué** de $z = a + ib$ est $\bar{z} = a - ib$.

**Propriétés :**
$$
\overline{z + z'} = \bar{z} + \bar{z'} \qquad \overline{z\,z'} = \bar{z}\,\bar{z'} \qquad \overline{\left(\frac{z}{z'}\right)} = \frac{\bar{z}}{\bar{z'}} \qquad z\,\bar{z} = a^2 + b^2
$$
- $z$ est réel si et seulement si $\bar{z} = z$ ;
- $z$ est imaginaire pur si et seulement si $\bar{z} = -z$.

**Forme algébrique d'un quotient.** On multiplie le numérateur et le dénominateur par le **conjugué du dénominateur**, ce qui rend le dénominateur réel.

> **Exemple.**
> $$
> \frac{3 + 4i}{1 - 2i} = \frac{(3 + 4i)(1 + 2i)}{(1 - 2i)(1 + 2i)} = \frac{3 + 6i + 4i + 8i^2}{1 + 4} = \frac{-5 + 10i}{5} = -1 + 2i
> $$

---

## 3. Représentation géométrique

Le plan est muni d'un repère orthonormé direct $(O\,;\vec{u}, \vec{v})$. Au nombre complexe $z = a + ib$, on associe le point $M(a\,;b)$ : on dit que $z$ est l'**affixe** de $M$, et que $M$ est l'**image** de $z$. De même, $z$ est l'affixe du vecteur $\overrightarrow{OM}$.

- L'affixe du vecteur $\overrightarrow{AB}$ est $z_B - z_A$.
- L'affixe du milieu de $[AB]$ est $\dfrac{z_A + z_B}{2}$.
- L'affixe du barycentre $G$ des points pondérés $(A, \alpha)$, $(B, \beta)$, $(C, \gamma)$, avec $\alpha + \beta + \gamma \neq 0$, est $z_G = \dfrac{\alpha z_A + \beta z_B + \gamma z_C}{\alpha + \beta + \gamma}$.

Le point d'affixe $\bar{z}$ est le symétrique de $M$ par rapport à l'axe des abscisses.

---

## 4. Module, argument et forme trigonométrique

**Module.** Le module de $z = a + ib$ est le réel positif $|z| = \sqrt{a^2 + b^2} = \sqrt{z\,\bar{z}}$. C'est la distance $OM$. Plus généralement, $AB = |z_B - z_A|$.

**Argument.** Si $z \neq 0$, un **argument** de $z$, noté $\arg z$, est une mesure de l'angle orienté $\left(\vec{u}, \overrightarrow{OM}\right)$. Il est défini à $2\pi$ près.

**Forme trigonométrique.** Si $z \neq 0$, avec $r = |z|$ et $\theta = \arg z$ :
$$
z = r(\cos\theta + i\sin\theta), \qquad \text{avec} \quad \cos\theta = \frac{a}{r} \quad \text{et} \quad \sin\theta = \frac{b}{r}
$$

**Propriétés** (pour $z$ et $z'$ non nuls, $n$ entier) :

| Module | Argument (à $2\pi$ près) |
|---|---|
| $\lvert z\,z' \rvert = \lvert z \rvert\,\lvert z' \rvert$ | $\arg(z\,z') = \arg z + \arg z'$ |
| $\left\lvert \dfrac{z}{z'} \right\rvert = \dfrac{\lvert z \rvert}{\lvert z' \rvert}$ | $\arg\left(\dfrac{z}{z'}\right) = \arg z - \arg z'$ |
| $\lvert z^n \rvert = \lvert z \rvert^n$ | $\arg(z^n) = n\arg z$ |
| $\lvert \bar{z} \rvert = \lvert z \rvert$ | $\arg \bar{z} = -\arg z$ |

> **Exemple.** $z = 1 + i\sqrt{3}$. On a $|z| = \sqrt{1 + 3} = 2$, puis $\cos\theta = \dfrac{1}{2}$ et $\sin\theta = \dfrac{\sqrt{3}}{2}$, donc $\theta = \dfrac{\pi}{3}$. Ainsi $z = 2\left(\cos\dfrac{\pi}{3} + i\sin\dfrac{\pi}{3}\right)$.

**Inégalité triangulaire.** Pour tous nombres complexes $z$ et $z'$ : $|z + z'| \leq |z| + |z'|$. Dans un triangle, un côté est plus court que la somme des deux autres.

---

## 5. Notation exponentielle, formules de Moivre et d'Euler

Pour tout réel $\theta$, on note :
$$
e^{i\theta} = \cos\theta + i\sin\theta
$$
Tout nombre complexe non nul s'écrit donc $z = r\,e^{i\theta}$, avec $r = |z|$ et $\theta = \arg z$ : c'est la **forme exponentielle**. Elle rend les produits, quotients et puissances très simples :
$$
e^{i\theta} \times e^{i\theta'} = e^{i(\theta + \theta')} \qquad \frac{e^{i\theta}}{e^{i\theta'}} = e^{i(\theta - \theta')} \qquad \left(e^{i\theta}\right)^n = e^{in\theta} \qquad \overline{e^{i\theta}} = e^{-i\theta}
$$

**Formule de Moivre.** Pour tout réel $\theta$ et tout entier $n$ :
$$
(\cos\theta + i\sin\theta)^n = \cos(n\theta) + i\sin(n\theta)
$$

**Formules d'Euler.** Pour tout réel $\theta$ :
$$
\cos\theta = \frac{e^{i\theta} + e^{-i\theta}}{2} \qquad\qquad \sin\theta = \frac{e^{i\theta} - e^{-i\theta}}{2i}
$$

> **Exemple 1.** Calculons $(1 + i)^8$. On a $|1 + i| = \sqrt{2}$ et $\arg(1 + i) = \dfrac{\pi}{4}$, donc $1 + i = \sqrt{2}\,e^{i\pi/4}$ et :
> $$
> (1 + i)^8 = \left(\sqrt{2}\right)^8 e^{i \cdot 8\pi/4} = 16\,e^{2i\pi} = 16
> $$
>
> **Exemple 2.** Avec la formule de Moivre pour $n = 2$ : $(\cos\theta + i\sin\theta)^2 = \cos^2\theta - \sin^2\theta + 2i\sin\theta\cos\theta$. En identifiant avec $\cos 2\theta + i\sin 2\theta$, on retrouve $\cos 2\theta = \cos^2\theta - \sin^2\theta$ et $\sin 2\theta = 2\sin\theta\cos\theta$.

---

## 6. Linéarisation

**Linéariser** une expression comme $\cos^3 x$ ou $\sin^2 x\cos x$, c'est l'écrire comme une somme de termes $\cos(kx)$ et $\sin(kx)$, sans puissance. C'est indispensable pour trouver une primitive.

**Méthode :**
1. remplacer chaque $\cos$ et $\sin$ par sa formule d'Euler ;
2. développer (binôme de Newton, triangle de Pascal) ;
3. regrouper les termes $e^{ikx}$ et $e^{-ikx}$ pour reconnaître $2\cos(kx)$ ou $2i\sin(kx)$.

> **Exemple.** Linéarisons $\cos^3 x$ :
> $$
> \cos^3 x = \left(\frac{e^{ix} + e^{-ix}}{2}\right)^3 = \frac{e^{3ix} + 3e^{ix} + 3e^{-ix} + e^{-3ix}}{8} = \frac{2\cos 3x + 6\cos x}{8}
> $$
> Donc $\cos^3 x = \dfrac{1}{4}\cos 3x + \dfrac{3}{4}\cos x$, et une primitive de $\cos^3 x$ est $\dfrac{1}{12}\sin 3x + \dfrac{3}{4}\sin x$.

À connaître aussi : $\cos^2 x = \dfrac{1 + \cos 2x}{2}$ et $\sin^2 x = \dfrac{1 - \cos 2x}{2}$.

---

## 7. Transformer p cos x + q sin x

Soient $p$ et $q$ deux réels non tous les deux nuls. On considère le nombre complexe $p + iq = r\,e^{i\varphi}$, avec $r = \sqrt{p^2 + q^2}$. Alors :
$$
p\cos x + q\sin x = r\cos(x - \varphi)
$$

*Pourquoi ?* $p = r\cos\varphi$ et $q = r\sin\varphi$, donc $p\cos x + q\sin x = r(\cos\varphi\cos x + \sin\varphi\sin x) = r\cos(x - \varphi)$.

Cette écriture donne tout de suite le maximum ($r$) et le minimum ($-r$) de l'expression, et permet de résoudre $p\cos x + q\sin x = c$.

> **Exemple.** Résolvons $\cos x + \sqrt{3}\sin x = 1$. On a $1 + i\sqrt{3} = 2e^{i\pi/3}$, donc l'équation s'écrit $2\cos\left(x - \dfrac{\pi}{3}\right) = 1$, soit $\cos\left(x - \dfrac{\pi}{3}\right) = \cos\dfrac{\pi}{3}$. Donc $x = \dfrac{2\pi}{3} + 2k\pi$ ou $x = 2k\pi$, avec $k \in \mathbb{Z}$.

---

## 8. Sommes et factorisation par l'angle moitié

**Somme géométrique.** Pour $z \neq 1$ : $1 + z + z^2 + \dots + z^n = \dfrac{1 - z^{n+1}}{1 - z}$.

**Factorisation par l'angle moitié.** Pour tout réel $\theta$ :
$$
1 + e^{i\theta} = 2\cos\frac{\theta}{2}\,e^{i\theta/2} \qquad\qquad 1 - e^{i\theta} = -2i\sin\frac{\theta}{2}\,e^{i\theta/2}
$$

*Pourquoi ?* On met $e^{i\theta/2}$ en facteur : $1 + e^{i\theta} = e^{i\theta/2}\left(e^{-i\theta/2} + e^{i\theta/2}\right)$, puis on utilise une formule d'Euler.

> **Exemple.** Module et argument de $1 + e^{i\pi/3}$ : $1 + e^{i\pi/3} = 2\cos\dfrac{\pi}{6}\,e^{i\pi/6} = \sqrt{3}\,e^{i\pi/6}$.

---

## 9. Équations du second degré dans ℂ

On résout $az^2 + bz + c = 0$ (avec $a \neq 0$) en calculant $\Delta = b^2 - 4ac$.

**Coefficients réels.**
- $\Delta > 0$ : deux solutions réelles $\dfrac{-b \pm \sqrt{\Delta}}{2a}$ ;
- $\Delta = 0$ : une solution double $-\dfrac{b}{2a}$ ;
- $\Delta < 0$ : deux solutions complexes conjuguées $\dfrac{-b \pm i\sqrt{-\Delta}}{2a}$.

**Coefficients complexes.** On cherche un nombre complexe $\delta = x + iy$ tel que $\delta^2 = \Delta$, puis les solutions sont $\dfrac{-b \pm \delta}{2a}$. Pour trouver $\delta$, on résout le système :
$$
x^2 - y^2 = \text{Re}(\Delta) \qquad 2xy = \text{Im}(\Delta) \qquad x^2 + y^2 = |\Delta|
$$
(la troisième équation vient de $|\delta|^2 = |\Delta|$).

> **Exemple 1.** $z^2 - 2z + 5 = 0$ : $\Delta = 4 - 20 = -16$, donc $z = \dfrac{2 \pm 4i}{2}$, soit $z = 1 + 2i$ ou $z = 1 - 2i$.
>
> **Exemple 2.** $z^2 - (3 + i)z + 4 + 3i = 0$.
> - $\Delta = (3 + i)^2 - 4(4 + 3i) = 8 + 6i - 16 - 12i = -8 - 6i$, et $|\Delta| = \sqrt{64 + 36} = 10$.
> - Système : $x^2 - y^2 = -8$, $x^2 + y^2 = 10$ et $2xy = -6$. On trouve $x^2 = 1$, $y^2 = 9$, avec $x$ et $y$ de signes contraires : $\delta = 1 - 3i$.
> - Solutions : $z = \dfrac{3 + i + (1 - 3i)}{2} = 2 - i$ et $z = \dfrac{3 + i - (1 - 3i)}{2} = 1 + 2i$.

**Polynôme de degré 3.** Si on connaît une racine $z_0$ d'un polynôme $P$ de degré $3$ (souvent donnée ou à vérifier), on factorise $P(z) = (z - z_0)(az^2 + bz + c)$ par identification des coefficients, puis on résout l'équation du second degré.

---

## 10. Racines n-ièmes

Soit $n$ un entier, $n \geq 2$, et $Z = R\,e^{i\alpha}$ un nombre complexe non nul. L'équation $z^n = Z$ a exactement $n$ solutions, appelées **racines $n$-ièmes** de $Z$ :
$$
z_k = R^{\frac{1}{n}}\,e^{i\frac{\alpha + 2k\pi}{n}}, \qquad k = 0, 1, \dots, n - 1
$$
Leurs images sont les sommets d'un **polygone régulier** à $n$ côtés, inscrit dans le cercle de centre $O$ et de rayon $R^{\frac{1}{n}}$.

**Racines $n$-ièmes de l'unité** ($Z = 1$) : $e^{\frac{2ik\pi}{n}}$ pour $k = 0, \dots, n - 1$. Leur somme est nulle. Pour $n = 3$, on note $j = e^{\frac{2i\pi}{3}}$ : les racines cubiques de l'unité sont $1$, $j$ et $j^2$, et $1 + j + j^2 = 0$.

> **Exemple.** Résolvons $z^3 = 8i$. On a $8i = 8\,e^{i\pi/2}$, donc $z_k = 2\,e^{i\left(\frac{\pi}{6} + \frac{2k\pi}{3}\right)}$ :
> - $z_0 = 2\,e^{i\pi/6} = \sqrt{3} + i$ ;
> - $z_1 = 2\,e^{5i\pi/6} = -\sqrt{3} + i$ ;
> - $z_2 = 2\,e^{3i\pi/2} = -2i$.

---

## 11. Nombres complexes et géométrie

Soient $A$, $B$, $C$, $D$ des points d'affixes $z_A$, $z_B$, $z_C$, $z_D$, avec $A \neq B$ et $C \neq D$.

| Propriété géométrique | Traduction complexe |
|---|---|
| Distance $AB$ | $\lvert z_B - z_A \rvert$ |
| Angle orienté $\left(\overrightarrow{AB}, \overrightarrow{CD}\right)$ | $\arg\left(\dfrac{z_D - z_C}{z_B - z_A}\right)$ |
| $A$, $B$, $C$ alignés | $\dfrac{z_C - z_A}{z_B - z_A}$ est réel |
| $(AB) \perp (AC)$ | $\dfrac{z_C - z_A}{z_B - z_A}$ est imaginaire pur |
| $ABC$ rectangle isocèle en $A$ | $\dfrac{z_C - z_A}{z_B - z_A} = i$ ou $-i$ |
| $ABC$ équilatéral | $\dfrac{z_C - z_A}{z_B - z_A} = e^{i\pi/3}$ ou $e^{-i\pi/3}$ |
| $M$ sur le cercle de centre $\Omega$ et de rayon $R$ | $\lvert z - z_\Omega \rvert = R$ |
| $M$ sur la médiatrice de $[AB]$ | $\lvert z - z_A \rvert = \lvert z - z_B \rvert$ |

**Méthode pour la nature d'un triangle $ABC$ :** on calcule le quotient $\dfrac{z_C - z_A}{z_B - z_A}$. Son module compare les longueurs $AC$ et $AB$, et son argument donne l'angle en $A$.

> **Exemple.** Soient $A$, $B$, $C$ d'affixes $1 + i$, $3 + 2i$ et $3i$.
> $$
> \frac{z_C - z_A}{z_B - z_A} = \frac{-1 + 2i}{2 + i} = \frac{(-1 + 2i)(2 - i)}{5} = \frac{-2 + i + 4i + 2}{5} = i
> $$
> Le module vaut $1$ (donc $AC = AB$) et l'argument vaut $\dfrac{\pi}{2}$ : le triangle $ABC$ est rectangle isocèle en $A$.

---

## 12. Ensembles de points

Soit $M$ un point d'affixe $z$. Pour trouver l'ensemble des points $M$ qui vérifient une condition, il y a deux méthodes.

**Méthode géométrique.** On interprète les modules comme des distances et les arguments comme des angles.

| Condition (avec $A \neq B$) | Ensemble des points $M$ |
|---|---|
| $\lvert z - z_A \rvert = R$ | cercle de centre $A$ et de rayon $R$ |
| $\lvert z - z_A \rvert = \lvert z - z_B \rvert$ | médiatrice de $[AB]$ |
| $\dfrac{z - z_A}{z - z_B}$ réel | droite $(AB)$ privée de $B$ |
| $\dfrac{z - z_A}{z - z_B}$ imaginaire pur | cercle de diamètre $[AB]$ privé de $B$ |

**Méthode analytique.** On pose $z = x + iy$ et on obtient une équation entre $x$ et $y$.

> **Exemple.** Cherchons les points $M$ tels que $|z - 3| = 2|z|$. Avec $z = x + iy$ : $(x - 3)^2 + y^2 = 4(x^2 + y^2)$, soit $3x^2 + 3y^2 + 6x - 9 = 0$, ou encore $x^2 + y^2 + 2x - 3 = 0$, c'est-à-dire $(x + 1)^2 + y^2 = 4$. C'est le cercle de centre $\Omega(-1)$ et de rayon $2$.

---

## À retenir

- $z = a + ib$, $\bar{z} = a - ib$, $z\bar{z} = a^2 + b^2 = |z|^2$. Pour un quotient : on multiplie par le conjugué du dénominateur.
- $z = r(\cos\theta + i\sin\theta) = r\,e^{i\theta}$, avec $\cos\theta = \dfrac{a}{r}$ et $\sin\theta = \dfrac{b}{r}$.
- Module d'un produit = produit des modules ; argument d'un produit = somme des arguments.
- Moivre : $(\cos\theta + i\sin\theta)^n = \cos n\theta + i\sin n\theta$. Euler : $\cos\theta = \dfrac{e^{i\theta} + e^{-i\theta}}{2}$, $\sin\theta = \dfrac{e^{i\theta} - e^{-i\theta}}{2i}$.
- Second degré : si $\Delta < 0$ (coefficients réels), $z = \dfrac{-b \pm i\sqrt{-\Delta}}{2a}$. Si les coefficients sont complexes, on cherche $\delta$ avec $\delta^2 = \Delta$.
- Racines $n$-ièmes de $R\,e^{i\alpha}$ : $R^{1/n}e^{i(\alpha + 2k\pi)/n}$, pour $k = 0, \dots, n - 1$.
- Géométrie : tout passe par le quotient $\dfrac{z_C - z_A}{z_B - z_A}$.
- $p\cos x + q\sin x = r\cos(x - \varphi)$ avec $p + iq = r\,e^{i\varphi}$.
- $1 + e^{i\theta} = 2\cos\dfrac{\theta}{2}\,e^{i\theta/2}$ : pour factoriser, on sort l'**angle moitié**.
- Ensembles de points : interprétation géométrique d'abord, $z = x + iy$ sinon.

---

## Exercices d'application

**Exercice 1.** Soit $P(z) = z^3 - 4iz^2 - 6z + 4i$.
1. Montrer que l'équation $P(z) = 0$ admet une solution imaginaire pure, que l'on déterminera.
2. Résoudre $P(z) = 0$ dans $\mathbb{C}$.
3. Montrer que les points dont les affixes sont les solutions forment un triangle rectangle isocèle.

**Indices.**

- 1) Remplace $z$ par $iy$, avec $y$ réel, et simplifie par $i$. Cherche une solution entière évidente de l'équation obtenue.
- 2) Mets $z - 2i$ en facteur : $P(z) = (z - 2i)(z^2 + bz + c)$. 3) Calcule $\dfrac{z_C - z_A}{z_B - z_A}$, où $A$ est le point d'affixe $2i$.

**Exercice 2.**
1. Linéariser $\cos^4 x$.
2. En déduire $\displaystyle \int_0^{\pi/2} \cos^4 x\,dx$.

**Indices.**

- 1) Écris $\cos x = \dfrac{e^{ix} + e^{-ix}}{2}$ et développe à la puissance $4$ : les coefficients sont $1$, $4$, $6$, $4$, $1$.
- 2) Regroupe les termes deux à deux pour retrouver des cosinus, puis intègre terme à terme.

**Exercice 3.** Soit $x$ un réel qui n'est pas un multiple de $2\pi$, et $S_n = 1 + \cos x + \cos 2x + \dots + \cos nx$.
1. Montrer que $S_n$ est la partie réelle de $\displaystyle \sum_{k=0}^{n} e^{ikx}$.
2. En déduire que $S_n = \dfrac{\sin\frac{(n + 1)x}{2}}{\sin\frac{x}{2}}\,\cos\dfrac{nx}{2}$.

**Indices.**

- 1) Quelle est la partie réelle de $e^{ikx}$ ? 2) C'est une somme géométrique de raison $e^{ix}$.
- 2) Factorise $1 - e^{i(n + 1)x}$ et $1 - e^{ix}$ par l'angle moitié, puis simplifie le quotient et prends la partie réelle.

**Exercice 4.** On pose $\omega = e^{2i\pi/5}$.
1. Montrer que $1 + \omega + \omega^2 + \omega^3 + \omega^4 = 0$.
2. On pose $u = \omega + \omega^4$. Montrer que $u = 2\cos\dfrac{2\pi}{5}$ et que $u^2 + u - 1 = 0$.
3. En déduire la valeur exacte de $\cos\dfrac{2\pi}{5}$.

**Indices.**

- 1) Que vaut $\omega^5$ ? Utilise la somme d'une suite géométrique. 2) Remarque que $\omega^4 = \omega^{-1} = \bar{\omega}$.
- 2) Développe $(\omega + \omega^4)^2$ en utilisant $\omega^5 = 1$. 3) Quel est le signe de $\cos\dfrac{2\pi}{5}$ ?

**Exercice 5.** Soient $A$ et $B$ les points d'affixes $2i$ et $-2$. À tout point $M$ d'affixe $z \neq -2$, on associe $Z = \dfrac{z - 2i}{z + 2}$. Déterminer l'ensemble des points $M$ tels que :
1. $|Z| = 1$ ;
2. $Z$ soit réel ;
3. $Z$ soit imaginaire pur.

**Indices.**

- Écris $Z = \dfrac{z - z_A}{z - z_B}$ : son module est $\dfrac{MA}{MB}$ et son argument est l'angle $\left(\overrightarrow{MB}, \overrightarrow{MA}\right)$.
- 2) et 3) Pense aussi au cas $Z = 0$. Que peut-on dire des droites $(MA)$ et $(MB)$ dans chaque cas ?

### Corrigés

**Exercice 1.**
1. $P(iy) = -iy^3 + 4iy^2 - 6iy + 4i = -i(y^3 - 4y^2 + 6y - 4)$. $y = 2$ convient : $8 - 16 + 12 - 4 = 0$. Donc $2i$ est solution.
2. $P(z) = (z - 2i)(z^2 - 2iz - 2)$. Pour $z^2 - 2iz - 2 = 0$ : $\Delta = -4 + 8 = 4$, donc $z = \dfrac{2i \pm 2}{2}$, soit $1 + i$ et $-1 + i$. $S = \{2i\,;1 + i\,;-1 + i\}$.
3. Avec $z_A = 2i$, $z_B = 1 + i$ et $z_C = -1 + i$ : $\dfrac{z_C - z_A}{z_B - z_A} = \dfrac{-1 - i}{1 - i} = \dfrac{(-1 - i)(1 + i)}{2} = -i$. Donc $AC = AB$ et l'angle en $A$ est droit : $ABC$ est rectangle isocèle en $A$.

**Exercice 2.**
1. $\cos^4 x = \dfrac{e^{4ix} + 4e^{2ix} + 6 + 4e^{-2ix} + e^{-4ix}}{16} = \dfrac{\cos 4x + 4\cos 2x + 3}{8}$.
2. $\displaystyle \int_0^{\pi/2} \cos^4 x\,dx = \frac{1}{8}\left[\frac{\sin 4x}{4} + 2\sin 2x + 3x\right]_0^{\pi/2} = \frac{3\pi}{16}$.

**Exercice 3.**
1. La partie réelle de $e^{ikx}$ est $\cos kx$, et la partie réelle d'une somme est la somme des parties réelles.
2. $e^{ix} \neq 1$, donc :
$$
\sum_{k=0}^{n} e^{ikx} = \frac{1 - e^{i(n + 1)x}}{1 - e^{ix}} = \frac{-2i\sin\frac{(n + 1)x}{2}\,e^{i(n + 1)x/2}}{-2i\sin\frac{x}{2}\,e^{ix/2}} = \frac{\sin\frac{(n + 1)x}{2}}{\sin\frac{x}{2}}\,e^{inx/2}
$$
On prend la partie réelle et on obtient la formule.

**Exercice 4.**
1. $\omega \neq 1$ et $\omega^5 = e^{2i\pi} = 1$, donc la somme vaut $\dfrac{1 - \omega^5}{1 - \omega} = 0$.
2. $\omega^4 = \dfrac{\omega^5}{\omega} = \dfrac{1}{\omega} = \bar{\omega}$, donc $u = \omega + \bar{\omega} = 2\cos\dfrac{2\pi}{5}$. $u^2 = \omega^2 + 2\omega^5 + \omega^8 = \omega^2 + 2 + \omega^3$. Donc $u^2 + u - 1 = 1 + \omega + \omega^2 + \omega^3 + \omega^4 = 0$.
3. Les solutions de $u^2 + u - 1 = 0$ sont $\dfrac{-1 \pm \sqrt{5}}{2}$. Comme $0 < \dfrac{2\pi}{5} < \dfrac{\pi}{2}$, $u > 0$ : $u = \dfrac{\sqrt{5} - 1}{2}$ et $\cos\dfrac{2\pi}{5} = \dfrac{\sqrt{5} - 1}{4}$.

**Exercice 5.** $|Z| = \dfrac{MA}{MB}$.
1. $|Z| = 1 \iff MA = MB$ : c'est la médiatrice de $[AB]$, c'est-à-dire la droite d'équation $y = -x$.
2. $Z$ est réel si $M = A$ ou si les vecteurs $\overrightarrow{MA}$ et $\overrightarrow{MB}$ sont colinéaires : c'est la droite $(AB)$ privée de $B$.
3. $Z$ est imaginaire pur si $M = A$ ou si $(MA) \perp (MB)$ : c'est le cercle de diamètre $[AB]$ privé de $B$. Son centre a pour affixe $-1 + i$ et son rayon est $\sqrt{2}$.
