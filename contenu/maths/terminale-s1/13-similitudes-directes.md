---
titre: Similitudes planes directes
slug: ts1-maths-similitudes-directes-cours
genre: fiche_cours
acces: gratuit
statut: publiee
mode: generee_ia_relue
niveau: terminale
serie: s1
matiere: maths
chapitre: similitudes-directes
duree_minutes: 55
validateur: Omar Nguer
valide_le: 2026-12-26
sources: Programme officiel de mathématiques, Terminales S1 et S3 (2006), publié par l'Office du Bac
---

# Similitudes planes directes

Une similitude directe **agrandit ou réduit** les figures et les fait **tourner**, sans les déformer. Avec les nombres complexes, elle s'écrit $z' = az + b$. En S1, on l'utilise aussi sans calcul, pour démontrer des propriétés de figures, chercher des lieux de points et étudier des triangles semblables.

**À la fin du chapitre, tu dois savoir :**

- reconnaître une similitude directe et déterminer ses éléments caractéristiques ;
- utiliser ses propriétés géométriques ;
- composer, inverser et décomposer des similitudes ;
- déterminer la similitude définie par deux points et leurs images ;
- reconnaître des triangles directement semblables ;
- trouver un lieu géométrique à l'aide d'une similitude.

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

## 7. Triangles directement semblables

**Définition.** Deux triangles $ABC$ et $A'B'C'$ sont **directement semblables** s'il existe une similitude directe qui transforme $A$ en $A'$, $B$ en $B'$ et $C$ en $C'$.

**Critères.** Il suffit de vérifier **un seul** des points suivants :
- deux angles orientés sont égaux : $\left(\overrightarrow{AB}, \overrightarrow{AC}\right) = \left(\overrightarrow{A'B'}, \overrightarrow{A'C'}\right)$ et $\left(\overrightarrow{BC}, \overrightarrow{BA}\right) = \left(\overrightarrow{B'C'}, \overrightarrow{B'A'}\right)$ ;
- un angle orienté est égal, et les côtés qui le forment sont proportionnels : $\left(\overrightarrow{AB}, \overrightarrow{AC}\right) = \left(\overrightarrow{A'B'}, \overrightarrow{A'C'}\right)$ et $\dfrac{A'B'}{AB} = \dfrac{A'C'}{AC}$ ;
- en complexes : $\dfrac{z_{C'} - z_{A'}}{z_{B'} - z_{A'}} = \dfrac{z_C - z_A}{z_B - z_A}$.

Alors les trois rapports $\dfrac{A'B'}{AB}$, $\dfrac{B'C'}{BC}$ et $\dfrac{A'C'}{AC}$ sont égaux au rapport $k$ de la similitude.

**Similitude de centre $\Omega$.** Si une similitude de centre $\Omega$ transforme $A$ en $A'$ et $B$ en $B'$, alors les triangles $\Omega AA'$ et $\Omega BB'$ sont directement semblables : tous les triangles « point, image, centre » ont la même forme.

> **Exemple.** $ABC$ est un triangle rectangle en $A$, et $H$ est le pied de la hauteur issue de $A$. Les triangles $HBA$ et $HAC$ sont semblables : ils sont rectangles en $H$, et $\widehat{HBA} = \widehat{HAC}$ (ces deux angles sont complémentaires de $\widehat{BCA}$). Donc $\dfrac{HA}{HB} = \dfrac{HC}{HA}$, soit $HA^2 = HB \times HC$.

---

## 8. Lieux géométriques

Quand un point $N$ est construit à partir d'un point $M$ avec un angle fixe et un rapport de distances fixe autour d'un point fixe $A$, alors $N$ est l'image de $M$ par une **similitude de centre $A$**. Le lieu de $N$ est donc **l'image du lieu de $M$**.

**Méthode :**
1. identifier le point fixe $A$ ;
2. montrer que $\left(\overrightarrow{AM}, \overrightarrow{AN}\right) = \theta$ et $AN = k\,AM$ sont constants ;
3. conclure que $N = s(M)$, où $s$ est la similitude de centre $A$, d'angle $\theta$ et de rapport $k$ ;
4. transformer le lieu de $M$ : une droite donne une droite, un cercle donne un cercle.

> **Exemple.** $A$ est un point fixe et $M$ décrit une droite $(D)$. On construit le carré $AMNP$ de sens direct. Alors $\left(\overrightarrow{AM}, \overrightarrow{AN}\right) = \dfrac{\pi}{4}$ et $AN = \sqrt{2}\,AM$ : $N$ est l'image de $M$ par la similitude de centre $A$, de rapport $\sqrt{2}$ et d'angle $\dfrac{\pi}{4}$. Quand $M$ décrit $(D)$, $N$ décrit la droite image de $(D)$.

---

## À retenir

- Translation : $z' = z + b$. Homothétie : $z' - \omega = k(z - \omega)$. Rotation : $z' - \omega = e^{i\theta}(z - \omega)$.
- Similitude directe : $z' = az + b$ avec $a \neq 0$.
- Si $a \neq 1$ : centre $\omega = \dfrac{b}{1 - a}$, rapport $|a|$, angle $\arg a$.
- Distances multipliées par $k$, aires par $k^2$, angles orientés conservés.
- Composée : rapports multipliés, angles additionnés. Réciproque : rapport $\dfrac{1}{k}$, angle $-\theta$.
- Similitude telle que $s(A) = A'$ et $s(B) = B'$ : $a = \dfrac{z_{B'} - z_{A'}}{z_B - z_A}$.
- Triangles directement semblables : deux angles orientés égaux, ou un angle égal et les côtés proportionnels.
- Lieu : si $AN = k\,AM$ et $\left(\overrightarrow{AM}, \overrightarrow{AN}\right) = \theta$, le lieu de $N$ est l'image de celui de $M$.

---

## Exercices d'application

**Exercice 1.** Soit $s$ la transformation d'écriture complexe $z' = (1 + i)z - i$.
1. Déterminer la nature et les éléments caractéristiques de $s$.
2. Déterminer l'image du cercle de centre $A(2i)$ et de rayon $3$.
3. Déterminer l'image de la droite d'équation $y = x$.

**Indices.**

- 1) Cherche le point invariant, puis le module et un argument de $1 + i$. 2) L'image d'un cercle est un cercle : trouve l'image du centre et le nouveau rayon.
- 3) Un point de la droite $y = x$ a une affixe de la forme $t(1 + i)$, avec $t$ réel. Calcule l'affixe de son image.

**Exercice 2.** Soit $s$ la similitude $z' = \dfrac{1 + i}{2}z$. On pose $M_0(4)$ et $M_{n+1} = s(M_n)$. On note $z_n$ l'affixe de $M_n$.
1. Exprimer $z_n$ en fonction de $n$. Calculer $|z_n|$ et sa limite.
2. Montrer que $M_nM_{n+1} = \dfrac{\sqrt{2}}{2}|z_n|$.
3. On pose $L_n = M_0M_1 + M_1M_2 + \dots + M_nM_{n+1}$. Calculer la limite de $L_n$.

**Indices.**

- 1) La suite $(z_n)$ est géométrique : quelle est sa raison, et son module ?
- 2) $M_nM_{n+1} = |z_{n+1} - z_n|$ : mets $z_n$ en facteur. 3) $L_n$ est la somme des termes d'une suite géométrique de raison $\dfrac{\sqrt{2}}{2}$.

**Exercice 3.** $ABC$ est un triangle rectangle en $A$, de sens direct, avec $AB = 3$ et $AC = 4$. $H$ est le pied de la hauteur issue de $A$. On note $s$ la similitude directe telle que $s(B) = A$ et $s(A) = C$.
1. Déterminer le rapport et l'angle de $s$.
2. Montrer que le centre de $s$ est $H$.
3. $I$ est le milieu de $[AB]$ et $J$ celui de $[AC]$. Montrer que le triangle $HIJ$ est rectangle.

**Indices.**

- 1) L'angle est $\left(\overrightarrow{BA}, \overrightarrow{AC}\right)$ et le rapport $\dfrac{AC}{BA}$. 2) Si $\Omega$ est le centre, que vaut l'angle $\left(\overrightarrow{\Omega B}, \overrightarrow{\Omega A}\right)$ ? Et $\left(\overrightarrow{\Omega A}, \overrightarrow{\Omega C}\right)$ ?
- 3) Une similitude conserve les milieux : quelle est l'image de $I$ ?

**Exercice 4.** $OAB$ et $OCD$ sont deux triangles directement semblables, avec $A \mapsto C$ et $B \mapsto D$. Montrer que les triangles $OAC$ et $OBD$ sont directement semblables.

**Indices.**

- Traduis l'hypothèse : $\left(\overrightarrow{OA}, \overrightarrow{OB}\right) = \left(\overrightarrow{OC}, \overrightarrow{OD}\right)$ et $\dfrac{OB}{OA} = \dfrac{OD}{OC}$.
- Montre que $\left(\overrightarrow{OA}, \overrightarrow{OC}\right) = \left(\overrightarrow{OB}, \overrightarrow{OD}\right)$ et que $\dfrac{OC}{OA} = \dfrac{OD}{OB}$. Tu peux aussi utiliser les affixes, avec $O$ pour origine.

**Exercice 5.** Dans un repère orthonormé direct, $A$ est le point d'affixe $2$, et $M$ décrit le cercle $\Gamma$ de centre $O$ et de rayon $1$. On construit le point $N$ tel que $AMN$ soit un triangle rectangle isocèle en $A$ de sens direct.
1. Déterminer l'écriture complexe de la transformation qui associe $N$ à $M$.
2. En déduire le lieu de $N$ quand $M$ décrit $\Gamma$.

**Indices.**

- 1) Que valent $AN$ et l'angle $\left(\overrightarrow{AM}, \overrightarrow{AN}\right)$ ? Quelle est cette transformation ?
- 2) L'image d'un cercle par cette transformation est un cercle : cherche l'image de $O$ et le rayon.

### Corrigés

**Exercice 1.**
1. $a = 1 + i$ : rapport $\sqrt{2}$, angle $\dfrac{\pi}{4}$. Centre : $\omega = \dfrac{-i}{1 - (1 + i)} = \dfrac{-i}{-i} = 1$. $s$ est la similitude directe de centre $\Omega(1)$, de rapport $\sqrt{2}$ et d'angle $\dfrac{\pi}{4}$.
2. $s(A)$ a pour affixe $(1 + i) \times 2i - i = 2i - 2 - i = -2 + i$. L'image est le cercle de centre $A'(-2 + i)$ et de rayon $3\sqrt{2}$.
3. Si $z = t(1 + i)$, $z' = t(1 + i)^2 - i = 2it - i = i(2t - 1)$. Quand $t$ décrit $\mathbb{R}$, $2t - 1$ aussi : l'image est l'axe des ordonnées.

**Exercice 2.**
1. $z_n = 4\left(\dfrac{1 + i}{2}\right)^n$. $\left|\dfrac{1 + i}{2}\right| = \dfrac{\sqrt{2}}{2}$, donc $|z_n| = 4\left(\dfrac{\sqrt{2}}{2}\right)^n$, qui tend vers $0$ : les points $M_n$ se rapprochent de $O$ en tournant.
2. $z_{n+1} - z_n = z_n\left(\dfrac{1 + i}{2} - 1\right) = z_n \times \dfrac{-1 + i}{2}$, et $\left|\dfrac{-1 + i}{2}\right| = \dfrac{\sqrt{2}}{2}$.
3. $M_nM_{n+1} = 2\sqrt{2}\left(\dfrac{\sqrt{2}}{2}\right)^n$. $L_n = 2\sqrt{2} \times \dfrac{1 - \left(\frac{\sqrt{2}}{2}\right)^{n+1}}{1 - \frac{\sqrt{2}}{2}}$, qui tend vers $\dfrac{2\sqrt{2}}{1 - \frac{\sqrt{2}}{2}} = \dfrac{4\sqrt{2}}{2 - \sqrt{2}} = 4\sqrt{2} + 4$.

**Exercice 3.**
1. Rapport : $\dfrac{AC}{BA} = \dfrac{4}{3}$. $\left(\overrightarrow{AB}, \overrightarrow{AC}\right) = \dfrac{\pi}{2}$, donc $\left(\overrightarrow{BA}, \overrightarrow{AC}\right) = \dfrac{\pi}{2} - \pi = -\dfrac{\pi}{2}$ : l'angle est $-\dfrac{\pi}{2}$.
2. Soit $\Omega$ le centre. $\left(\overrightarrow{\Omega B}, \overrightarrow{\Omega A}\right) = -\dfrac{\pi}{2}$ et $\left(\overrightarrow{\Omega A}, \overrightarrow{\Omega C}\right) = -\dfrac{\pi}{2}$. En additionnant, $\left(\overrightarrow{\Omega B}, \overrightarrow{\Omega C}\right) = -\pi$ : $\Omega$ est sur $[BC]$. De plus $(\Omega A) \perp (\Omega B)$, donc $(\Omega A)$ est perpendiculaire à $(BC)$ : $\Omega = H$.
3. $s$ transforme $[BA]$ en $[AC]$ et conserve les milieux, donc $s(I) = J$. Comme $H$ est le centre et l'angle est $-\dfrac{\pi}{2}$, $\left(\overrightarrow{HI}, \overrightarrow{HJ}\right) = -\dfrac{\pi}{2}$ : $HIJ$ est rectangle en $H$.

**Exercice 4.** Avec la relation de Chasles sur les angles : $\left(\overrightarrow{OA}, \overrightarrow{OC}\right) = \left(\overrightarrow{OA}, \overrightarrow{OB}\right) + \left(\overrightarrow{OB}, \overrightarrow{OC}\right)$ et $\left(\overrightarrow{OB}, \overrightarrow{OD}\right) = \left(\overrightarrow{OB}, \overrightarrow{OC}\right) + \left(\overrightarrow{OC}, \overrightarrow{OD}\right)$. Comme $\left(\overrightarrow{OA}, \overrightarrow{OB}\right) = \left(\overrightarrow{OC}, \overrightarrow{OD}\right)$, les deux angles sont égaux. De $\dfrac{OB}{OA} = \dfrac{OD}{OC}$, on tire $\dfrac{OC}{OA} = \dfrac{OD}{OB}$. Un angle égal et les côtés proportionnels : $OAC$ et $OBD$ sont directement semblables.

**Exercice 5.**
1. $AN = AM$ et $\left(\overrightarrow{AM}, \overrightarrow{AN}\right) = \dfrac{\pi}{2}$ : $N$ est l'image de $M$ par la rotation de centre $A$ et d'angle $\dfrac{\pi}{2}$. $z' - 2 = i(z - 2)$, soit $z' = iz + 2 - 2i$.
2. L'image de $O$ est le point $O'$ d'affixe $2 - 2i$. Le lieu de $N$ est le cercle de centre $O'(2 - 2i)$ et de rayon $1$.
