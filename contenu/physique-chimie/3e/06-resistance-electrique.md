---
titre: Résistance électrique
slug: 3e-pc-resistance-electrique-cours
genre: fiche_cours
acces: gratuit
statut: brouillon
mode: generee_ia_relue
niveau: 3e
serie:
matiere: physique-chimie
chapitre: resistance-electrique
duree_minutes: 45
validateur: Omar Nguer
valide_le:
sources: Programmes de sciences physiques du cycle moyen, Sénégal (2008), fascicule ADEM Dakar
---

# Résistance électrique

Pourquoi le fil d'un fer à repasser devient-il brûlant, alors que le cordon qui l'alimente reste presque froid ? Tous deux sont traversés par le même courant, mais ils n'ont pas la même **résistance**. Ce chapitre étudie cette grandeur et la loi la plus utile de l'électricité : la **loi d'Ohm**.

**À la fin du chapitre, tu dois savoir :**

- tracer et exploiter la caractéristique d'un conducteur ohmique ;
- appliquer la loi d'Ohm ;
- calculer la résistance d'un fil ;
- calculer une résistance équivalente, en série et en dérivation ;
- expliquer le rôle d'un rhéostat et d'un potentiomètre.

---

## 1. Conducteur ohmique et résistance

Quand un courant traverse un conducteur, les électrons sont freinés par les atomes. La **résistance** $R$ mesure cette opposition au passage du courant. Son unité est l'**ohm** ($\Omega$).

Un **conducteur ohmique** (ou résistor) est un composant fabriqué pour avoir une résistance donnée.

**Mesure directe :** avec un **ohmmètre**, le composant étant **débranché** du circuit.

---

## 2. Caractéristique et loi d'Ohm

**Expérience.** On fait varier la tension $U$ aux bornes d'un conducteur ohmique, et on mesure l'intensité $I$ :

| $I$ (mA) | $0$ | $40$ | $80$ | $120$ | $160$ |
|---|---|---|---|---|---|
| $U$ (V) | $0$ | $2$ | $4$ | $6$ | $8$ |

La courbe $U = f(I)$, appelée **caractéristique**, est une droite qui passe par l'origine : $U$ est **proportionnelle** à $I$.

![Caractéristique d'un conducteur ohmique : droite passant par l'origine](/images/cours/pc3-caracteristique.svg)

**Loi d'Ohm.** La tension aux bornes d'un conducteur ohmique est égale au produit de sa résistance par l'intensité du courant qui le traverse :
$$
U = R \times I
$$
$U$ en **volts**, $R$ en **ohms**, $I$ en **ampères**. On en déduit $R = \dfrac{U}{I}$ et $I = \dfrac{U}{R}$.

> **Exemple.** Avec le tableau : $R = \dfrac{6}{0{,}120} = 50\ \Omega$. **Pense à convertir** les milliampères en ampères : $120$ mA $= 0{,}120$ A.

---

## 3. Résistance d'un fil

Pour un fil cylindrique homogène, de longueur $\ell$ et de section $s$ :
$$
R = \rho\,\frac{\ell}{s}
$$
$\rho$ (« rhô ») est la **résistivité** du matériau, en $\Omega\cdot\text{m}$ ; $\ell$ est en mètres et $s$ en $\text{m}^2$.

- Plus le fil est **long**, plus sa résistance est grande.
- Plus il est **gros**, plus sa résistance est petite.

| Matériau | Cuivre | Aluminium | Fer | Nichrome |
|---|---|---|---|---|
| $\rho$ ($\Omega\cdot\text{m}$), environ | $1{,}7 \cdot 10^{-8}$ | $2{,}8 \cdot 10^{-8}$ | $1{,}0 \cdot 10^{-7}$ | $1{,}0 \cdot 10^{-6}$ |

Le cuivre sert à faire les fils électriques, le nichrome les résistances chauffantes.

> **Exemple.** Un fil de cuivre de $100$ m a une section de $1{,}5\ \text{mm}^2 = 1{,}5 \cdot 10^{-6}\ \text{m}^2$. $R = 1{,}7 \cdot 10^{-8} \times \dfrac{100}{1{,}5 \cdot 10^{-6}} \approx 1{,}1\ \Omega$.

---

## 4. Association en série

Les conducteurs sont branchés **les uns à la suite des autres**.
- L'intensité est **la même** partout.
- Les tensions **s'ajoutent** : $U = U_1 + U_2$.

**Résistance équivalente :**
$$
R_{eq} = R_1 + R_2
$$

> **Exemple.** $R_1 = 20\ \Omega$ et $R_2 = 30\ \Omega$ en série, sous $12$ V. $R_{eq} = 50\ \Omega$, $I = \dfrac{12}{50} = 0{,}24$ A. $U_1 = 20 \times 0{,}24 = 4{,}8$ V et $U_2 = 30 \times 0{,}24 = 7{,}2$ V. On vérifie : $4{,}8 + 7{,}2 = 12$ V.

---

## 5. Association en dérivation

Les conducteurs ont les **mêmes bornes**.
- La tension est **la même** aux bornes de chacun.
- Les intensités **s'ajoutent** : $I = I_1 + I_2$.

**Résistance équivalente :**
$$
\frac{1}{R_{eq}} = \frac{1}{R_1} + \frac{1}{R_2} \qquad\text{soit, pour deux résistances,}\qquad R_{eq} = \frac{R_1 \times R_2}{R_1 + R_2}
$$
Elle est toujours **plus petite** que la plus petite des deux.

![Deux conducteurs ohmiques en série, puis en dérivation](/images/cours/pc3-associations.svg)

> **Exemple.** Les mêmes conducteurs en dérivation, sous $12$ V. $R_{eq} = \dfrac{20 \times 30}{20 + 30} = 12\ \Omega$. $I_1 = \dfrac{12}{20} = 0{,}6$ A, $I_2 = \dfrac{12}{30} = 0{,}4$ A et $I = 1$ A. On vérifie : $\dfrac{12}{12} = 1$ A.

Dans une maison, les appareils sont branchés en dérivation : ils sont tous sous la même tension et fonctionnent indépendamment.

---

## 6. Rhéostat et potentiomètre

**Rhéostat.** C'est une résistance réglable, grâce à un curseur qui modifie la longueur de fil utilisée. Branché **en série**, il permet de faire **varier l'intensité** dans un circuit.

**Potentiomètre.** Branché aux bornes d'un générateur, il permet d'obtenir une **tension réglable**, de $0$ jusqu'à la tension du générateur. Il se comporte comme deux résistances $R_1$ et $R_2$ en série : on récupère la tension aux bornes de l'une d'elles.
$$
U_1 = \frac{R_1}{R_1 + R_2} \times U
$$
Exemples : réglage du volume d'une radio, variateur de lumière.

> **Exemple.** $R_1 = 60\ \Omega$, $R_2 = 180\ \Omega$ et $U = 12$ V : $U_1 = \dfrac{60}{240} \times 12 = 3$ V.

---

## 7. Sécurité

Le corps humain est conducteur, et sa résistance **diminue beaucoup quand la peau est mouillée**. À tension égale, le courant qui le traverse est alors plus intense, donc plus dangereux.

**Ne touche jamais** un appareil ou un fil électrique avec les mains mouillées. Coupe le disjoncteur avant toute réparation, et n'approche pas d'un fil tombé au sol.

---

## À retenir

- Loi d'Ohm : $U = R\,I$ (volts, ohms, ampères).
- Caractéristique : droite passant par l'origine, dont le coefficient directeur est $R$.
- Fil : $R = \rho\,\dfrac{\ell}{s}$.
- Série : $R_{eq} = R_1 + R_2$, même intensité.
- Dérivation : $\dfrac{1}{R_{eq}} = \dfrac{1}{R_1} + \dfrac{1}{R_2}$, même tension.
- Toujours convertir les mA en A et les $\text{mm}^2$ en $\text{m}^2$.

---

## Exercices d'application

**Exercice 1.** Une lampe de poche est traversée par un courant de $300$ mA sous une tension de $4{,}5$ V. Calculer sa résistance dans ces conditions.

**Indices.**

- Utilise la loi d'Ohm : $U = R \times I$.
- L'intensité doit être en ampères : $1\,000$ mA $= 1$ A.

**Exercice 2.** Un fil de nichrome a une longueur de $2$ m et une section de $0{,}5\ \text{mm}^2$.
1. Calculer sa résistance.
2. Que devient-elle si on double la longueur ? Si on double la section ? Si on double les deux ?

**Indices.**

- 1) $R = \rho\dfrac{L}{s}$. Prends la résistivité $\rho$ du nichrome dans le tableau du cours et convertis la section : $1\ \text{mm}^2 = 10^{-6}\ \text{m}^2$.
- 2) Regarde la formule : la résistance est proportionnelle à la longueur, et inversement proportionnelle à la section.

**Exercice 3.** On dispose de deux conducteurs ohmiques, $R_1 = 60\ \Omega$ et $R_2 = 40\ \Omega$, et d'un générateur de $24$ V.
1. Ils sont montés en série. Calculer l'intensité et la tension aux bornes de chacun.
2. Ils sont montés en dérivation. Calculer l'intensité dans chacun, l'intensité totale et la résistance équivalente.

**Indices.**

- 1) En série, les résistances s'ajoutent et l'intensité est la même partout. Calcule $I$, puis la tension de chaque conducteur avec la loi d'Ohm.
- 2) En dérivation, chaque conducteur a la même tension, celle du générateur. Les intensités s'ajoutent.

**Exercice 4.** Une lampe porte les indications $6$ V ; $0{,}3$ A. On ne dispose que d'une batterie de $12$ V. Quelle résistance faut-il brancher en série avec la lampe pour qu'elle fonctionne normalement ?

**Indices.**

- La lampe a besoin de $6$ V, la batterie en donne $12$. Quelle tension la résistance doit-elle prendre ?
- En série, la résistance est traversée par la même intensité que la lampe. Applique la loi d'Ohm.

### Corrigés

**Exercice 1.** $I = 0{,}300$ A, donc $R = \dfrac{4{,}5}{0{,}300} = 15\ \Omega$.

**Exercice 2.**
1. $s = 0{,}5 \cdot 10^{-6}\ \text{m}^2$, donc $R = 1{,}0 \cdot 10^{-6} \times \dfrac{2}{0{,}5 \cdot 10^{-6}} = 4\ \Omega$.
2. Longueur doublée : $8\ \Omega$. Section doublée : $2\ \Omega$. Les deux doublées : $4\ \Omega$, la résistance ne change pas.

**Exercice 3.**
1. $R_{eq} = 100\ \Omega$ et $I = \dfrac{24}{100} = 0{,}24$ A. $U_1 = 60 \times 0{,}24 = 14{,}4$ V et $U_2 = 40 \times 0{,}24 = 9{,}6$ V.
2. $I_1 = \dfrac{24}{60} = 0{,}4$ A, $I_2 = \dfrac{24}{40} = 0{,}6$ A, $I = 1$ A et $R_{eq} = \dfrac{24}{1} = 24\ \Omega$. Vérification : $\dfrac{60 \times 40}{100} = 24\ \Omega$.

**Exercice 4.** La résistance doit être soumise à $12 - 6 = 6$ V et traversée par $0{,}3$ A : $R = \dfrac{6}{0{,}3} = 20\ \Omega$.
