---
titre: Angles inscrits
slug: 3e-maths-angles-inscrits-cours
genre: fiche_cours
acces: gratuit
statut: publiee
mode: generee_ia_relue
niveau: 3e
serie:
matiere: maths
chapitre: angles-inscrits
duree_minutes: 30
validateur: Omar Nguer
valide_le: 2026-12-26
sources: Programmes de mathématiques du premier cycle, Sénégal (2006), fascicule ADEM Dakar
---

# Angles inscrits

Place-toi en différents points d'un cercle et regarde une même corde, toujours du même côté : tu la vois sous le **même angle**. Cette propriété surprenante est au cœur du chapitre. Elle permet de calculer des angles et de démontrer des égalités sans rien mesurer.

**À la fin du chapitre, tu dois savoir :**

- reconnaître un angle inscrit, un angle au centre et l'arc qu'ils interceptent ;
- utiliser la relation entre un angle inscrit et l'angle au centre associé ;
- démontrer que deux angles inscrits sont égaux ;
- traiter le cas d'un angle inscrit dans un demi-cercle.

---

## 1. Vocabulaire du cercle

Soit $(\mathcal{C})$ un cercle de centre $O$, et $A$, $B$ deux de ses points.
- $[AB]$ est une **corde**. Si elle passe par $O$, c'est un **diamètre**.
- Les points $A$ et $B$ partagent le cercle en deux **arcs**. On note $\overset{\frown}{AB}$ le plus petit.
- La **tangente** en $A$ est la droite perpendiculaire au rayon $[OA]$ en $A$.

---

## 2. Angle au centre et angle inscrit

**Angle au centre :** son sommet est le **centre** $O$ du cercle. Exemple : $\widehat{AOB}$.

**Angle inscrit :** son sommet est un **point du cercle**, et ses côtés coupent le cercle en deux autres points. Exemple : $\widehat{AMB}$, avec $M$ sur le cercle.

**Arc intercepté :** c'est la partie du cercle située **à l'intérieur** de l'angle.

![Angle inscrit AMB et angle au centre AOB interceptant le même arc AB](/images/cours/3e-angle-inscrit.svg)

Un angle inscrit et un angle au centre sont **associés** s'ils interceptent le **même arc**.

---

## 3. Relation entre angle inscrit et angle au centre

**Théorème.** La mesure d'un angle inscrit (aigu) est la **moitié** de celle de l'angle au centre qui intercepte le même arc :
$$
\widehat{AMB} = \frac{1}{2}\,\widehat{AOB}
$$

> **Exemple.** Si $\widehat{AOB} = 80°$, alors $\widehat{AMB} = 40°$. Réciproquement, si un angle inscrit mesure $35°$, l'angle au centre associé mesure $70°$.

*Pourquoi ?* Prenons le cas où $[MB]$ est un diamètre. Le triangle $OAM$ est isocèle en $O$, car $OA = OM$, donc $\widehat{OAM} = \widehat{OMA}$. La somme des angles du triangle donne $\widehat{AOM} = 180° - 2\,\widehat{OMA}$. Or $\widehat{AOB} = 180° - \widehat{AOM}$, car $M$, $O$, $B$ sont alignés. Donc $\widehat{AOB} = 2\,\widehat{OMA} = 2\,\widehat{AMB}$. Les autres cas s'en déduisent en traçant le diamètre issu de $M$.

---

## 4. Angles inscrits interceptant le même arc

**Théorème.** Deux angles inscrits qui interceptent le **même arc** ont la **même mesure** :
$$
\widehat{AMB} = \widehat{ANB}
$$

*Pourquoi ?* Ils sont tous les deux égaux à la moitié du même angle au centre $\widehat{AOB}$.

> **Exemple.** $A$, $B$, $C$, $D$ sont quatre points d'un cercle, dans cet ordre. Les angles $\widehat{ACB}$ et $\widehat{ADB}$ interceptent l'arc $\overset{\frown}{AB}$ : ils sont égaux. De même, $\widehat{BAC}$ et $\widehat{BDC}$ interceptent l'arc $\overset{\frown}{BC}$ : ils sont égaux.

---

## 5. Angle inscrit dans un demi-cercle

**Propriété.** Si $[AB]$ est un **diamètre** d'un cercle et $M$ un point de ce cercle, distinct de $A$ et $B$, alors le triangle $AMB$ est **rectangle en $M$**.

L'angle au centre associé est alors un angle plat, $180°$, et sa moitié est $90°$.

**Réciproquement,** un triangle rectangle est inscrit dans le cercle qui a pour **diamètre son hypoténuse**. Le centre est le milieu de l'hypoténuse.

> **Exemple.** $[AB]$ est un diamètre, $M$ est sur le cercle et $\widehat{MAB} = 32°$. Le triangle $AMB$ est rectangle en $M$, donc $\widehat{MBA} = 90° - 32° = 58°$.

---

## 6. Méthode pour calculer un angle

1. Fais une figure **claire** et repasse en couleur l'arc intercepté.
2. Demande-toi **quel arc** l'angle intercepte.
3. Cherche un autre angle qui intercepte le même arc : inscrit (même mesure) ou au centre (double).
4. Pense aux autres outils : triangle **isocèle** formé par deux rayons, somme des angles d'un triangle ($180°$), angle droit dans un demi-cercle.

> **Exemple complet.** $A$, $B$, $C$ sont trois points d'un cercle de centre $O$, tels que $\widehat{ABC} = 50°$ et $\widehat{BAC} = 70°$. Calculer $\widehat{AOB}$ et $\widehat{OAB}$.
> - Dans le triangle $ABC$ : $\widehat{ACB} = 180° - 50° - 70° = 60°$.
> - $\widehat{ACB}$ est inscrit et intercepte l'arc $\overset{\frown}{AB}$, comme l'angle au centre $\widehat{AOB}$. Donc $\widehat{AOB} = 2 \times 60° = 120°$.
> - $OA = OB$ : le triangle $OAB$ est isocèle en $O$, donc $\widehat{OAB} = \dfrac{180° - 120°}{2} = 30°$.

---

## À retenir

- Angle au centre : sommet au **centre**. Angle inscrit : sommet **sur le cercle**.
- Angle inscrit $= \dfrac{1}{2} \times$ angle au centre qui intercepte le même arc.
- Deux angles inscrits qui interceptent le même arc sont **égaux**.
- Angle inscrit dans un demi-cercle : **angle droit**.
- Dans une démonstration, **nomme toujours l'arc intercepté**.

---

## Exercices d'application

**Exercice 1.** Dans un cercle de centre $O$, $A$, $B$, $M$ sont trois points tels que $\widehat{AMB} = 48°$. Calculer $\widehat{AOB}$, puis les angles du triangle $OAB$.

**Indices.**

- Repère l'arc intercepté par l'angle inscrit $\widehat{AMB}$ et par l'angle au centre $\widehat{AOB}$.
- L'angle au centre est le double de l'angle inscrit. Pour le triangle $OAB$, remarque que $OA$ et $OB$ sont deux rayons.

**Exercice 2.** $A$, $B$, $C$, $D$ sont quatre points d'un cercle, dans cet ordre, avec $\widehat{ACB} = 35°$ et $\widehat{CAD} = 40°$. Calculer $\widehat{ADB}$ et $\widehat{CBD}$.

**Indices.**

- Fais une figure, puis repasse en couleur l'arc intercepté par chaque angle.
- Deux angles inscrits qui interceptent le même arc sont égaux. Quel angle connu intercepte le même arc que $\widehat{ADB}$ ? Et que $\widehat{CBD}$ ?

**Exercice 3.** $[AB]$ est un diamètre d'un cercle de centre $O$, et $C$ est un point du cercle tel que $\widehat{BOC} = 64°$.
1. Calculer $\widehat{BAC}$.
2. Quelle est la nature du triangle $ABC$ ? En déduire $\widehat{ABC}$.

**Indices.**

- 1) $\widehat{BAC}$ est un angle inscrit. Quel angle au centre intercepte le même arc ?
- 2) Que sais-tu d'un triangle inscrit dans un cercle quand un de ses côtés est un diamètre ? Ensuite, la somme des angles fait $180°$.

**Exercice 4.** $ABC$ est un triangle équilatéral inscrit dans un cercle de centre $O$. Calculer $\widehat{BOC}$. $M$ est un point du petit arc $\overset{\frown}{AB}$ : calculer $\widehat{BMC}$.

**Indices.**

- Combien mesure chaque angle d'un triangle équilatéral ? L'angle $\widehat{BAC}$ est inscrit dans le cercle.
- Compare l'arc intercepté par $\widehat{BMC}$ avec celui intercepté par $\widehat{BAC}$.

### Corrigés

**Exercice 1.** $\widehat{AMB}$ (inscrit) et $\widehat{AOB}$ (au centre) interceptent le même arc : $\widehat{AOB} = 2 \times 48° = 96°$. $OAB$ est isocèle en $O$ : $\widehat{OAB} = \widehat{OBA} = \dfrac{180° - 96°}{2} = 42°$.

**Exercice 2.** $\widehat{ACB}$ et $\widehat{ADB}$ interceptent l'arc $\overset{\frown}{AB}$, donc $\widehat{ADB} = 35°$. $\widehat{CAD}$ et $\widehat{CBD}$ interceptent l'arc $\overset{\frown}{CD}$, donc $\widehat{CBD} = 40°$.

**Exercice 3.**
1. $\widehat{BAC}$ est inscrit et intercepte l'arc $\overset{\frown}{BC}$, comme l'angle au centre $\widehat{BOC}$ : $\widehat{BAC} = 32°$.
2. $[AB]$ est un diamètre et $C$ est sur le cercle : $ABC$ est rectangle en $C$. Donc $\widehat{ABC} = 90° - 32° = 58°$.

**Exercice 4.** $\widehat{BAC} = 60°$ intercepte l'arc $\overset{\frown}{BC}$, donc $\widehat{BOC} = 120°$. $M$ est sur le petit arc $\overset{\frown}{AB}$ : l'angle $\widehat{BMC}$ intercepte le même arc $\overset{\frown}{BC}$ que $\widehat{BAC}$, donc $\widehat{BMC} = 60°$.
