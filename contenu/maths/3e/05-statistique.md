---
titre: Statistique
slug: 3e-maths-statistique-cours
genre: fiche_cours
acces: gratuit
statut: publiee
mode: generee_ia_relue
niveau: 3e
serie:
matiere: maths
chapitre: statistique
duree_minutes: 40
validateur: Omar Nguer
valide_le: 2026-12-26
sources: Programmes de mathématiques du premier cycle, Sénégal (2006), fascicule ADEM Dakar
---

# Statistique

Résultats d'un examen, tailles d'élèves, revenus d'une population : quand les données sont nombreuses, il faut les **ranger**, les **représenter** et les **résumer** par quelques nombres. En 3e, on travaille surtout avec des données regroupées en **classes**, et on apprend à trouver la **médiane**.

**À la fin du chapitre, tu dois savoir :**

- dresser un tableau d'effectifs, de fréquences et d'effectifs cumulés ;
- déterminer un mode ou une classe modale, et calculer une moyenne ;
- déterminer une médiane, par le calcul et graphiquement ;
- construire un histogramme, un diagramme circulaire et un polygone des effectifs cumulés.

---

## 1. Vocabulaire et fréquences

- La **population** est l'ensemble étudié ; chaque élément est un **individu**.
- Le **caractère** est ce qu'on observe. Il est **qualitatif** (couleur, langue) ou **quantitatif** (âge, note).
- Un caractère quantitatif est **discret** s'il prend des valeurs isolées (nombre d'enfants), **continu** s'il peut prendre toutes les valeurs d'un intervalle (taille, durée).
- L'**effectif** d'une valeur est le nombre d'individus qui la présentent. L'**effectif total** se note $N$.

$$
\text{fréquence} = \frac{\text{effectif}}{\text{effectif total}} \qquad \text{(souvent en pourcentage)}
$$
La somme des fréquences est $1$, ou $100\,\%$.

---

## 2. Effectifs cumulés

L'**effectif cumulé croissant (ECC)** d'une valeur est la somme de son effectif et de tous ceux des valeurs **inférieures**. L'**effectif cumulé décroissant (ECD)** se calcule en partant de la plus grande valeur. On définit de même les fréquences cumulées.

**Exemple fil rouge n° 1.** Notes sur $20$ obtenues par $25$ élèves :

| Note | $6$ | $8$ | $10$ | $12$ | $14$ | $16$ |
|---|---|---|---|---|---|---|
| Effectif | $3$ | $4$ | $7$ | $6$ | $3$ | $2$ |
| ECC | $3$ | $7$ | $14$ | $20$ | $23$ | $25$ |
| ECD | $25$ | $22$ | $18$ | $11$ | $5$ | $2$ |

**Lecture.** $14$ élèves ont **au plus** $10$, et $18$ élèves ont **au moins** $10$.

---

## 3. Mode, moyenne et médiane d'une série discrète

**Mode.** C'est la valeur qui a le plus grand effectif. Ici, le mode est $10$.

**Moyenne.** On multiplie chaque valeur par son effectif, on ajoute, puis on divise par l'effectif total :
$$
\bar{x} = \frac{n_1x_1 + n_2x_2 + \dots + n_px_p}{N}
$$

> **Exemple.**
> $$
> \bar{x} = \frac{3 \times 6 + 4 \times 8 + 7 \times 10 + 6 \times 12 + 3 \times 14 + 2 \times 16}{25} = \frac{266}{25} = 10{,}64
> $$

**Médiane.** C'est une valeur qui partage la série **rangée dans l'ordre** en deux groupes de même effectif.
- Si $N$ est **impair**, c'est la valeur de rang $\dfrac{N + 1}{2}$.
- Si $N$ est **pair**, on prend la moyenne des valeurs de rangs $\dfrac{N}{2}$ et $\dfrac{N}{2} + 1$.

> **Exemple.** $N = 25$ est impair : la médiane est la $13$e valeur. D'après les ECC, les valeurs de la $8$e à la $14$e sont égales à $10$. La médiane est donc $10$ : au moins la moitié des élèves ont $10$ ou moins, et au moins la moitié ont $10$ ou plus.

---

## 4. Série regroupée en classes

Quand le caractère est continu, on regroupe les valeurs en **classes** $[a\,; b[$, ici de même amplitude.
- **Amplitude** : $b - a$.
- **Centre de la classe** : $\dfrac{a + b}{2}$.
- **Classe modale** : celle qui a le plus grand effectif.
- **Moyenne** : on remplace chaque classe par son **centre**. Le résultat est une valeur approchée.

**Exemple fil rouge n° 2.** Tailles de $40$ élèves, en cm :

| Classe | $[140\,; 150[$ | $[150\,; 160[$ | $[160\,; 170[$ | $[170\,; 180[$ | $[180\,; 190[$ |
|---|---|---|---|---|---|
| Effectif | $4$ | $10$ | $15$ | $8$ | $3$ |
| Centre | $145$ | $155$ | $165$ | $175$ | $185$ |
| ECC | $4$ | $14$ | $29$ | $37$ | $40$ |

La classe modale est $[160\,; 170[$. La moyenne est :
$$
\bar{x} = \frac{4 \times 145 + 10 \times 155 + 15 \times 165 + 8 \times 175 + 3 \times 185}{40} = \frac{6\,560}{40} = 164\ \text{cm}
$$

---

## 5. Médiane d'une série en classes

**Par le graphique.** On trace le **polygone des effectifs cumulés croissants** :
1. on place les points qui ont pour abscisse la **borne supérieure** de chaque classe et pour ordonnée son ECC ;
2. on ajoute le point de départ : borne inférieure de la première classe, ordonnée $0$ ;
3. on relie les points par des segments.

La médiane est l'abscisse du point d'ordonnée $\dfrac{N}{2}$.

![Polygone des effectifs cumulés croissants des tailles, avec la médiane lue pour l'ordonnée 20](/images/cours/3e-polygone-ecc.svg)

**Par le calcul.** On cherche la **classe médiane**, celle où l'ECC atteint $\dfrac{N}{2}$, puis on utilise la proportionnalité (Thalès) sur le segment correspondant.

> **Exemple.** $\dfrac{N}{2} = 20$. L'ECC passe de $14$ à $29$ dans la classe $[160\,; 170[$ : c'est la classe médiane.
>
> | Taille | $160$ | $M$ | $170$ |
> |---|---|---|---|
> | ECC | $14$ | $20$ | $29$ |
>
> $$
> \frac{M - 160}{170 - 160} = \frac{20 - 14}{29 - 14} \qquad \text{donc} \qquad M = 160 + 10 \times \frac{6}{15} = 164\ \text{cm}
> $$
> La moitié des élèves mesurent moins de $164$ cm.

---

## 6. Représentations graphiques

**Diagramme en bâtons** : pour un caractère discret. La hauteur de chaque bâton est proportionnelle à l'effectif.

**Histogramme** : pour des classes. Des rectangles accolés ont pour base les classes. Si les classes ont la **même amplitude**, les hauteurs sont proportionnelles aux effectifs.

![Histogramme des tailles des 40 élèves](/images/cours/3e-histogramme.svg)

**Diagramme circulaire** : chaque secteur a un angle proportionnel à l'effectif :
$$
\text{angle} = \frac{\text{effectif}}{N} \times 360°
$$

> **Exemple.** Pour la classe $[150\,; 160[$ : $\dfrac{10}{40} \times 360 = 90°$. Pour les cinq classes, on trouve $36°$, $90°$, $135°$, $72°$ et $27°$, dont la somme est bien $360°$.

---

## À retenir

- Fréquence $= \dfrac{\text{effectif}}{N}$. ECC : on ajoute les effectifs de gauche à droite.
- Moyenne : somme des produits « effectif $\times$ valeur », divisée par $N$ ; avec des classes, on prend les **centres**.
- Médiane : elle partage la série rangée en deux moitiés. Pour des classes : polygone des ECC ou proportionnalité.
- Polygone des ECC : abscisses = **bornes supérieures** des classes.
- Diagramme circulaire : angle $= \dfrac{\text{effectif}}{N} \times 360°$.

---

## Exercices d'application

**Exercice 1.** Nombre d'enfants dans $20$ familles :

| Enfants | $1$ | $2$ | $3$ | $4$ | $5$ | $6$ |
|---|---|---|---|---|---|---|
| Familles | $2$ | $4$ | $5$ | $5$ | $3$ | $1$ |

1. Dresser le tableau des ECC.
2. Calculer la moyenne et déterminer la médiane.
3. Quel est le pourcentage des familles qui ont au moins $4$ enfants ?

**Indices.**

- 1) Pour les effectifs cumulés croissants, additionne les effectifs au fur et à mesure. Le dernier doit être $20$.
- 2) Moyenne : multiplie chaque valeur par son effectif, additionne, puis divise par $20$. Médiane : cherche la $10$e et la $11$e valeur avec les ECC.
- 3) « Au moins $4$ » veut dire $4$, $5$ ou $6$ enfants.

**Exercice 2.** Durée du trajet domicile-école de $60$ élèves, en minutes :

| Durée | $[0\,; 10[$ | $[10\,; 20[$ | $[20\,; 30[$ | $[30\,; 40[$ |
|---|---|---|---|---|
| Effectif | $12$ | $24$ | $18$ | $6$ |

1. Quelle est la classe modale ? Calculer la durée moyenne.
2. Calculer la durée médiane et l'interpréter.
3. Calculer les angles du diagramme circulaire.

**Indices.**

- 1) La classe modale a le plus grand effectif. Pour la moyenne, remplace chaque classe par son centre ($5$, $15$, $25$, $35$).
- 2) Calcule les ECC et cherche la classe qui contient la $30$e valeur. À l'intérieur de cette classe, utilise la proportionnalité.
- 3) $60$ élèves correspondent à $360°$ : combien de degrés pour un élève ?

**Exercice 3.** Dans un diagramme circulaire qui représente $90$ personnes, le secteur « wolof » a un angle de $160°$ et le secteur « pulaar » un angle de $100°$. Combien de personnes sont concernées par chacun ?

**Indices.**

- Le disque entier, $360°$, représente les $90$ personnes.
- Calcule l'angle qui correspond à une seule personne, puis divise.

### Corrigés

**Exercice 1.**
1. ECC : $2$ ; $6$ ; $11$ ; $16$ ; $19$ ; $20$.
2. $\bar{x} = \dfrac{2 + 8 + 15 + 20 + 15 + 6}{20} = \dfrac{66}{20} = 3{,}3$ enfants. $N = 20$ est pair : la médiane est la moyenne des $10$e et $11$e valeurs, toutes deux égales à $3$. La médiane est $3$.
3. $5 + 3 + 1 = 9$ familles sur $20$, soit $45\,\%$.

**Exercice 2.**
1. Classe modale : $[10\,; 20[$. Somme des produits : $12 \times 5 + 24 \times 15 + 18 \times 25 + 6 \times 35 = 1\,080$. Donc $\bar{x} = \dfrac{1\,080}{60} = 18$ min.
2. ECC : $12$ ; $36$ ; $54$ ; $60$. $\dfrac{N}{2} = 30$, donc la classe médiane est $[10\,; 20[$. $M = 10 + 10 \times \dfrac{30 - 12}{36 - 12} = 10 + 7{,}5 = 17{,}5$ min. La moitié des élèves mettent moins de $17{,}5$ min.
3. $\dfrac{12}{60} \times 360 = 72°$, puis $144°$, $108°$ et $36°$. La somme est $360°$.

**Exercice 3.** Chaque personne correspond à $\dfrac{360}{90} = 4°$. Wolof : $\dfrac{160}{4} = 40$ personnes. Pulaar : $\dfrac{100}{4} = 25$ personnes.
