---
titre: Dénombrement et probabilités
slug: ts2-maths-denombrement-probabilites-cours
genre: fiche_cours
acces: gratuit
statut: publiee
mode: generee_ia_relue
niveau: terminale
serie: s2
matiere: maths
chapitre: denombrement-probabilites
duree_minutes: 35
validateur: Omar Nguer
valide_le: 2026-12-25
sources: Programme officiel de mathématiques, Terminales S2 et S4 (2006)
---

# Dénombrement et probabilités

Les probabilités mesurent les chances qu'un événement se produise. Pour les calculer, il faut souvent **compter** des cas : c'est le dénombrement, vu en Première, qu'on consolide ici. On ajoute les probabilités conditionnelles, l'indépendance, les variables aléatoires et la loi binomiale. Au bac, l'exercice de probabilités vaut souvent 4 à 5 points. Le programme se limite au cas où l'ensemble des issues est **fini**.

**À la fin du chapitre, tu dois savoir :**

- choisir entre listes, arrangements et combinaisons pour compter ;
- calculer une probabilité en situation d'équiprobabilité ;
- calculer et utiliser une probabilité conditionnelle, et un arbre pondéré ;
- reconnaître des événements indépendants ;
- utiliser la formule des probabilités totales ;
- déterminer la loi, l'espérance, la variance d'une variable aléatoire et sa fonction de répartition ;
- reconnaître et utiliser une loi binomiale.

---

## 1. Dénombrement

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

## 6. Variable aléatoire, loi et fonction de répartition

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

## 7. Espérance, variance et écart-type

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

## 8. Épreuve de Bernoulli et loi binomiale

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

## À retenir

- Successifs avec remise : $n^p$. Successifs sans remise : $A_n^p$. Simultanés : $C_n^p$.
- Équiprobabilité : $p(A) = \dfrac{\text{card}(A)}{\text{card}(\Omega)}$. « Au moins un » : on passe par le contraire.
- $p_B(A) = \dfrac{p(A \cap B)}{p(B)}$ et $p(A \cap B) = p(B)\,p_B(A)$.
- Indépendants : $p(A \cap B) = p(A)\,p(B)$. À ne pas confondre avec incompatibles.
- Probabilités totales : somme des probabilités des chemins qui mènent à $A$.
- $E(X) = \sum x_i p_i$, $V(X) = \sum x_i^2 p_i - E(X)^2$.
- Loi binomiale : $p(X = k) = C_n^k p^k (1 - p)^{n - k}$, $E(X) = np$, $V(X) = np(1 - p)$.

---

## Exercices d'application

**Exercice 1.**
1. Combien de codes à $4$ chiffres (de $0$ à $9$) peut-on former ? Et avec $4$ chiffres tous différents ?
2. Combien de comités de $3$ personnes peut-on former dans une classe de $10$ élèves ?

**Indices.**

- Pose-toi deux questions à chaque fois : l'ordre compte-t-il ? Peut-on répéter ?
- Un code : l'ordre compte (avec répétition, puis sans). Un comité : l'ordre ne compte pas, c'est une combinaison.

**Exercice 2.** Une urne contient $4$ boules blanches et $6$ noires. On tire successivement et sans remise deux boules. On note $B_1$ : « la première est blanche » et $B_2$ : « la seconde est blanche ».
1. Calculer $p(B_1 \cap B_2)$.
2. Calculer $p(B_2)$.
3. La seconde boule est blanche. Quelle est la probabilité que la première l'ait été aussi ?

**Indices.**

- Fais un arbre : au deuxième tirage, il ne reste que $9$ boules, et leur composition dépend du premier tirage.
- 2) La seconde boule peut être blanche de deux façons : additionne les deux chemins. 3) C'est une probabilité conditionnelle : $p_{B_2}(B_1) = \dfrac{p(B_1 \cap B_2)}{p(B_2)}$.

**Exercice 3.** Un joueur lance un dé équilibré. Il gagne $10$ F s'il obtient $6$, gagne $2$ F s'il obtient $5$, et perd $3$ F sinon. On note $X$ son gain algébrique.
1. Donner la loi de $X$.
2. Calculer $E(X)$. Le jeu est-il équitable ?
3. Calculer $V(X)$ et $\sigma(X)$.

**Indices.**

- 1) Liste les valeurs possibles de $X$, puis compte combien de faces du dé donnent chacune. Attention au signe quand il perd.
- 2) $E(X) = \sum x_i\,p_i$, et le jeu est équitable si $E(X) = 0$. 3) $V(X) = E(X^2) - E(X)^2$ et $\sigma(X) = \sqrt{V(X)}$.

**Exercice 4.** On lance $4$ fois une pièce truquée pour laquelle la probabilité d'obtenir « face » est $0{,}6$. On note $X$ le nombre de « face ».
1. Justifier que $X$ suit une loi binomiale dont on précisera les paramètres.
2. Calculer $p(X = 2)$, $p(X \geq 1)$ et $E(X)$.

**Indices.**

- 1) Cherche : combien de répétitions ? Sont-elles indépendantes ? Quel est le succès, et sa probabilité ?
- 2) $p(X = k) = C_n^k\,p^k(1 - p)^{n - k}$. Pour $p(X \geq 1)$, passe par l'événement contraire : « aucune face ».

### Corrigés

**Exercice 1.**
1. Avec répétition possible : $10^4 = 10\,000$ codes. Avec des chiffres distincts : $A_{10}^4 = 10 \times 9 \times 8 \times 7 = 5\,040$ codes.
2. L'ordre ne compte pas : $C_{10}^3 = \dfrac{10 \times 9 \times 8}{3 \times 2 \times 1} = 120$ comités.

**Exercice 2.**
1. $p(B_1 \cap B_2) = \dfrac{4}{10} \times \dfrac{3}{9} = \dfrac{2}{15}$.
2. Probabilités totales avec la partition $\{B_1\,;\bar{B_1}\}$ : $p(B_2) = \dfrac{4}{10} \times \dfrac{3}{9} + \dfrac{6}{10} \times \dfrac{4}{9} = \dfrac{12}{90} + \dfrac{24}{90} = \dfrac{2}{5}$.
3. $p_{B_2}(B_1) = \dfrac{p(B_1 \cap B_2)}{p(B_2)} = \dfrac{2/15}{2/5} = \dfrac{1}{3}$.

**Exercice 3.**
1. $p(X = 10) = \dfrac{1}{6}$, $p(X = 2) = \dfrac{1}{6}$ et $p(X = -3) = \dfrac{4}{6} = \dfrac{2}{3}$.
2. $E(X) = \dfrac{10 + 2 - 3 \times 4}{6} = 0$ : le jeu est équitable.
3. $V(X) = \dfrac{100 + 4 + 9 \times 4}{6} - 0^2 = \dfrac{140}{6} = \dfrac{70}{3} \approx 23{,}33$ et $\sigma(X) = \sqrt{\dfrac{70}{3}} \approx 4{,}83$ F.

**Exercice 4.**
1. On répète $4$ fois, de façon identique et indépendante, une épreuve à deux issues dont le succès (« face ») a la probabilité $0{,}6$. $X$ compte les succès, donc $X$ suit la loi $\mathcal{B}(4\,;0{,}6)$.
2. $p(X = 2) = C_4^2 \times 0{,}6^2 \times 0{,}4^2 = 6 \times 0{,}36 \times 0{,}16 = 0{,}3456$. $p(X \geq 1) = 1 - 0{,}4^4 = 1 - 0{,}0256 = 0{,}9744$. $E(X) = 4 \times 0{,}6 = 2{,}4$.
