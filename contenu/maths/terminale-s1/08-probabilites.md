---
titre: Probabilités
slug: ts1-maths-probabilites-cours
genre: fiche_cours
acces: gratuit
statut: publiee
mode: generee_ia_relue
niveau: terminale
serie: s1
matiere: maths
chapitre: probabilites
duree_minutes: 55
validateur: Omar Nguer
valide_le: 2026-12-26
sources: Programme officiel de mathématiques, Terminales S1 et S3 (2006), publié par l'Office du Bac
---

# Probabilités

Les probabilités mesurent les chances qu'un événement se produise. En S1, l'exercice de probabilités est souvent mêlé à un autre chapitre : suites, nombres complexes, transformations du plan ou logarithme pour trouver un nombre d'épreuves. Le dénombrement, vu en Première, sert d'outil de calcul : on le rappelle au début.

**À la fin du chapitre, tu dois savoir :**

- calculer une probabilité en situation d'équiprobabilité ;
- utiliser les probabilités conditionnelles, l'indépendance et un arbre pondéré ;
- utiliser la formule des probabilités totales, y compris avec une suite ;
- déterminer la loi d'une variable aléatoire, sa fonction de répartition, son espérance et sa variance ;
- reconnaître et utiliser une loi binomiale ;
- trouver le nombre d'épreuves nécessaire pour dépasser une probabilité donnée.

---

## 1. Rappels de Première : dénombrer

**Principe multiplicatif.** Si un choix se fait en plusieurs étapes, avec $n_1$ possibilités pour la première, $n_2$ pour la deuxième, etc., le nombre total de possibilités est $n_1 \times n_2 \times \dots$

Pour choisir $p$ éléments parmi $n$ :

| Situation | Ordre | Répétition | Nombre | Formule |
|---|---|---|---|---|
| Tirages **successifs avec remise** | compte | possible | $p$-listes | $n^p$ |
| Tirages **successifs sans remise** | compte | impossible | arrangements | $A_n^p = \dfrac{n!}{(n - p)!}$ |
| Tirages **simultanés** | ne compte pas | impossible | combinaisons | $C_n^p = \dfrac{n!}{p!\,(n - p)!}$ |

Rappel : $n! = n \times (n - 1) \times \dots \times 2 \times 1$, avec $0! = 1$. Le nombre de façons de ranger $n$ objets est $n!$ (ce sont les **permutations**).

**Propriétés des combinaisons :** $C_n^0 = C_n^n = 1$, $C_n^p = C_n^{n - p}$, et $C_n^p = C_{n-1}^{p-1} + C_{n-1}^{p}$ (triangle de Pascal).

> **Exemple.** Une urne contient $5$ boules rouges et $3$ boules noires. On tire **simultanément** $3$ boules.
> - Nombre de tirages possibles : $C_8^3 = \dfrac{8 \times 7 \times 6}{3 \times 2 \times 1} = 56$.
> - Tirages avec exactement $2$ rouges : on choisit $2$ rouges parmi $5$ et $1$ noire parmi $3$, soit $C_5^2 \times C_3^1 = 10 \times 3 = 30$.

---

## 2. Vocabulaire et équiprobabilité

- L'**univers** $\Omega$ est l'ensemble (fini) des issues possibles. Un **événement** est une partie de $\Omega$.
- $\bar{A}$ est l'**événement contraire** de $A$. $A \cap B$ se lit « $A$ et $B$ », $A \cup B$ se lit « $A$ ou $B$ ».
- $A$ et $B$ sont **incompatibles** si $A \cap B = \varnothing$ : ils ne peuvent pas se produire en même temps.

**Propriétés d'une probabilité $p$ :**
$$
p(\Omega) = 1 \qquad p(\bar{A}) = 1 - p(A) \qquad p(A \cup B) = p(A) + p(B) - p(A \cap B)
$$
Si $A$ et $B$ sont incompatibles, $p(A \cup B) = p(A) + p(B)$.

**Équiprobabilité.** Si toutes les issues ont la même probabilité (dé équilibré, tirage « au hasard »…), alors :
$$
p(A) = \frac{\text{card}(A)}{\text{card}(\Omega)} = \frac{\text{nombre de cas favorables}}{\text{nombre de cas possibles}}
$$

> **Exemple (suite).** Les $56$ tirages sont équiprobables.
> - $p(\text{exactement 2 rouges}) = \dfrac{30}{56} = \dfrac{15}{28}$.
> - « Au moins une noire » est le contraire de « $3$ rouges », qui compte $C_5^3 = 10$ tirages. Donc $p(\text{au moins une noire}) = 1 - \dfrac{10}{56} = \dfrac{23}{28}$.
>
> Le mot « **au moins** » doit faire penser à l'événement contraire.

---

## 3. Probabilité conditionnelle

**Définition.** Soit $B$ un événement de probabilité non nulle. La probabilité de $A$ **sachant** $B$ est :
$$
p_B(A) = \frac{p(A \cap B)}{p(B)}
$$
D'où la formule très utilisée : $p(A \cap B) = p(B) \times p_B(A)$.

**Arbre pondéré.** Les probabilités écrites sur les branches qui partent d'un nœud sont des probabilités conditionnelles, et leur somme vaut $1$. La probabilité d'un chemin est le **produit** des probabilités le long du chemin.

> **Exemple.** On tire successivement et sans remise deux boules d'une urne contenant $4$ blanches et $6$ noires. On note $B_1$ : « la première est blanche » et $B_2$ : « la seconde est blanche ». Alors $p(B_1) = \dfrac{4}{10}$ et, une blanche ayant été retirée, $p_{B_1}(B_2) = \dfrac{3}{9}$. Donc :
> $$
> p(B_1 \cap B_2) = \frac{4}{10} \times \frac{3}{9} = \frac{2}{15}
> $$

---

## 4. Indépendance

**Définition.** Deux événements $A$ et $B$ sont **indépendants** si :
$$
p(A \cap B) = p(A) \times p(B)
$$
Si $p(B) \neq 0$, cela revient à dire que $p_B(A) = p(A)$ : savoir que $B$ est réalisé ne change pas la probabilité de $A$.

**Attention à ne pas confondre :** des événements **incompatibles** (qui ne peuvent pas arriver ensemble) ne sont presque jamais indépendants. Si $A$ et $B$ sont incompatibles et de probabilités non nulles, alors $p(A \cap B) = 0 \neq p(A)\,p(B)$.

> **Exemple.** On lance un dé équilibré. $A$ : « le résultat est pair », $B$ : « le résultat est inférieur ou égal à $2$ ». Alors $p(A) = \dfrac{1}{2}$, $p(B) = \dfrac{1}{3}$ et $A \cap B = \{2\}$, donc $p(A \cap B) = \dfrac{1}{6} = \dfrac{1}{2} \times \dfrac{1}{3}$ : $A$ et $B$ sont indépendants.

---

## 5. Formule des probabilités totales

Des événements $B_1, B_2, \dots, B_n$ forment une **partition** de $\Omega$ s'ils sont deux à deux incompatibles, de probabilités non nulles, et si leur réunion est $\Omega$. Le cas le plus courant est la partition $\{B\,;\bar{B}\}$.

**Formule.** Pour tout événement $A$ :
$$
p(A) = p(B_1)\,p_{B_1}(A) + p(B_2)\,p_{B_2}(A) + \dots + p(B_n)\,p_{B_n}(A)
$$
Sur un arbre, cela revient à **additionner les probabilités de tous les chemins qui mènent à $A$**.

> **Exemple (test de dépistage).** Dans une population, $2\,\%$ des personnes sont atteintes d'une maladie (événement $M$). Un test est positif (événement $T$) chez $95\,\%$ des malades et chez $3\,\%$ des personnes saines.
> - Probabilités totales : $p(T) = p(M)\,p_M(T) + p(\bar{M})\,p_{\bar{M}}(T) = 0{,}02 \times 0{,}95 + 0{,}98 \times 0{,}03 = 0{,}0484$.
> - Probabilité d'être malade sachant que le test est positif :
> $$
> p_T(M) = \frac{p(M \cap T)}{p(T)} = \frac{0{,}019}{0{,}0484} \approx 0{,}393
> $$
> Même avec un test positif, la personne n'a qu'environ $39\,\%$ de risque d'être malade, parce que la maladie est rare.

---

## 6. Probabilités et suites

Quand une expérience se répète et que chaque étape dépend de la précédente, on note $p_n$ la probabilité d'un événement à l'étape $n$. La formule des probabilités totales donne $p_{n+1}$ en fonction de $p_n$, souvent sous la forme $p_{n+1} = a\,p_n + b$. On utilise alors une **suite auxiliaire** géométrique, comme au chapitre « Suites numériques ».

> **Exemple.** Un joueur gagne une partie avec la probabilité $0{,}6$ s'il a gagné la précédente, et $0{,}4$ s'il l'a perdue. Soit $p_n$ la probabilité qu'il gagne la partie $n$.
> - Probabilités totales : $p_{n+1} = 0{,}6\,p_n + 0{,}4\,(1 - p_n) = 0{,}2\,p_n + 0{,}4$.
> - La solution de $\ell = 0{,}2\ell + 0{,}4$ est $\ell = 0{,}5$. La suite $v_n = p_n - 0{,}5$ est géométrique de raison $0{,}2$.
> - Donc $p_n = 0{,}5 + 0{,}2^{n-1}(p_1 - 0{,}5)$, qui tend vers $0{,}5$ : à long terme, le résultat de la première partie n'a plus d'influence.

---

## 7. Variable aléatoire, loi et fonction de répartition

Une **variable aléatoire** $X$ associe un nombre réel à chaque issue (un gain, un nombre de succès…). Elle prend des valeurs $x_1, x_2, \dots, x_k$.

**Loi de probabilité.** C'est le tableau des valeurs $x_i$ et des probabilités $p_i = p(X = x_i)$, avec $p_1 + p_2 + \dots + p_k = 1$.

**Fonction de répartition.** C'est la fonction $F$ définie sur $\mathbb{R}$ par $F(x) = p(X \leq x)$. Elle est en escalier : constante entre deux valeurs de $X$, elle « saute » de $p_i$ en chaque valeur $x_i$, part de $0$ et finit à $1$.

> **Exemple.** Reprenons le tirage simultané de $3$ boules parmi $5$ rouges et $3$ noires, et notons $X$ le nombre de boules rouges obtenues.
>
> | $x_i$ | $0$ | $1$ | $2$ | $3$ |
> |---|---|---|---|---|
> | $p(X = x_i)$ | $\dfrac{1}{56}$ | $\dfrac{15}{56}$ | $\dfrac{30}{56}$ | $\dfrac{10}{56}$ |
>
> Par exemple, $p(X = 1) = \dfrac{C_5^1 \times C_3^2}{56} = \dfrac{15}{56}$. La somme des probabilités vaut bien $\dfrac{56}{56} = 1$.
>
> Fonction de répartition : $F(x) = 0$ si $x < 0$ ; $\dfrac{1}{56}$ si $0 \leq x < 1$ ; $\dfrac{16}{56}$ si $1 \leq x < 2$ ; $\dfrac{46}{56}$ si $2 \leq x < 3$ ; $1$ si $x \geq 3$.

---

## 8. Espérance, variance et écart-type

$$
E(X) = \sum_{i=1}^{k} x_i\,p_i \qquad V(X) = \sum_{i=1}^{k} x_i^2\,p_i - E(X)^2 \qquad \sigma(X) = \sqrt{V(X)}
$$

L'**espérance** est la valeur moyenne qu'on obtiendrait en répétant l'expérience un très grand nombre de fois. Dans un jeu, si $X$ est le gain algébrique du joueur, le jeu est **équitable** quand $E(X) = 0$. La **variance** et l'**écart-type** mesurent la dispersion des valeurs autour de l'espérance.

> **Exemple (suite).**
> $$
> E(X) = 0 \times \frac{1}{56} + 1 \times \frac{15}{56} + 2 \times \frac{30}{56} + 3 \times \frac{10}{56} = \frac{105}{56} = \frac{15}{8} = 1{,}875
> $$
> $$
> V(X) = \frac{1 \times 15 + 4 \times 30 + 9 \times 10}{56} - \left(\frac{15}{8}\right)^2 = \frac{225}{56} - \frac{225}{64} = \frac{225}{448} \approx 0{,}502
> $$

---

## 9. Épreuve de Bernoulli et loi binomiale

- Une **épreuve de Bernoulli** est une expérience à deux issues : le **succès**, de probabilité $p$, et l'**échec**, de probabilité $1 - p$.
- Un **schéma de Bernoulli** consiste à répéter $n$ fois la même épreuve de Bernoulli, de façon **identique et indépendante**.

**Théorème.** Si $X$ est le nombre de succès dans un schéma de Bernoulli de paramètres $n$ et $p$, alors $X$ suit la **loi binomiale** $\mathcal{B}(n\,;p)$ : pour tout entier $k$ entre $0$ et $n$,
$$
p(X = k) = C_n^k\,p^k\,(1 - p)^{n - k}
$$
et :
$$
E(X) = np \qquad\qquad V(X) = np(1 - p)
$$

*Pourquoi ce coefficient $C_n^k$ ?* Chaque suite de résultats avec exactement $k$ succès a pour probabilité $p^k(1 - p)^{n - k}$, et il y a $C_n^k$ façons de placer les $k$ succès parmi les $n$ épreuves.

**Pour justifier une loi binomiale,** il faut écrire : on répète $n$ fois, de façon identique et indépendante, une épreuve à deux issues dont le succès a la probabilité $p$, et $X$ compte le nombre de succès.

> **Exemple.** Un QCM comporte $5$ questions, avec $4$ réponses proposées dont une seule est juste. Un élève répond au hasard à chaque question, indépendamment. Le nombre $X$ de bonnes réponses suit la loi $\mathcal{B}\left(5\,;\dfrac{1}{4}\right)$.
> - $p(X = 3) = C_5^3 \left(\dfrac{1}{4}\right)^3 \left(\dfrac{3}{4}\right)^2 = 10 \times \dfrac{1}{64} \times \dfrac{9}{16} = \dfrac{45}{512} \approx 0{,}088$.
> - $p(X \geq 1) = 1 - p(X = 0) = 1 - \left(\dfrac{3}{4}\right)^5 = 1 - \dfrac{243}{1024} = \dfrac{781}{1024} \approx 0{,}763$.
> - $E(X) = 5 \times \dfrac{1}{4} = 1{,}25$ : en moyenne, un peu plus d'une bonne réponse.

---

## 10. Trouver un nombre d'épreuves

On répète $n$ fois, de façon indépendante, une épreuve dont le succès a la probabilité $p$ (avec $0 < p < 1$). La probabilité d'obtenir **au moins un succès** est :
$$
p_n = 1 - (1 - p)^n
$$
On demande souvent le plus petit $n$ tel que $p_n \geq s$ (par exemple $s = 0{,}99$). On résout $(1 - p)^n \leq 1 - s$ avec $\ln$ :
$$
n \geq \frac{\ln(1 - s)}{\ln(1 - p)}
$$
L'inégalité change de sens, car $\ln(1 - p) < 0$.

> **Exemple.** On lance une pièce équilibrée. Pour être sûr à au moins $99\,\%$ d'obtenir au moins une fois « pile », il faut $\left(\dfrac{1}{2}\right)^n \leq 0{,}01$, soit $n \geq \dfrac{\ln 0{,}01}{\ln 0{,}5} \approx 6{,}6$ : il faut au moins $7$ lancers.

---

## À retenir

- Successifs avec remise : $n^p$. Successifs sans remise : $A_n^p$. Simultanés : $C_n^p$.
- Équiprobabilité : $p(A) = \dfrac{\text{card}(A)}{\text{card}(\Omega)}$. « Au moins un » : on passe par le contraire.
- $p_B(A) = \dfrac{p(A \cap B)}{p(B)}$ et $p(A \cap B) = p(B)\,p_B(A)$.
- Indépendants : $p(A \cap B) = p(A)\,p(B)$. À ne pas confondre avec incompatibles.
- Probabilités totales : somme des probabilités des chemins qui mènent à $A$.
- $E(X) = \sum x_i p_i$, $V(X) = \sum x_i^2 p_i - E(X)^2$.
- Loi binomiale : $p(X = k) = C_n^k p^k (1 - p)^{n - k}$, $E(X) = np$, $V(X) = np(1 - p)$.
- Étapes qui dépendent les unes des autres : $p_{n+1} = a\,p_n + b$, puis suite auxiliaire.
- Au moins un succès en $n$ épreuves : $1 - (1 - p)^n$ ; pour trouver $n$, on utilise $\ln$.

---

## Exercices d'application

**Exercice 1.** Une usine a deux machines. La machine $A$ fabrique $60\,\%$ des pièces, dont $2\,\%$ sont défectueuses. La machine $B$ fabrique le reste, dont $5\,\%$ sont défectueuses. On choisit une pièce au hasard.
1. Calculer la probabilité qu'elle soit défectueuse.
2. Elle est défectueuse. Quelle est la probabilité qu'elle vienne de la machine $A$ ?

**Indices.**

- Fais un arbre avec d'abord la machine, puis l'état de la pièce. Deux chemins mènent à « défectueuse ».
- 2) C'est une probabilité conditionnelle : divise la probabilité du bon chemin par le résultat de la question 1.

**Exercice 2.** Dans une ville, s'il fait beau un jour, il fait beau le lendemain avec la probabilité $0{,}7$. S'il ne fait pas beau, il fait beau le lendemain avec la probabilité $0{,}2$. Il fait beau le jour $1$. On note $p_n$ la probabilité qu'il fasse beau le jour $n$.
1. Montrer que $p_{n+1} = 0{,}5\,p_n + 0{,}2$.
2. Exprimer $p_n$ en fonction de $n$ et calculer sa limite.

**Indices.**

- 1) Applique la formule des probabilités totales avec la partition « beau le jour $n$ » / « pas beau le jour $n$ ».
- 2) Cherche $\ell$ tel que $\ell = 0{,}5\ell + 0{,}2$, puis étudie la suite $v_n = p_n - \ell$. Que vaut $p_1$ ?

**Exercice 3.** Une urne contient $6$ jetons : trois portent le nombre $0$, deux le nombre $1$ et un le nombre $5$. On tire simultanément deux jetons et on note $X$ la somme des nombres obtenus.
1. Déterminer la loi de $X$.
2. Calculer $E(X)$ et $V(X)$.
3. Déterminer la fonction de répartition de $X$.

**Indices.**

- 1) Combien y a-t-il de tirages de deux jetons parmi six ? Fais la liste des sommes possibles ($0$, $1$, $2$, $5$, $6$) et compte les tirages pour chacune.
- 2) $V(X) = E(X^2) - E(X)^2$. 3) Ajoute les probabilités au fur et à mesure : $F$ est constante entre deux valeurs de $X$.

**Exercice 4.** On choisit au hasard un nombre $a$ dans $\{1\,;-1\,;i\,;-i\,;2\,;1 + i\}$ et, indépendamment, un nombre $b$ dans $\{0\,;1 + i\}$. On considère la transformation $s$ du plan complexe d'écriture $z' = az + b$. Calculer la probabilité que $s$ soit :
1. une translation (éventuellement de vecteur nul) ;
2. une isométrie ;
3. une homothétie de rapport différent de $1$.
4. Sachant que $s$ est une isométrie, quelle est la probabilité que ce soit une translation ?

**Indices.**

- La nature de $s$ dépend surtout de $a$ : relis le tableau du chapitre « Similitudes planes directes ». Il y a $12$ couples $(a\,;b)$ équiprobables.
- 2) $s$ est une isométrie si $|a| = 1$. 3) $s$ est une homothétie si $a$ est réel et différent de $1$. 4) Utilise $p_I(T) = \dfrac{p(T \cap I)}{p(I)}$.

**Exercice 5.** On lance un dé équilibré $n$ fois de suite.
1. Pour $n = 4$, on note $X$ le nombre de $6$ obtenus. Donner la loi de $X$, puis calculer $p(X = 2)$ et $E(X)$.
2. Quelle est la plus petite valeur de $n$ pour être sûr à au moins $99\,\%$ d'obtenir au moins un $6$ ?

**Indices.**

- 1) Quelle est l'épreuve répétée ? Quel est le succès, et sa probabilité ? Utilise $p(X = k) = C_n^k\,p^k(1 - p)^{n-k}$.
- 2) Passe par l'événement contraire : « aucun $6$ ». Résous l'inéquation avec $\ln$, en faisant attention au sens.

### Corrigés

**Exercice 1.**
1. $p(D) = 0{,}6 \times 0{,}02 + 0{,}4 \times 0{,}05 = 0{,}012 + 0{,}020 = 0{,}032$.
2. $p_D(A) = \dfrac{0{,}012}{0{,}032} = 0{,}375$.

**Exercice 2.**
1. $p_{n+1} = 0{,}7\,p_n + 0{,}2\,(1 - p_n) = 0{,}5\,p_n + 0{,}2$.
2. $\ell = 0{,}5\ell + 0{,}2$ donne $\ell = 0{,}4$. $v_n = p_n - 0{,}4$ vérifie $v_{n+1} = 0{,}5\,p_n - 0{,}2 = 0{,}5\,v_n$. Avec $p_1 = 1$, $v_1 = 0{,}6$. Donc $p_n = 0{,}4 + 0{,}6 \times 0{,}5^{n-1}$, qui tend vers $0{,}4$.

**Exercice 3.**
1. Il y a $C_6^2 = 15$ tirages équiprobables. Somme $0$ : $C_3^2 = 3$ ; somme $1$ : $3 \times 2 = 6$ ; somme $2$ : $C_2^2 = 1$ ; somme $5$ : $3 \times 1 = 3$ ; somme $6$ : $2 \times 1 = 2$.

| $x_i$ | $0$ | $1$ | $2$ | $5$ | $6$ |
|---|---|---|---|---|---|
| $p(X = x_i)$ | $\dfrac{3}{15}$ | $\dfrac{6}{15}$ | $\dfrac{1}{15}$ | $\dfrac{3}{15}$ | $\dfrac{2}{15}$ |

2. $E(X) = \dfrac{0 + 6 + 2 + 15 + 12}{15} = \dfrac{35}{15} = \dfrac{7}{3}$. $E(X^2) = \dfrac{0 + 6 + 4 + 75 + 72}{15} = \dfrac{157}{15}$, donc $V(X) = \dfrac{157}{15} - \dfrac{49}{9} = \dfrac{226}{45} \approx 5{,}02$.
3. $F(x) = 0$ si $x < 0$ ; $\dfrac{3}{15}$ si $0 \leq x < 1$ ; $\dfrac{9}{15}$ si $1 \leq x < 2$ ; $\dfrac{10}{15}$ si $2 \leq x < 5$ ; $\dfrac{13}{15}$ si $5 \leq x < 6$ ; $1$ si $x \geq 6$.

**Exercice 4.** Il y a $6 \times 2 = 12$ couples équiprobables.
1. $a = 1$ : $2$ couples, $p(T) = \dfrac{2}{12} = \dfrac{1}{6}$.
2. $|a| = 1$ pour $a \in \{1\,;-1\,;i\,;-i\}$ : $8$ couples, $p(I) = \dfrac{8}{12} = \dfrac{2}{3}$.
3. $a = -1$ ou $a = 2$ : $4$ couples, $p(H) = \dfrac{4}{12} = \dfrac{1}{3}$.
4. Une translation est une isométrie, donc $p_I(T) = \dfrac{p(T)}{p(I)} = \dfrac{1/6}{2/3} = \dfrac{1}{4}$.

**Exercice 5.**
1. On répète $4$ fois, de façon identique et indépendante, une épreuve à deux issues dont le succès (« obtenir $6$ ») a la probabilité $\dfrac{1}{6}$ : $X$ suit la loi $\mathcal{B}\left(4\,;\dfrac{1}{6}\right)$. $p(X = 2) = C_4^2\left(\dfrac{1}{6}\right)^2\left(\dfrac{5}{6}\right)^2 = 6 \times \dfrac{25}{1296} = \dfrac{25}{216} \approx 0{,}116$. $E(X) = \dfrac{4}{6} = \dfrac{2}{3}$.
2. $1 - \left(\dfrac{5}{6}\right)^n \geq 0{,}99$ équivaut à $\left(\dfrac{5}{6}\right)^n \leq 0{,}01$, soit $n \geq \dfrac{\ln 0{,}01}{\ln\frac{5}{6}} \approx 25{,}3$. Il faut au moins $26$ lancers.
