---
titre: Transformations du plan
slug: 3e-maths-transformations-plan-cours
genre: fiche_cours
acces: gratuit
statut: publiee
mode: generee_ia_relue
niveau: 3e
serie:
matiere: maths
chapitre: transformations-plan
duree_minutes: 40
validateur: Omar Nguer
valide_le: 2026-12-26
sources: Programmes de mathématiques du premier cycle, Sénégal (2006), fascicule ADEM Dakar
---

# Transformations du plan

Un motif de tissu wax se répète par glissement, par pliage ou en tournant autour d'un point. En mathématiques, ces mouvements sont des **transformations du plan** : à chaque point, elles associent un autre point. On revoit ici les symétries et la translation, on étudie la **rotation**, puis on enchaîne deux transformations.

**À la fin du chapitre, tu dois savoir :**

- construire l'image d'un point ou d'une figure par une symétrie, une translation ou une rotation ;
- utiliser les propriétés de conservation ;
- reconnaître la composée de deux symétries ;
- trouver les transformations qui laissent une figure inchangée.

---

## 1. Symétries

**Symétrie orthogonale d'axe $(\Delta)$.** L'image $M'$ de $M$ est telle que $(\Delta)$ soit la **médiatrice** de $[MM']$. Si $M \in (\Delta)$, alors $M' = M$. C'est l'effet d'un pliage.

**Symétrie centrale de centre $O$.** L'image $M'$ de $M$ est telle que $O$ soit le **milieu** de $[MM']$ : $\overrightarrow{OM'} = -\overrightarrow{OM}$. C'est un demi-tour autour de $O$.

---

## 2. Translation

**Translation de vecteur $\vec{u}$.** L'image $M'$ de $M$ est telle que :
$$
\overrightarrow{MM'} = \vec{u}
$$

**Propriété.** Si $A'$ et $B'$ sont les images de $A$ et $B$ par une translation, alors $\overrightarrow{A'B'} = \overrightarrow{AB}$, et $ABB'A'$ est un parallélogramme. L'image d'une droite est une droite **parallèle**.

**Avec des coordonnées.** Si $\vec{u}\begin{pmatrix} p \\ q \end{pmatrix}$ et $M(x\,; y)$, alors $M'(x + p\,; y + q)$.

> **Exemple.** L'image de $A(2\,; -1)$ par la translation de vecteur $\vec{u}\begin{pmatrix} 3 \\ 5 \end{pmatrix}$ est $A'(5\,; 4)$.

---

## 3. Rotation

Une **rotation** est définie par son **centre** $O$, son **angle** et son **sens**. L'image $M'$ de $M$ (avec $M \neq O$) vérifie :
$$
OM' = OM \qquad\text{et}\qquad \widehat{MOM'} = \text{angle de la rotation}
$$
en tournant dans le sens indiqué. Le centre est sa propre image.

**Sens :** le sens **direct** est le sens contraire des aiguilles d'une montre ; le sens **indirect** est celui des aiguilles d'une montre.

![Image d'un triangle par la rotation de centre O et d'angle 60 degrés dans le sens direct](/images/cours/3e-rotation.svg)

**Construire l'image de $M$ par la rotation de centre $O$ et d'angle $60°$, sens direct :**
1. tracer la demi-droite $[OM)$ ;
2. avec un rapporteur, placer l'angle de $60°$ dans le bon sens ;
3. avec un compas, reporter la distance $OM$.

Pour $60°$, il suffit d'un compas : $OMM'$ est un triangle **équilatéral**. Pour $90°$, $OMM'$ est rectangle isocèle en $O$.

**Cas particulier :** la rotation d'angle $180°$ est la **symétrie centrale** de même centre.

---

## 4. Propriétés de conservation

Les symétries, les translations et les rotations sont des **isométries** : elles conservent
- les **distances** : $A'B' = AB$ ;
- l'alignement et les milieux ;
- le parallélisme et la perpendicularité ;
- les mesures d'angles ;
- les périmètres et les aires.

L'image d'un segment est un segment de même longueur ; celle d'un cercle est un cercle de **même rayon**, dont le centre est l'image du centre.

**Utilité dans une démonstration.** Si on sait qu'une figure est l'image d'une autre, on obtient sans calcul des égalités de longueurs et d'angles.

> **Exemple.** $ABCD$ est un carré de centre $O$. La rotation de centre $O$ et d'angle $90°$ transforme $A$ en $B$, $B$ en $C$, $C$ en $D$ et $D$ en $A$ (dans le sens où l'on nomme les sommets). $I$ est le milieu de $[AB]$ : son image est le milieu $J$ de $[BC]$. Donc $OI = OJ$ et $(OI) \perp (OJ)$.

---

## 5. Composée de deux symétries

**Composer** deux transformations, c'est appliquer la première, puis la seconde au résultat.

**Deux symétries orthogonales** d'axes $(\Delta_1)$, puis $(\Delta_2)$ :

| Position des axes | Composée |
|---|---|
| **Parallèles** | translation, de direction perpendiculaire aux axes et de longueur **deux fois** leur distance |
| **Sécants** en $O$ | rotation de centre $O$, d'angle **double** de celui des axes |
| **Perpendiculaires** en $O$ | symétrie centrale de centre $O$ |

La translation ou la rotation se fait dans le sens qui va du **premier axe vers le second**.

![Composée de deux symétries d'axes parallèles : le point M'' est l'image de M par une translation](/images/cours/3e-composee-symetries.svg)

*Pourquoi une translation pour deux axes parallèles ?* Soit $H$ et $K$ les points où la droite $(MM')$ coupe les axes. $H$ est le milieu de $[MM']$ et $K$ celui de $[M'M'']$. Donc $\overrightarrow{MM''} = \overrightarrow{MM'} + \overrightarrow{M'M''} = 2\overrightarrow{HM'} + 2\overrightarrow{M'K} = 2\overrightarrow{HK}$, le même vecteur pour tous les points $M$.

**Deux symétries centrales** de centres $A$, puis $B$ : la composée est la **translation** de vecteur $2\overrightarrow{AB}$.

**Deux translations** de vecteurs $\vec{u}$ et $\vec{v}$ : la composée est la translation de vecteur $\vec{u} + \vec{v}$.

---

## 6. Figures invariantes

Une figure est **invariante** par une transformation si elle est sa propre image.

| Figure | Axes de symétrie | Centre de symétrie | Rotations autour du centre |
|---|---|---|---|
| Triangle équilatéral | $3$ | non | $120°$, $240°$ |
| Rectangle (non carré) | $2$ | oui | $180°$ |
| Losange (non carré) | $2$ | oui | $180°$ |
| Carré | $4$ | oui | $90°$, $180°$, $270°$ |
| Hexagone régulier | $6$ | oui | multiples de $60°$ |

---

## À retenir

- Symétrie d'axe $(\Delta)$ : $(\Delta)$ est la médiatrice de $[MM']$. Symétrie de centre $O$ : $O$ est le milieu.
- Translation : $\overrightarrow{MM'} = \vec{u}$. Rotation : centre, angle, sens, avec $OM' = OM$.
- Ces transformations conservent distances, angles, aires, parallélisme et milieux.
- Axes parallèles : translation. Axes sécants : rotation. Axes perpendiculaires : symétrie centrale.

---

## Exercices d'application

**Exercice 1.** Dans un repère orthonormé, $A(1\,; 3)$ et $B(4\,; 1)$. Calculer les coordonnées des images de $A$ et de $B$ :
1. par la translation de vecteur $\vec{u}\begin{pmatrix} -2 \\ 1 \end{pmatrix}$ ;
2. par la symétrie centrale de centre $O$, origine du repère ;
3. par la symétrie orthogonale par rapport à l'axe des abscisses.

Vérifier dans chaque cas que la distance $AB$ est conservée.

**Indices.**

- 1) Pour une translation, ajoute les coordonnées du vecteur à celles du point.
- 2) La symétrie de centre $O$ change le signe des **deux** coordonnées. 3) La symétrie par rapport à l'axe des abscisses ne change que l'ordonnée.

**Exercice 2.** $ABC$ est un triangle équilatéral direct (on lit $A$, $B$, $C$ dans le sens contraire des aiguilles d'une montre).
1. Quelle est l'image de $B$ par la rotation de centre $A$ et d'angle $60°$, dans le sens direct ?
2. Quelle est l'image de $A$ par la rotation de centre $O$, centre du triangle, et d'angle $120°$, dans le sens direct ?

**Indices.**

- Fais une figure en respectant le sens. Une rotation garde la distance au centre : quel sommet est à la même distance de $A$ que $B$ ?
- 1) Combien mesure l'angle $\widehat{BAC}$ ? 2) Les trois sommets sont à la même distance de $O$ : combien mesure l'angle $\widehat{AOB}$ ?

**Exercice 3.** $(D_1)$ et $(D_2)$ sont deux droites parallèles distantes de $3$ cm. On applique à un point $M$ la symétrie d'axe $(D_1)$, puis celle d'axe $(D_2)$. On obtient $M''$. Quelle est la distance $MM''$ ? Par quelle transformation passe-t-on de $M$ à $M''$ ?

**Indices.**

- Fais une figure avec un point $M$, puis construis $M'$ et $M''$.
- La composée de deux symétries d'axes parallèles est une transformation du cours. Quel est le lien entre $MM''$ et la distance des deux axes ?

**Exercice 4.** $ABCD$ est un carré de centre $O$. $M$ est un point de $[AB]$ et $N$ le point de $[BC]$ tel que $BN = AM$. Démontrer que le triangle $OMN$ est rectangle isocèle.

**Indices.**

- Pense à la rotation de centre $O$ et d'angle $90°$ qui transforme $A$ en $B$. Quelle est l'image de $B$ ? Celle du segment $[AB]$ ?
- Cherche l'image de $M$, en utilisant $BN = AM$. Une rotation garde les distances au centre, et son angle est l'angle $\widehat{MON}$.

### Corrigés

**Exercice 1.** $AB = \sqrt{3^2 + (-2)^2} = \sqrt{13}$.
1. $A_1(-1\,; 4)$ et $B_1(2\,; 2)$ : $A_1B_1 = \sqrt{9 + 4} = \sqrt{13}$.
2. $A_2(-1\,; -3)$ et $B_2(-4\,; -1)$ : $A_2B_2 = \sqrt{9 + 4} = \sqrt{13}$.
3. $A_3(1\,; -3)$ et $B_3(4\,; -1)$ : $A_3B_3 = \sqrt{9 + 4} = \sqrt{13}$.

**Exercice 2.**
1. $AB = AC$ et $\widehat{BAC} = 60°$, en tournant dans le sens direct de $B$ vers $C$ : l'image de $B$ est $C$.
2. $OA = OB$ et $\widehat{AOB} = 120°$, dans le sens direct : l'image de $A$ est $B$.

**Exercice 3.** Les axes sont parallèles : on passe de $M$ à $M''$ par une **translation**, de direction perpendiculaire aux axes, dans le sens de $(D_1)$ vers $(D_2)$. $MM'' = 2 \times 3 = 6$ cm.

**Exercice 4.** La rotation de centre $O$ et d'angle $90°$ qui transforme $A$ en $B$ transforme aussi $B$ en $C$, donc $[AB]$ en $[BC]$. $M$ est le point de $[AB]$ situé à la distance $AM$ de $A$ : son image est le point de $[BC]$ situé à la même distance de $B$, c'est-à-dire $N$, puisque $BN = AM$. Donc $OM = ON$ et $\widehat{MON} = 90°$ : $OMN$ est rectangle isocèle en $O$.
