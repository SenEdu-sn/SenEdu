---
titre: Vecteurs
slug: 3e-maths-vecteurs-cours
genre: fiche_cours
acces: gratuit
statut: publiee
mode: generee_ia_relue
niveau: 3e
serie:
matiere: maths
chapitre: vecteurs
duree_minutes: 40
validateur: Omar Nguer
valide_le: 2026-12-26
sources: Programmes de mathématiques du premier cycle, Sénégal (2006), fascicule ADEM Dakar
---

# Vecteurs

Pour décrire un déplacement, une longueur ne suffit pas : il faut aussi une direction et un sens. C'est exactement ce que contient un **vecteur**. En 3e, on apprend à soustraire des vecteurs et à les multiplier par un nombre, ce qui permet de démontrer des alignements et des parallélismes.

**À la fin du chapitre, tu dois savoir :**

- reconnaître des vecteurs égaux ou opposés ;
- utiliser la relation de Chasles et la règle du parallélogramme ;
- construire et utiliser le produit d'un vecteur par un réel ;
- démontrer que des points sont alignés ou que des droites sont parallèles ;
- traduire vectoriellement le milieu d'un segment.

---

## 1. Rappels : vecteurs et égalité

Un vecteur $\overrightarrow{AB}$ (avec $A \neq B$) est défini par :
- sa **direction** : celle de la droite $(AB)$ ;
- son **sens** : de $A$ vers $B$ ;
- sa **longueur** (ou norme) : la distance $AB$.

**Vecteurs égaux.** Ils ont la même direction, le même sens et la même longueur.
$$
\overrightarrow{AB} = \overrightarrow{DC} \quad \text{équivaut à} \quad ABCD \text{ est un parallélogramme}
$$
**Attention à l'ordre des lettres :** c'est $\overrightarrow{DC}$, et non $\overrightarrow{CD}$.

**Vecteur nul** : $\overrightarrow{AA} = \vec{0}$. **Vecteur opposé** : $\overrightarrow{BA} = -\overrightarrow{AB}$.

---

## 2. Somme de vecteurs

**Relation de Chasles.** Pour tous points $A$, $B$, $C$ :
$$
\overrightarrow{AB} + \overrightarrow{BC} = \overrightarrow{AC}
$$
L'extrémité du premier doit être l'origine du second.

**Règle du parallélogramme.** Si les vecteurs ont la même origine :
$$
\overrightarrow{AB} + \overrightarrow{AD} = \overrightarrow{AC} \quad \text{où } ABCD \text{ est un parallélogramme}
$$

![Relation de Chasles à gauche, règle du parallélogramme à droite](/images/cours/3e-vecteurs-somme.svg)

> **Exemple.** Simplifier $\overrightarrow{MN} + \overrightarrow{PM} + \overrightarrow{NP}$. On change l'ordre : $\overrightarrow{PM} + \overrightarrow{MN} + \overrightarrow{NP} = \overrightarrow{PN} + \overrightarrow{NP} = \overrightarrow{PP} = \vec{0}$.

---

## 3. Différence de deux vecteurs

Soustraire un vecteur, c'est ajouter son opposé : $\vec{u} - \vec{v} = \vec{u} + (-\vec{v})$. En particulier :
$$
\overrightarrow{AB} - \overrightarrow{AC} = \overrightarrow{CA} + \overrightarrow{AB} = \overrightarrow{CB}
$$

> **Exemple.** $\overrightarrow{AB} - \overrightarrow{DB} + \overrightarrow{DC} = \overrightarrow{AB} + \overrightarrow{BD} + \overrightarrow{DC} = \overrightarrow{AC}$.

---

## 4. Produit d'un vecteur par un réel

Soit $\vec{u}$ un vecteur non nul et $k$ un réel non nul. Le vecteur $k\vec{u}$ a :
- la **même direction** que $\vec{u}$ ;
- le **même sens** si $k > 0$, le **sens contraire** si $k < 0$ ;
- pour longueur $|k|$ fois celle de $\vec{u}$.

Si $k = 0$ ou $\vec{u} = \vec{0}$, alors $k\vec{u} = \vec{0}$.

**Règles de calcul.** Elles ressemblent à celles des nombres :
$$
k(\vec{u} + \vec{v}) = k\vec{u} + k\vec{v} \qquad (k + k')\vec{u} = k\vec{u} + k'\vec{u} \qquad k(k'\vec{u}) = (kk')\vec{u}
$$

**Construire un point.** Pour placer $M$ tel que $\overrightarrow{AM} = -2\overrightarrow{AB}$ : $M$ est sur la droite $(AB)$, de l'autre côté de $A$ par rapport à $B$, et $AM = 2AB$.

> **Exemple.** Réduire $3(\vec{u} - 2\vec{v}) + 2(\vec{u} + 3\vec{v}) = 3\vec{u} - 6\vec{v} + 2\vec{u} + 6\vec{v} = 5\vec{u}$.

---

## 5. Vecteurs colinéaires

Deux vecteurs non nuls $\vec{u}$ et $\vec{v}$ sont **colinéaires** s'ils ont la **même direction**, c'est-à-dire s'il existe un réel $k$ tel que $\vec{v} = k\vec{u}$.

**Deux applications essentielles :**
- $\overrightarrow{AB}$ et $\overrightarrow{CD}$ colinéaires équivaut à $(AB) \parallel (CD)$ ;
- $\overrightarrow{AB}$ et $\overrightarrow{AC}$ colinéaires équivaut à $A$, $B$, $C$ **alignés**.

Un **vecteur directeur** d'une droite est un vecteur non nul qui a la direction de cette droite.

**Vecteurs orthogonaux.** Deux vecteurs non nuls sont orthogonaux si leurs directions sont perpendiculaires.

---

## 6. Milieu et centre de gravité

**Milieu.** $I$ est le milieu de $[AB]$ équivaut à chacune de ces égalités :
$$
\overrightarrow{AI} = \overrightarrow{IB} \qquad \overrightarrow{IA} + \overrightarrow{IB} = \vec{0} \qquad \overrightarrow{AI} = \frac{1}{2}\overrightarrow{AB}
$$
De plus, pour tout point $M$ : $\overrightarrow{MA} + \overrightarrow{MB} = 2\overrightarrow{MI}$.

**Droite des milieux.** Si $I$ est le milieu de $[AB]$ et $J$ celui de $[AC]$, alors $\overrightarrow{BC} = 2\overrightarrow{IJ}$. En effet, $\overrightarrow{IJ} = \overrightarrow{IA} + \overrightarrow{AJ} = \dfrac{1}{2}\overrightarrow{BA} + \dfrac{1}{2}\overrightarrow{AC} = \dfrac{1}{2}\overrightarrow{BC}$.

**Centre de gravité.** Dans un triangle $ABC$, si $A'$ est le milieu de $[BC]$, le centre de gravité $G$ vérifie $\overrightarrow{AG} = \dfrac{2}{3}\overrightarrow{AA'}$.

---

## 7. Méthode : démontrer un alignement

1. Choisir une **origine commune** et deux vecteurs de base, par exemple $\overrightarrow{AB}$ et $\overrightarrow{AC}$.
2. Exprimer les deux vecteurs utiles à l'aide de ceux-là, avec la relation de Chasles.
3. Montrer que l'un est un multiple de l'autre.
4. Conclure par une phrase.

> **Exemple.** $ABC$ est un triangle. $E$ et $F$ vérifient $\overrightarrow{AE} = 2\overrightarrow{AB} + \overrightarrow{AC}$ et $\overrightarrow{AF} = 6\overrightarrow{AB} + 3\overrightarrow{AC}$.
> - $\overrightarrow{AF} = 3(2\overrightarrow{AB} + \overrightarrow{AC}) = 3\overrightarrow{AE}$.
> - $\overrightarrow{AF}$ et $\overrightarrow{AE}$ sont colinéaires et ont le point $A$ en commun, donc $A$, $E$, $F$ sont **alignés**.

---

## À retenir

- Chasles : $\overrightarrow{AB} + \overrightarrow{BC} = \overrightarrow{AC}$. Différence : $\overrightarrow{AB} - \overrightarrow{AC} = \overrightarrow{CB}$.
- $\overrightarrow{AB} = \overrightarrow{DC}$ équivaut à $ABCD$ parallélogramme.
- $\vec{v} = k\vec{u}$ : vecteurs **colinéaires**, donc droites parallèles ou points alignés.
- Milieu : $\overrightarrow{IA} + \overrightarrow{IB} = \vec{0}$ et $\overrightarrow{AI} = \dfrac{1}{2}\overrightarrow{AB}$.
- Ne pas confondre le vecteur $\overrightarrow{AB}$, la distance $AB$ et la droite $(AB)$.

---

## Exercices d'application

**Exercice 1.** Simplifier :
a) $\overrightarrow{AB} + \overrightarrow{CA} + \overrightarrow{BD}$ ; b) $\overrightarrow{MA} - \overrightarrow{MB} - \overrightarrow{CA}$ ; c) $2(\vec{u} + 3\vec{v}) - 3(\vec{u} - \vec{v})$.

**Indices.**

- a) Change l'ordre des vecteurs pour pouvoir utiliser la relation de Chasles : $\overrightarrow{CA} + \overrightarrow{AB} = \overrightarrow{CB}$.
- b) Remplace les soustractions par des additions : $-\overrightarrow{MB} = \overrightarrow{BM}$. c) Développe, puis regroupe les $\vec{u}$ et les $\vec{v}$.

**Exercice 2.** $ABC$ est un triangle. $M$ et $N$ sont tels que $\overrightarrow{AM} = \dfrac{2}{3}\overrightarrow{AB}$ et $\overrightarrow{AN} = \dfrac{2}{3}\overrightarrow{AC}$.
1. Exprimer $\overrightarrow{MN}$ en fonction de $\overrightarrow{BC}$.
2. Que peut-on dire des droites $(MN)$ et $(BC)$ ?

**Indices.**

- 1) Utilise la relation de Chasles pour passer par $A$ : $\overrightarrow{MN} = \overrightarrow{MA} + \overrightarrow{AN}$.
- Remplace chaque vecteur, puis mets $\dfrac{2}{3}$ en facteur. 2) Que veut dire « vecteurs colinéaires » pour les droites ?

**Exercice 3.** $ABCD$ est un parallélogramme. $E$ et $F$ sont tels que $\overrightarrow{BE} = \overrightarrow{AB}$ et $\overrightarrow{DF} = \overrightarrow{AD}$. Démontrer que $C$ est le milieu de $[EF]$.

**Indices.**

- $C$ est le milieu de $[EF]$ si $\overrightarrow{EC} = \overrightarrow{CF}$.
- Exprime ces deux vecteurs avec $\overrightarrow{AB}$ et $\overrightarrow{AD}$ seulement. Dans le parallélogramme, $\overrightarrow{BC} = \overrightarrow{AD}$ et $\overrightarrow{CD} = -\overrightarrow{AB}$.

**Exercice 4.** $ABC$ est un triangle. $\overrightarrow{AD} = 3\overrightarrow{AB}$ et $\overrightarrow{AE} = 3\overrightarrow{AC}$. $I$ est le milieu de $[BC]$ et $J$ celui de $[DE]$. Démontrer que $A$, $I$, $J$ sont alignés.

**Indices.**

- Pour montrer que $A$, $I$, $J$ sont alignés, montre que $\overrightarrow{AI}$ et $\overrightarrow{AJ}$ sont colinéaires.
- $I$ est le milieu de $[BC]$, donc $\overrightarrow{AB} + \overrightarrow{AC} = 2\overrightarrow{AI}$. Écris la même relation avec $J$, puis utilise les égalités de l'énoncé.

### Corrigés

**Exercice 1.**
- a) $\overrightarrow{CA} + \overrightarrow{AB} + \overrightarrow{BD} = \overrightarrow{CD}$.
- b) $\overrightarrow{MA} + \overrightarrow{BM} + \overrightarrow{AC} = \overrightarrow{BM} + \overrightarrow{MA} + \overrightarrow{AC} = \overrightarrow{BC}$.
- c) $2\vec{u} + 6\vec{v} - 3\vec{u} + 3\vec{v} = -\vec{u} + 9\vec{v}$.

**Exercice 2.**
1. $\overrightarrow{MN} = \overrightarrow{MA} + \overrightarrow{AN} = -\dfrac{2}{3}\overrightarrow{AB} + \dfrac{2}{3}\overrightarrow{AC} = \dfrac{2}{3}(\overrightarrow{BA} + \overrightarrow{AC}) = \dfrac{2}{3}\overrightarrow{BC}$.
2. Les vecteurs sont colinéaires, donc $(MN) \parallel (BC)$.

**Exercice 3.** $\overrightarrow{EC} = \overrightarrow{EB} + \overrightarrow{BC} = -\overrightarrow{AB} + \overrightarrow{AD}$. $\overrightarrow{CF} = \overrightarrow{CD} + \overrightarrow{DF} = -\overrightarrow{AB} + \overrightarrow{AD}$. Donc $\overrightarrow{EC} = \overrightarrow{CF}$, et $C$ est le milieu de $[EF]$.

**Exercice 4.** $I$ est le milieu de $[BC]$ : $\overrightarrow{AB} + \overrightarrow{AC} = 2\overrightarrow{AI}$. De même, $\overrightarrow{AD} + \overrightarrow{AE} = 2\overrightarrow{AJ}$. Or $\overrightarrow{AD} + \overrightarrow{AE} = 3(\overrightarrow{AB} + \overrightarrow{AC}) = 6\overrightarrow{AI}$. Donc $\overrightarrow{AJ} = 3\overrightarrow{AI}$ : les vecteurs sont colinéaires, et $A$, $I$, $J$ sont alignés.
