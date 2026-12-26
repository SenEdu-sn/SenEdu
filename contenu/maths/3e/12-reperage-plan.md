---
titre: Repérage dans le plan
slug: 3e-maths-reperage-plan-cours
genre: fiche_cours
acces: gratuit
statut: publiee
mode: generee_ia_relue
niveau: 3e
serie:
matiere: maths
chapitre: reperage-plan
duree_minutes: 45
validateur: Omar Nguer
valide_le: 2026-12-26
sources: Programmes de mathématiques du premier cycle, Sénégal (2006), fascicule ADEM Dakar
---

# Repérage dans le plan

Un GPS ne connaît que des nombres : c'est avec des **coordonnées** qu'il calcule des distances et des directions. Dans ce chapitre, on transforme des questions de géométrie en calculs. C'est l'exercice de géométrie le plus fréquent au BFEM, et le plus sûr si on connaît les formules.

**À la fin du chapitre, tu dois savoir :**

- calculer les coordonnées d'un vecteur et d'un milieu ;
- calculer une distance dans un repère orthonormé ;
- démontrer un parallélisme, un alignement ou une perpendicularité ;
- déterminer une équation de droite et son coefficient directeur.

---

## 1. Repères et coordonnées d'un point

Un **repère** $(O, \vec{i}, \vec{j})$ est formé d'une origine $O$ et de deux vecteurs non colinéaires. Dire que $M$ a pour coordonnées $(x\,; y)$, c'est dire que $\overrightarrow{OM} = x\vec{i} + y\vec{j}$. $x$ est l'**abscisse**, $y$ l'**ordonnée**.

- Repère **orthogonal** : les axes sont perpendiculaires.
- Repère **orthonormé** : les axes sont perpendiculaires et les deux unités sont égales.

---

## 2. Coordonnées d'un vecteur et d'un milieu

Soit $A(x_A\,; y_A)$ et $B(x_B\,; y_B)$.

**Coordonnées de $\overrightarrow{AB}$** (extrémité moins origine) :
$$
\overrightarrow{AB}\begin{pmatrix} x_B - x_A \\ y_B - y_A \end{pmatrix}
$$

**Milieu $I$ de $[AB]$** (moyenne des coordonnées) :
$$
I\left(\frac{x_A + x_B}{2}\,; \frac{y_A + y_B}{2}\right)
$$

**Opérations.** Avec $\vec{u}\begin{pmatrix} x \\ y \end{pmatrix}$ et $\vec{v}\begin{pmatrix} x' \\ y' \end{pmatrix}$ : $\vec{u} + \vec{v}\begin{pmatrix} x + x' \\ y + y' \end{pmatrix}$ et $k\vec{u}\begin{pmatrix} kx \\ ky \end{pmatrix}$. Deux vecteurs sont **égaux** s'ils ont les mêmes coordonnées.

**Exemple fil rouge.** Dans un repère orthonormé : $A(1\,; 2)$, $B(5\,; 4)$ et $C(3\,; 8)$.

> - $\overrightarrow{AB}\begin{pmatrix} 4 \\ 2 \end{pmatrix}$, $\overrightarrow{AC}\begin{pmatrix} 2 \\ 6 \end{pmatrix}$ et $\overrightarrow{BC}\begin{pmatrix} -2 \\ 4 \end{pmatrix}$.
> - Milieu de $[AC]$ : $I(2\,; 5)$.
> - Point $D$ tel que $ABCD$ soit un parallélogramme : $\overrightarrow{AB} = \overrightarrow{DC}$, donc $3 - x_D = 4$ et $8 - y_D = 2$. On trouve $D(-1\,; 6)$.

![Triangle ABC de l'exemple dans un repère orthonormé, avec le milieu I et le point D](/images/cours/3e-repere.svg)

---

## 3. Distance de deux points

Dans un repère **orthonormé** :
$$
AB = \sqrt{(x_B - x_A)^2 + (y_B - y_A)^2}
$$
C'est le théorème de Pythagore.

> **Exemple fil rouge.** $AB = \sqrt{4^2 + 2^2} = \sqrt{20} = 2\sqrt{5}$, $BC = \sqrt{(-2)^2 + 4^2} = \sqrt{20}$ et $AC = \sqrt{2^2 + 6^2} = \sqrt{40} = 2\sqrt{10}$.
>
> $AB = BC$ et $AB^2 + BC^2 = 40 = AC^2$ : le triangle $ABC$ est **rectangle et isocèle en $B$**.

---

## 4. Colinéarité et orthogonalité

Soit $\vec{u}\begin{pmatrix} x \\ y \end{pmatrix}$ et $\vec{v}\begin{pmatrix} x' \\ y' \end{pmatrix}$.

**Colinéarité** (dans tout repère) :
$$
\vec{u} \text{ et } \vec{v} \text{ sont colinéaires} \quad \text{équivaut à} \quad xy' - yx' = 0
$$

**Orthogonalité** (dans un repère **orthonormé**) :
$$
\vec{u} \text{ et } \vec{v} \text{ sont orthogonaux} \quad \text{équivaut à} \quad xx' + yy' = 0
$$

> **Exemple fil rouge.**
> - $\overrightarrow{AB}\begin{pmatrix} 4 \\ 2 \end{pmatrix}$ et $\overrightarrow{BC}\begin{pmatrix} -2 \\ 4 \end{pmatrix}$ : $4 \times (-2) + 2 \times 4 = 0$. Les vecteurs sont orthogonaux, donc $(AB) \perp (BC)$.
> - Le point $E(9\,; 6)$ est-il sur $(AB)$ ? $\overrightarrow{AE}\begin{pmatrix} 8 \\ 4 \end{pmatrix}$ et $4 \times 4 - 2 \times 8 = 0$ : $A$, $B$, $E$ sont **alignés**.

---

## 5. Équations de droites

Dans un repère, toute droite a une équation :
- de la forme $x = c$ si elle est **parallèle à l'axe des ordonnées** ;
- de la forme $y = ax + b$ sinon : c'est l'**équation réduite**. $a$ est le **coefficient directeur** et $b$ l'**ordonnée à l'origine**.

On peut aussi l'écrire $ax + by + c = 0$ (équation cartésienne). Un point est sur la droite si ses coordonnées **vérifient** l'équation.

**Coefficient directeur** de $(AB)$, si $x_A \neq x_B$ :
$$
a = \frac{y_B - y_A}{x_B - x_A}
$$

**Méthode 1 : avec le coefficient directeur.** On calcule $a$, puis $b$ en remplaçant par les coordonnées d'un point.

> **Exemple fil rouge.** Droite $(AB)$ : $a = \dfrac{4 - 2}{5 - 1} = \dfrac{1}{2}$. Avec $A(1\,; 2)$ : $2 = \dfrac{1}{2} \times 1 + b$, donc $b = \dfrac{3}{2}$. $(AB)$ : $y = \dfrac{1}{2}x + \dfrac{3}{2}$.

**Méthode 2 : avec un vecteur directeur.** $M(x\,; y)$ est sur $(AB)$ équivaut à : $\overrightarrow{AM}$ et $\overrightarrow{AB}$ sont colinéaires.

> **Exemple fil rouge.** $\overrightarrow{AM}\begin{pmatrix} x - 1 \\ y - 2 \end{pmatrix}$ et $\overrightarrow{AB}\begin{pmatrix} 4 \\ 2 \end{pmatrix}$ : $2(x - 1) - 4(y - 2) = 0$, soit $2x - 4y + 6 = 0$, ou $x - 2y + 3 = 0$. C'est la même droite.

---

## 6. Droites parallèles et perpendiculaires

Soit deux droites d'équations $y = ax + b$ et $y = a'x + b'$.
- Elles sont **parallèles** équivaut à $a = a'$.
- Dans un repère **orthonormé**, elles sont **perpendiculaires** équivaut à $a \times a' = -1$.

> **Exemple fil rouge.** Équation de la perpendiculaire à $(AB)$ passant par $C(3\,; 8)$.
> - $a' = -\dfrac{1}{a} = -2$.
> - $8 = -2 \times 3 + b$, donc $b = 14$ : $y = -2x + 14$.
> - Vérification : cette droite passe par $B(5\,; 4)$, car $-10 + 14 = 4$. C'est normal, puisque $(BC) \perp (AB)$.

**Droites particulières d'un triangle $ABC$ :**
- la **médiatrice** de $[AB]$ est perpendiculaire à $(AB)$ et passe par le milieu de $[AB]$ ;
- la **hauteur** issue de $C$ est perpendiculaire à $(AB)$ et passe par $C$ ;
- la **médiane** issue de $C$ passe par $C$ et par le milieu de $[AB]$.

> **Exemple fil rouge.** Le milieu de $[AB]$ est $J(3\,; 3)$.
> - Médiatrice de $[AB]$ : son coefficient est $-2$ et $3 = -2 \times 3 + b$, donc $b = 9$ : $y = -2x + 9$.
> - Hauteur issue de $C$ : c'est la droite $y = -2x + 14$, déjà trouvée.
> - Médiane issue de $C$ : $C(3\,; 8)$ et $J(3\,; 3)$ ont la même abscisse. La droite est parallèle à l'axe des ordonnées : $x = 3$.

---

## À retenir

- $\overrightarrow{AB}$ : extrémité **moins** origine. Milieu : **moyenne** des coordonnées.
- $AB = \sqrt{(x_B - x_A)^2 + (y_B - y_A)^2}$, en repère orthonormé.
- Colinéaires : $xy' - yx' = 0$. Orthogonaux : $xx' + yy' = 0$.
- Droite : $y = ax + b$, avec $a = \dfrac{y_B - y_A}{x_B - x_A}$.
- Parallèles : $a = a'$. Perpendiculaires : $aa' = -1$.

---

## Exercices d'application

Le repère est orthonormé.

**Exercice 1.** On donne $A(-2\,; 1)$, $B(4\,; 3)$ et $C(2\,; -3)$.
1. Calculer les distances $AB$, $AC$ et $BC$. Quelle est la nature du triangle ?
2. Calculer les coordonnées du milieu $K$ de $[BC]$.
3. Calculer les coordonnées de $D$ tel que $ABDC$ soit un parallélogramme. Quelle est sa nature exacte ?

**Indices.**

- 1) $AB = \sqrt{(x_B - x_A)^2 + (y_B - y_A)^2}$. Garde les racines carrées pour comparer. Vérifie aussi si le triangle est rectangle.
- 2) Les coordonnées du milieu sont les moyennes des coordonnées. 3) $ABDC$ est un parallélogramme si $\overrightarrow{AB} = \overrightarrow{CD}$ : attention à l'ordre des lettres.

**Exercice 2.** Les points $E(-1\,; -3)$, $F(1\,; 1)$ et $G(4\,; 7)$ sont-ils alignés ?

**Indices.**

- Trois points sont alignés si $\overrightarrow{EF}$ et $\overrightarrow{EG}$ sont colinéaires.
- Calcule les coordonnées des deux vecteurs, puis vérifie si $xy' - x'y = 0$.

**Exercice 3.** Soit $A(1\,; 4)$, $B(3\,; 0)$ et $C(5\,; 6)$.
1. Déterminer une équation de la droite $(AB)$.
2. Déterminer une équation de la parallèle à $(AB)$ passant par $C$.
3. Déterminer une équation de la médiatrice de $[AB]$. Passe-t-elle par $C$ ?

**Indices.**

- 1) L'équation est $y = ax + b$ avec $a = \dfrac{y_B - y_A}{x_B - x_A}$. Utilise ensuite un des points pour trouver $b$. 2) Deux droites parallèles ont le même coefficient directeur.
- 3) La médiatrice passe par le milieu de $[AB]$ et elle est perpendiculaire à $(AB)$ : le produit des deux coefficients directeurs vaut $-1$.
- Pour savoir si elle passe par $C$, remplace $x$ par $5$ et regarde si tu trouves $6$.

### Corrigés

**Exercice 1.**
1. $AB = \sqrt{36 + 4} = \sqrt{40}$, $AC = \sqrt{16 + 16} = \sqrt{32}$ et $BC = \sqrt{4 + 36} = \sqrt{40}$. $AB = BC$ : le triangle est isocèle en $B$. Il n'est pas rectangle : son angle droit serait en $B$, or $AB^2 + BC^2 = 80 \neq 32$.
2. $K(3\,; 0)$.
3. $ABDC$ parallélogramme : $\overrightarrow{AB} = \overrightarrow{CD}$, donc $x_D - 2 = 6$ et $y_D + 3 = 2$, soit $D(8\,; -1)$. Deux côtés consécutifs, $[AB]$ et $[BD]$, mesurent $AB = \sqrt{40}$ et $BD = AC = \sqrt{32}$ : ils sont différents, donc ce n'est pas un losange. Le triangle $ABC$ n'est pas rectangle en $A$, donc ce n'est pas non plus un rectangle : c'est un parallélogramme quelconque.

**Exercice 2.** $\overrightarrow{EF}\begin{pmatrix} 2 \\ 4 \end{pmatrix}$ et $\overrightarrow{EG}\begin{pmatrix} 5 \\ 10 \end{pmatrix}$ : $2 \times 10 - 4 \times 5 = 0$. Ils sont colinéaires, donc $E$, $F$, $G$ sont alignés.

**Exercice 3.**
1. $a = \dfrac{0 - 4}{3 - 1} = -2$ et $4 = -2 + b$ : $y = -2x + 6$.
2. Même coefficient : $6 = -2 \times 5 + b$, donc $b = 16$ : $y = -2x + 16$.
3. Milieu de $[AB]$ : $(2\,; 2)$. Coefficient : $-\dfrac{1}{-2} = \dfrac{1}{2}$. $2 = \dfrac{1}{2} \times 2 + b$, donc $b = 1$ : $y = \dfrac{1}{2}x + 1$. Pour $x = 5$, on trouve $3{,}5 \neq 6$ : elle ne passe pas par $C$.
