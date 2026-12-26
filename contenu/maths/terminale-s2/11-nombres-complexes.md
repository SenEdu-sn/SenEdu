---
titre: Nombres complexes
slug: ts2-maths-nombres-complexes-cours
genre: fiche_cours
acces: gratuit
statut: publiee
mode: generee_ia_relue
niveau: terminale
serie: s2
matiere: maths
chapitre: nombres-complexes
duree_minutes: 40
validateur: Omar Nguer
valide_le: 2026-12-25
sources: Programme officiel de mathématiques, Terminales S2 et S4 (2006)
---

# Nombres complexes

Les nombres complexes prolongent les réels : on y ajoute un nombre $i$ tel que $i^2 = -1$. Grâce à eux, toute équation du second degré a des solutions, et la géométrie plane se ramène à du calcul. Au bac, l'exercice sur les complexes vaut souvent 5 à 6 points : on y résout des équations, on passe d'une écriture à une autre, et on étudie une figure géométrique.

**À la fin du chapitre, tu dois savoir :**

- calculer avec la forme algébrique et le conjugué ;
- passer de la forme algébrique à la forme trigonométrique ou exponentielle, et inversement ;
- utiliser les formules de Moivre et d'Euler, et linéariser ;
- résoudre une équation du second degré dans $\mathbb{C}$ ;
- calculer les racines $n$-ièmes d'un nombre complexe ;
- traduire une propriété géométrique (distance, angle, alignement, configuration) en calcul sur les affixes.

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

## 7. Équations du second degré dans ℂ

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

## 8. Racines n-ièmes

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

## 9. Nombres complexes et géométrie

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

## À retenir

- $z = a + ib$, $\bar{z} = a - ib$, $z\bar{z} = a^2 + b^2 = |z|^2$. Pour un quotient : on multiplie par le conjugué du dénominateur.
- $z = r(\cos\theta + i\sin\theta) = r\,e^{i\theta}$, avec $\cos\theta = \dfrac{a}{r}$ et $\sin\theta = \dfrac{b}{r}$.
- Module d'un produit = produit des modules ; argument d'un produit = somme des arguments.
- Moivre : $(\cos\theta + i\sin\theta)^n = \cos n\theta + i\sin n\theta$. Euler : $\cos\theta = \dfrac{e^{i\theta} + e^{-i\theta}}{2}$, $\sin\theta = \dfrac{e^{i\theta} - e^{-i\theta}}{2i}$.
- Second degré : si $\Delta < 0$ (coefficients réels), $z = \dfrac{-b \pm i\sqrt{-\Delta}}{2a}$. Si les coefficients sont complexes, on cherche $\delta$ avec $\delta^2 = \Delta$.
- Racines $n$-ièmes de $R\,e^{i\alpha}$ : $R^{1/n}e^{i(\alpha + 2k\pi)/n}$, pour $k = 0, \dots, n - 1$.
- Géométrie : tout passe par le quotient $\dfrac{z_C - z_A}{z_B - z_A}$.

---

## Exercices d'application

**Exercice 1.** Écrire sous forme algébrique $(1 + 2i)^2$ et $\dfrac{2 - i}{1 + i}$.

**Indices.**

- Pour le carré, utilise l'identité remarquable et remplace $i^2$ par $-1$.
- Pour le quotient, multiplie le haut et le bas par le conjugué du dénominateur, $1 - i$.

**Exercice 2.** Soit $z = -1 + i$.
1. Écrire $z$ sous forme trigonométrique et sous forme exponentielle.
2. En déduire $z^4$ sous forme algébrique.

**Indices.**

- 1) Calcule $|z| = \sqrt{a^2 + b^2}$, puis cherche l'angle $\theta$ tel que $\cos\theta = \dfrac{a}{|z|}$ et $\sin\theta = \dfrac{b}{|z|}$. Place le point pour choisir le bon quadrant.
- 2) Avec la forme exponentielle, $z^4 = |z|^4\,e^{4i\theta}$. Simplifie ensuite l'angle à $2\pi$ près.

**Exercice 3.** Résoudre dans $\mathbb{C}$ :
1. $z^2 + 2z + 2 = 0$ ;
2. $z^2 - 2iz - 2 = 0$.

**Indices.**

- Calcule $\Delta = b^2 - 4ac$. S'il est négatif, une racine carrée de $\Delta$ dans $\mathbb{C}$ est $i\sqrt{|\Delta|}$.
- 2) Ici $b = -2i$, donc $b^2 = -4$. Attention aux signes dans $-4ac$, puis utilise la formule habituelle.

**Exercice 4.** Linéariser $\sin^2 x \cos x$.

**Indices.**

- Linéariser, c'est faire disparaître les puissances et les produits. Commence par $\sin^2 x = \dfrac{1 - \cos 2x}{2}$.
- Il reste le produit $\cos 2x\cos x$ : écris chaque cosinus avec la formule d'Euler $\cos a = \dfrac{e^{ia} + e^{-ia}}{2}$ et développe.

**Exercice 5.** Soient $A$ et $B$ les points d'affixes $2$ et $1 + i\sqrt{3}$. Montrer que le triangle $OAB$ est équilatéral.

**Indices.**

- Un triangle $OAB$ est équilatéral si $OA = OB$ et si l'angle en $O$ mesure $\dfrac{\pi}{3}$. Un seul quotient d'affixes donne les deux informations.
- Calcule $\dfrac{z_B}{z_A}$, puis son module et son argument. Tu peux aussi calculer les trois longueurs $OA$, $OB$ et $AB$.

### Corrigés

**Exercice 1.** $(1 + 2i)^2 = 1 + 4i + 4i^2 = -3 + 4i$. Et $\dfrac{2 - i}{1 + i} = \dfrac{(2 - i)(1 - i)}{(1 + i)(1 - i)} = \dfrac{2 - 2i - i + i^2}{2} = \dfrac{1 - 3i}{2} = \dfrac{1}{2} - \dfrac{3}{2}i$.

**Exercice 2.**
1. $|z| = \sqrt{2}$, $\cos\theta = -\dfrac{1}{\sqrt{2}}$ et $\sin\theta = \dfrac{1}{\sqrt{2}}$, donc $\theta = \dfrac{3\pi}{4}$. Ainsi $z = \sqrt{2}\left(\cos\dfrac{3\pi}{4} + i\sin\dfrac{3\pi}{4}\right) = \sqrt{2}\,e^{3i\pi/4}$.
2. $z^4 = \left(\sqrt{2}\right)^4 e^{3i\pi} = 4\,e^{i\pi} = -4$.

**Exercice 3.**
1. $\Delta = 4 - 8 = -4$, donc $z = \dfrac{-2 \pm 2i}{2}$ : $z = -1 + i$ ou $z = -1 - i$.
2. $\Delta = (-2i)^2 - 4 \times (-2) = -4 + 8 = 4$, donc $\delta = 2$ et $z = \dfrac{2i \pm 2}{2}$ : $z = 1 + i$ ou $z = -1 + i$.

**Exercice 4.** $\sin^2 x = \dfrac{1 - \cos 2x}{2}$, donc $\sin^2 x\cos x = \dfrac{\cos x}{2} - \dfrac{\cos 2x\cos x}{2}$. Avec les formules d'Euler, $\cos 2x\cos x = \dfrac{\cos 3x + \cos x}{2}$. Finalement :
$$
\sin^2 x\cos x = \frac{\cos x}{2} - \frac{\cos 3x + \cos x}{4} = \frac{1}{4}\cos x - \frac{1}{4}\cos 3x
$$

**Exercice 5.** $\dfrac{z_B - z_O}{z_A - z_O} = \dfrac{1 + i\sqrt{3}}{2} = \dfrac{1}{2} + i\dfrac{\sqrt{3}}{2} = e^{i\pi/3}$. Donc $OB = OA$ et $\left(\overrightarrow{OA}, \overrightarrow{OB}\right) = \dfrac{\pi}{3}$ : le triangle $OAB$ est équilatéral.
