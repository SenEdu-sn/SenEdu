---
titre: Similitudes planes directes
slug: ts2-maths-similitudes-planes-cours
genre: fiche_cours
acces: gratuit
statut: publiee
mode: generee_ia_relue
niveau: terminale
serie: s2
matiere: maths
chapitre: similitudes-planes
duree_minutes: 25
validateur: Omar Nguer
valide_le: 2026-12-25
sources: Programme officiel de mathématiques, Terminales S2 et S4 (2006)
---

# Similitudes planes directes

Une similitude directe est une transformation du plan qui **agrandit ou réduit** les figures, et les fait **tourner**, sans les déformer : elle conserve les formes et les angles. Grâce aux nombres complexes, toutes ces transformations s'écrivent $z' = az + b$, et l'on peut trouver leurs éléments caractéristiques par un simple calcul. Ce chapitre prolonge directement « Nombres complexes ».

**À la fin du chapitre, tu dois savoir :**

- écrire en complexes une translation, une homothétie et une rotation ;
- reconnaître une similitude directe à son écriture $z' = az + b$ ;
- déterminer son centre, son rapport et son angle ;
- utiliser ses propriétés (distances, angles, images de figures) ;
- composer deux similitudes et trouver la réciproque ;
- déterminer la similitude qui transforme deux points donnés en deux autres.

---

## 1. Écriture complexe des transformations usuelles

Le plan est muni d'un repère orthonormé direct. On note $z$ l'affixe d'un point $M$ et $z'$ celle de son image $M'$.

| Transformation | Écriture complexe |
|---|---|
| Translation de vecteur $\vec{w}$ d'affixe $b$ | $z' = z + b$ |
| Homothétie de centre $\Omega(\omega)$ et de rapport $k$ (réel non nul) | $z' - \omega = k(z - \omega)$ |
| Rotation de centre $\Omega(\omega)$ et d'angle $\theta$ | $z' - \omega = e^{i\theta}(z - \omega)$ |

> **Exemple.** La rotation de centre $O$ et d'angle $\dfrac{\pi}{2}$ a pour écriture $z' = e^{i\pi/2}z = iz$. L'image du point d'affixe $2 + i$ est le point d'affixe $i(2 + i) = -1 + 2i$.

---

## 2. Définition d'une similitude plane directe

**Définition.** Une **similitude plane directe** est une transformation du plan dont l'écriture complexe est :
$$
z' = az + b, \qquad \text{avec } a \in \mathbb{C}^*,\ b \in \mathbb{C}
$$

Les translations ($a = 1$), les homothéties ($a$ réel non nul) et les rotations ($|a| = 1$) sont des similitudes directes.

---

## 3. Éléments caractéristiques

Soit $s$ la similitude directe d'écriture $z' = az + b$.

**Si $a = 1$**, $s$ est la translation de vecteur d'affixe $b$.

**Si $a \neq 1$**, $s$ a un unique point fixe $\Omega$, appelé **centre**, d'affixe :
$$
\omega = \frac{b}{1 - a}
$$
(on l'obtient en résolvant $\omega = a\omega + b$). La similitude s'écrit alors $z' - \omega = a(z - \omega)$, et ses éléments caractéristiques sont :
- le **centre** $\Omega(\omega)$ ;
- le **rapport** $k = |a|$ ;
- l'**angle** $\theta = \arg a$.

Géométriquement, $s$ est la composée de la rotation de centre $\Omega$ et d'angle $\theta$ et de l'homothétie de centre $\Omega$ et de rapport $k$ (dans n'importe quel ordre). Pour tout point $M \neq \Omega$ d'image $M'$ :
$$
\Omega M' = k\,\Omega M \qquad\qquad \left(\overrightarrow{\Omega M}, \overrightarrow{\Omega M'}\right) = \theta
$$

**Cas particuliers :** si $k = 1$, $s$ est une rotation ; si $\theta = 0$, c'est une homothétie de rapport $k$ ; si $\theta = \pi$, c'est une homothétie de rapport $-k$.

> **Exemple.** Soit $s$ : $z' = (1 + i)z + 2$.
> - $a = 1 + i \neq 1$ : $|a| = \sqrt{2}$ et $\arg a = \dfrac{\pi}{4}$.
> - Centre : $\omega = \dfrac{2}{1 - (1 + i)} = \dfrac{2}{-i} = 2i$.
>
> $s$ est la similitude directe de centre $\Omega(2i)$, de rapport $\sqrt{2}$ et d'angle $\dfrac{\pi}{4}$. Vérification : $(1 + i) \times 2i + 2 = 2i - 2 + 2 = 2i$, donc $\Omega$ est bien fixe.

---

## 4. Propriétés des similitudes directes

Une similitude directe de rapport $k$ :
- **multiplie les distances par $k$** : si $M'$ et $N'$ sont les images de $M$ et $N$, alors $M'N' = k\,MN$ ;
- **conserve les angles orientés** ;
- conserve l'**alignement**, le **parallélisme**, l'**orthogonalité**, les **milieux** et les barycentres ;
- transforme une droite en une droite, un segment en un segment, et un cercle de centre $I$ et de rayon $R$ en un cercle de centre $s(I)$ et de rayon $kR$ ;
- **multiplie les aires par $k^2$**.

En particulier, l'image d'un triangle est un triangle de même forme : rectangle, isocèle ou équilatéral si le triangle de départ l'est.

> **Exemple.** Avec la similitude de l'exemple précédent (rapport $\sqrt{2}$), l'image d'un cercle de rayon $3$ est un cercle de rayon $3\sqrt{2}$, et l'image d'un carré d'aire $5$ est un carré d'aire $5 \times 2 = 10$.

---

## 5. Composée et réciproque

**Composée.** Si $s_1$ : $z' = a_1 z + b_1$ et $s_2$ : $z' = a_2 z + b_2$, alors $s_2 \circ s_1$ (d'abord $s_1$, puis $s_2$) a pour écriture :
$$
z'' = a_2(a_1 z + b_1) + b_2 = a_1 a_2\,z + (a_2 b_1 + b_2)
$$
C'est une similitude directe : **les rapports se multiplient et les angles s'additionnent**.

**Réciproque.** La réciproque de $s$ : $z' = az + b$ est donnée par $z = \dfrac{z' - b}{a}$. C'est une similitude directe de même centre, de rapport $\dfrac{1}{k}$ et d'angle $-\theta$.

> **Exemple.** Soient $s_1$ : $z' = 2z + 1$ et $s_2$ : $z' = iz$. Alors $s_2 \circ s_1$ : $z'' = i(2z + 1) = 2iz + i$. C'est la similitude de rapport $2$, d'angle $\dfrac{\pi}{2}$ et de centre $\omega = \dfrac{i}{1 - 2i} = \dfrac{i(1 + 2i)}{5} = \dfrac{-2 + i}{5}$.

---

## 6. Déterminer une similitude à partir de deux points et de leurs images

**Théorème.** Soient $A$, $B$ deux points distincts et $A'$, $B'$ deux points distincts. Il existe une **unique** similitude directe $s$ telle que $s(A) = A'$ et $s(B) = B'$.

**Méthode.** On cherche $a$ et $b$ tels que $a z_A + b = z_{A'}$ et $a z_B + b = z_{B'}$. En soustrayant les deux équations :
$$
a = \frac{z_{B'} - z_{A'}}{z_B - z_A} \qquad\qquad b = z_{A'} - a\,z_A
$$
Puis on détermine les éléments caractéristiques comme dans la partie 3.

> **Exemple.** Cherchons la similitude $s$ telle que $s(O) = A'$ et $s(I) = B'$, où $O$, $I$, $A'$, $B'$ ont pour affixes $0$, $1$, $2$ et $2 + 2i$.
> - $a = \dfrac{(2 + 2i) - 2}{1 - 0} = 2i$ et $b = 2 - 2i \times 0 = 2$, donc $s$ : $z' = 2iz + 2$.
> - Rapport $|2i| = 2$, angle $\arg(2i) = \dfrac{\pi}{2}$.
> - Centre : $\omega = \dfrac{2}{1 - 2i} = \dfrac{2(1 + 2i)}{5} = \dfrac{2 + 4i}{5}$.

---

## À retenir

- Translation : $z' = z + b$. Homothétie : $z' - \omega = k(z - \omega)$. Rotation : $z' - \omega = e^{i\theta}(z - \omega)$.
- Similitude directe : $z' = az + b$ avec $a \neq 0$.
- Si $a \neq 1$ : centre $\omega = \dfrac{b}{1 - a}$, rapport $|a|$, angle $\arg a$.
- Distances multipliées par $k$, aires par $k^2$, angles orientés conservés.
- Composée : rapports multipliés, angles additionnés. Réciproque : rapport $\dfrac{1}{k}$, angle $-\theta$.
- Similitude telle que $s(A) = A'$ et $s(B) = B'$ : $a = \dfrac{z_{B'} - z_{A'}}{z_B - z_A}$.

---

## Exercices d'application

**Exercice 1.** Déterminer la nature et les éléments caractéristiques de chaque transformation.
1. $z' = z + 3 - i$
2. $z' = -2z + 3$
3. $z' = iz + 1 + i$

**Indices.**

- Tout se lit sur le coefficient $a$ de $z' = az + b$ : regarde s'il vaut $1$, s'il est réel, ou si son module vaut $1$.
- Si $a \neq 1$, le centre a pour affixe $\omega = \dfrac{b}{1 - a}$. L'angle est un argument de $a$.

**Exercice 2.** Donner l'écriture complexe de la similitude directe de centre $\Omega(1 + i)$, de rapport $2$ et d'angle $\dfrac{\pi}{3}$.

**Indices.**

- Écriture d'une similitude de centre $\omega$ : $z' - \omega = k\,e^{i\theta}(z - \omega)$.
- Mets $2e^{i\pi/3}$ sous forme algébrique, puis développe et regroupe ce qui ne contient pas $z$.

**Exercice 3.** Soient $A$, $B$, $A'$, $B'$ les points d'affixes $1$, $i$, $1 + i$ et $1 + 3i$.
1. Déterminer l'écriture complexe de la similitude directe $s$ telle que $s(A) = A'$ et $s(B) = B'$.
2. Donner son centre, son rapport et son angle.

**Indices.**

- 1) Écris $z' = az + b$ et traduis les deux conditions : $z_{A'} = az_A + b$ et $z_{B'} = az_B + b$. Soustrais-les pour éliminer $b$.
- 2) Le rapport est $|a|$, l'angle est $\arg(a)$ et le centre a pour affixe $\dfrac{b}{1 - a}$.

**Exercice 4.** Soient $s_1$ : $z' = 2z + 1$ et $s_2$ : $z' = iz$. Déterminer l'écriture complexe et les éléments caractéristiques de $s_1 \circ s_2$ (d'abord $s_2$, puis $s_1$).

**Indices.**

- Applique d'abord $s_2$ à $z$, puis remplace le $z$ de $s_1$ par le résultat obtenu.
- Tu obtiens une écriture $z' = az + b$ : lis le rapport $|a|$, l'angle $\arg(a)$ et le centre $\dfrac{b}{1 - a}$.

### Corrigés

**Exercice 1.**
1. $a = 1$ : c'est la translation de vecteur d'affixe $3 - i$.
2. $a = -2$, réel : c'est l'homothétie de rapport $-2$ et de centre $\omega = \dfrac{3}{1 - (-2)} = 1$. Comme similitude, son rapport est $2$ et son angle $\pi$.
3. $a = i$, avec $|i| = 1$ : c'est la rotation d'angle $\dfrac{\pi}{2}$ et de centre $\omega = \dfrac{1 + i}{1 - i} = \dfrac{(1 + i)^2}{2} = i$.

**Exercice 2.** $z' - (1 + i) = 2e^{i\pi/3}\big(z - (1 + i)\big)$, avec $2e^{i\pi/3} = 1 + i\sqrt{3}$. En développant : $z' = (1 + i\sqrt{3})z + (1 + i) - (1 + i\sqrt{3})(1 + i)$. Comme $(1 + i\sqrt{3})(1 + i) = (1 - \sqrt{3}) + i(1 + \sqrt{3})$, on obtient :
$$
z' = (1 + i\sqrt{3})z + \sqrt{3} - i\sqrt{3}
$$

**Exercice 3.**
1. $a = \dfrac{(1 + 3i) - (1 + i)}{i - 1} = \dfrac{2i}{-1 + i} = \dfrac{2i(-1 - i)}{2} = 1 - i$ et $b = (1 + i) - (1 - i) \times 1 = 2i$. Donc $s$ : $z' = (1 - i)z + 2i$.
2. Rapport $|1 - i| = \sqrt{2}$, angle $\arg(1 - i) = -\dfrac{\pi}{4}$, centre $\omega = \dfrac{2i}{1 - (1 - i)} = \dfrac{2i}{i} = 2$.

**Exercice 4.** $s_1 \circ s_2$ : $z'' = 2(iz) + 1 = 2iz + 1$. Rapport $2$, angle $\dfrac{\pi}{2}$, centre $\omega = \dfrac{1}{1 - 2i} = \dfrac{1 + 2i}{5}$.
