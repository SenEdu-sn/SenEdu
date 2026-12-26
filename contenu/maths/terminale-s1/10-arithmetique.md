---
titre: Arithmétique
slug: ts1-maths-arithmetique-cours
genre: fiche_cours
acces: gratuit
statut: publiee
mode: generee_ia_relue
niveau: terminale
serie: s1
matiere: maths
chapitre: arithmetique
duree_minutes: 70
validateur: Omar Nguer
valide_le: 2026-12-26
sources: Programme officiel de mathématiques, Terminales S1 et S3 (2006), publié par l'Office du Bac
---

# Arithmétique

L'arithmétique étudie les nombres entiers : divisibilité, restes, nombres premiers. C'est un chapitre **propre à la S1**. Il demande peu de formules, mais un raisonnement soigné. On s'en sert pour les codes secrets, les clés de contrôle (cartes bancaires, codes-barres) et l'informatique, qui compte en base $2$ et en base $16$.

**À la fin du chapitre, tu dois savoir :**

- utiliser la divisibilité et la division euclidienne dans $\mathbb{Z}$ ;
- calculer avec des congruences ;
- écrire un nombre dans une base donnée ;
- calculer un PGCD avec l'algorithme d'Euclide, et un PPCM ;
- utiliser les théorèmes de Bézout et de Gauss ;
- résoudre une équation $ax + by = c$ dans $\mathbb{Z}$ ;
- utiliser la décomposition en facteurs premiers et le petit théorème de Fermat.

---

## 1. Divisibilité dans ℤ

**Définition.** Soient $a$ et $b$ deux entiers relatifs, avec $b \neq 0$. On dit que $b$ **divise** $a$ (ou que $a$ est un **multiple** de $b$) s'il existe un entier $k$ tel que $a = kb$. On note $b \mid a$.

**Propriétés.** Pour des entiers non nuls :
- si $a \mid b$ et $b \mid c$, alors $a \mid c$ ;
- si $d \mid a$ et $d \mid b$, alors $d$ divise toute combinaison $ua + vb$, avec $u$ et $v$ entiers ;
- si $a \mid b$ et $b \mid a$, alors $a = b$ ou $a = -b$.

La deuxième propriété est la plus utilisée : elle permet d'**éliminer** une inconnue.

> **Exemple.** Cherchons les entiers naturels $n$ tels que $n + 2$ divise $3n + 13$. On a $n + 2 \mid 3(n + 2)$, donc $n + 2$ divise la différence $3n + 13 - 3(n + 2) = 7$. Les diviseurs positifs de $7$ sont $1$ et $7$, et $n + 2 \geq 2$, donc $n + 2 = 7$, soit $n = 5$. Vérification : $3 \times 5 + 13 = 28 = 7 \times 4$.

---

## 2. Division euclidienne

**Théorème.** Soit $a$ un entier relatif et $b$ un entier naturel non nul. Il existe un **unique** couple d'entiers $(q\,;r)$ tel que :
$$
a = bq + r \qquad \text{et} \qquad 0 \leq r < b
$$
$q$ est le **quotient** et $r$ le **reste**.

Attention avec les nombres négatifs : le reste est toujours positif ou nul.

> **Exemple.** Division de $-23$ par $5$ : $-23 = 5 \times (-5) + 2$. Le quotient est $-5$ et le reste est $2$ (et non $-3$).

---

## 3. Congruences

**Définition.** Soit $n$ un entier, $n \geq 2$. Deux entiers $a$ et $b$ sont **congrus modulo $n$** si $n$ divise $a - b$, c'est-à-dire s'ils ont le même reste dans la division par $n$. On note $a \equiv b\ [n]$.

En particulier, $n \mid a \iff a \equiv 0\ [n]$.

**Règles de calcul.** Si $a \equiv b\ [n]$ et $c \equiv d\ [n]$, alors :
$$
a + c \equiv b + d\ [n] \qquad ac \equiv bd\ [n] \qquad a^k \equiv b^k\ [n] \ \text{ pour tout } k \in \mathbb{N}
$$
On peut donc additionner, multiplier et élever à une puissance. **Mais on ne peut pas diviser** : $2 \times 3 \equiv 2 \times 0\ [6]$, et pourtant $3 \not\equiv 0\ [6]$.

**Reste d'une grande puissance.** On cherche une puissance congrue à $1$ (ou à $-1$), puis on divise l'exposant.

> **Exemple 1.** Reste de $3^{100}$ dans la division par $7$. On calcule : $3^2 \equiv 2$, $3^3 \equiv 6 \equiv -1$, donc $3^6 \equiv 1\ [7]$. Or $100 = 6 \times 16 + 4$, donc $3^{100} \equiv 3^4 \equiv 81 \equiv 4\ [7]$. Le reste est $4$.
>
> **Exemple 2 (critère de divisibilité).** Comme $10 \equiv 1\ [9]$, on a $10^k \equiv 1\ [9]$ : un nombre est congru modulo $9$ à la somme de ses chiffres. C'est la preuve par $9$.

---

## 4. Systèmes de numération

Soit $b$ un entier, $b \geq 2$. Tout entier naturel non nul $N$ s'écrit de façon unique :
$$
N = a_p b^p + a_{p-1}b^{p-1} + \dots + a_1 b + a_0, \qquad 0 \leq a_i < b,\ a_p \neq 0
$$
On note $N = \overline{a_p a_{p-1}\dots a_1 a_0}^{\,b}$. En base $b$, il y a $b$ chiffres, de $0$ à $b - 1$. En base $16$, on utilise $0, 1, \dots, 9$, puis $A = 10$, $B = 11$, $C = 12$, $D = 13$, $E = 14$ et $F = 15$.

**De la base $b$ à la base $10$ :** on calcule la somme.

**De la base $10$ à la base $b$ :** on fait des divisions successives par $b$ et on lit les restes **de bas en haut**.

> **Exemple 1.** $\overline{1011}^{\,2} = 1 \times 8 + 0 \times 4 + 1 \times 2 + 1 = 11$ et $\overline{2F}^{\,16} = 2 \times 16 + 15 = 47$.
>
> **Exemple 2.** Écrivons $58$ en base $5$ : $58 = 5 \times 11 + 3$, puis $11 = 5 \times 2 + 1$, puis $2 = 5 \times 0 + 2$. Donc $58 = \overline{213}^{\,5}$. Vérification : $2 \times 25 + 1 \times 5 + 3 = 58$.

---

## 5. PGCD et algorithme d'Euclide

Le **PGCD** de deux entiers non tous les deux nuls est leur plus grand diviseur commun. On le note $\text{PGCD}(a\,;b)$ ou $a \wedge b$.

**Propriété.** Si $a = bq + r$, alors $\text{PGCD}(a\,;b) = \text{PGCD}(b\,;r)$.

**Algorithme d'Euclide.** On divise $a$ par $b$, puis $b$ par le reste, puis chaque reste par le suivant, jusqu'à obtenir un reste nul. **Le PGCD est le dernier reste non nul.**

**Propriétés.**
- Les diviseurs communs à $a$ et $b$ sont les diviseurs de leur PGCD.
- $\text{PGCD}(ka\,;kb) = k \times \text{PGCD}(a\,;b)$ pour tout entier naturel non nul $k$.
- Si $d = \text{PGCD}(a\,;b)$, on peut écrire $a = da'$ et $b = db'$ avec $\text{PGCD}(a'\,;b') = 1$. C'est la clé des exercices où l'on cherche deux nombres connaissant leur PGCD.

> **Exemple.** $\text{PGCD}(252\,;198)$ : $252 = 198 \times 1 + 54$ ; $198 = 54 \times 3 + 36$ ; $54 = 36 \times 1 + 18$ ; $36 = 18 \times 2 + 0$. Le PGCD est $18$.

---

## 6. Nombres premiers entre eux : Bézout et Gauss

Deux entiers sont **premiers entre eux** si leur PGCD est $1$.

**Identité de Bézout.** Si $d = \text{PGCD}(a\,;b)$, il existe deux entiers relatifs $u$ et $v$ tels que $au + bv = d$.

**Théorème de Bézout.** $a$ et $b$ sont premiers entre eux **si et seulement si** il existe deux entiers relatifs $u$ et $v$ tels que :
$$
au + bv = 1
$$

**Théorème de Gauss.** Si $a$ divise $bc$ et si $a$ est premier avec $b$, alors $a$ divise $c$.

**Conséquence.** Si $a$ et $b$ divisent $n$ et si $a$ et $b$ sont premiers entre eux, alors $ab$ divise $n$.

> **Exemple 1 (trouver $u$ et $v$).** On remonte l'algorithme d'Euclide. Pour $29$ et $11$ : $29 = 11 \times 2 + 7$ ; $11 = 7 + 4$ ; $7 = 4 + 3$ ; $4 = 3 + 1$. On repart de la fin :
> $$
> 1 = 4 - 3 = 4 - (7 - 4) = 2 \times 4 - 7 = 2(11 - 7) - 7 = 2 \times 11 - 3 \times 7 = 2 \times 11 - 3(29 - 2 \times 11)
> $$
> Donc $29 \times (-3) + 11 \times 8 = 1$.
>
> **Exemple 2.** Pour tout entier $n$, $2n + 1$ et $3n + 1$ sont premiers entre eux, car $3(2n + 1) - 2(3n + 1) = 1$.

---

## 7. Équations ax + by = c dans ℤ

Soient $a$ et $b$ deux entiers non nuls et $d = \text{PGCD}(a\,;b)$.

**Existence.** L'équation $ax + by = c$ a des solutions dans $\mathbb{Z}$ **si et seulement si $d$ divise $c$**. Si c'est le cas, on simplifie par $d$ pour se ramener à $a$ et $b$ premiers entre eux.

**Méthode de résolution :**
1. trouver une **solution particulière** $(x_0\,;y_0)$, évidente ou par l'algorithme d'Euclide ;
2. soustraire : $ax + by = ax_0 + by_0$ donne $a(x - x_0) = b(y_0 - y)$ ;
3. utiliser le **théorème de Gauss** : $b$ divise $a(x - x_0)$ et est premier avec $a$, donc $b$ divise $x - x_0$ ;
4. écrire $x = x_0 + kb$ et $y = y_0 - ka$, avec $k \in \mathbb{Z}$, puis vérifier.

> **Exemple.** Résolvons $5x + 3y = 1$. Solution évidente : $(-1\,;2)$. On obtient $5(x + 1) = 3(2 - y)$. $3$ divise $5(x + 1)$ et est premier avec $5$, donc $3$ divise $x + 1$ : $x = -1 + 3k$. En remplaçant, $2 - y = 5k$, donc $y = 2 - 5k$. $S = \{(-1 + 3k\,;2 - 5k),\ k \in \mathbb{Z}\}$.

---

## 8. Nombres premiers et décomposition

Un entier naturel est **premier** s'il a exactement deux diviseurs positifs : $1$ et lui-même. Les premiers nombres premiers sont $2, 3, 5, 7, 11, 13, 17, 19, 23\dots$ Attention : $1$ n'est pas premier.

**Propriétés.**
- Tout entier $n \geq 2$ a au moins un diviseur premier. Si $n$ n'est pas premier, il en a un tel que $p \leq \sqrt{n}$.
- Il y a une **infinité** de nombres premiers.
- Si $p$ est premier et divise $ab$, alors $p$ divise $a$ ou $p$ divise $b$.

**Test de primalité.** Pour savoir si $n$ est premier, on essaie de le diviser par tous les nombres premiers inférieurs ou égaux à $\sqrt{n}$.

**Théorème.** Tout entier $n \geq 2$ se décompose de façon unique (à l'ordre près) en un produit de facteurs premiers : $n = p_1^{\alpha_1}p_2^{\alpha_2}\dots p_r^{\alpha_r}$.

**Nombre de diviseurs.** $n$ a $(\alpha_1 + 1)(\alpha_2 + 1)\dots(\alpha_r + 1)$ diviseurs positifs.

> **Exemple.** $360 = 2^3 \times 3^2 \times 5$ a $4 \times 3 \times 2 = 24$ diviseurs positifs. $127$ est premier : $\sqrt{127} \approx 11{,}3$, et $127$ n'est divisible ni par $2$, ni par $3$, $5$, $7$ ou $11$.

---

## 9. PPCM

Le **PPCM** de deux entiers naturels non nuls est leur plus petit multiple commun strictement positif. On le note $\text{PPCM}(a\,;b)$ ou $a \vee b$.

**Avec les décompositions :** pour le PGCD, on prend chaque facteur commun avec le **plus petit** exposant ; pour le PPCM, on prend tous les facteurs avec le **plus grand** exposant.

**Relation fondamentale :**
$$
\text{PGCD}(a\,;b) \times \text{PPCM}(a\,;b) = ab
$$

> **Exemple.** $252 = 2^2 \times 3^2 \times 7$ et $198 = 2 \times 3^2 \times 11$. PGCD $= 2 \times 3^2 = 18$ et PPCM $= 2^2 \times 3^2 \times 7 \times 11 = 2\,772$. Vérification : $18 \times 2\,772 = 49\,896 = 252 \times 198$.

---

## 10. Petit théorème de Fermat

**Théorème.** Si $p$ est un nombre premier, alors pour tout entier $a$ :
$$
a^p \equiv a\ [p]
$$
Si de plus $p$ ne divise pas $a$, alors $a^{p-1} \equiv 1\ [p]$.

Il donne directement une puissance congrue à $1$, ce qui accélère le calcul des grandes puissances.

> **Exemple.** Reste de $5^{2026}$ dans la division par $11$. $11$ est premier et ne divise pas $5$, donc $5^{10} \equiv 1\ [11]$. Comme $2026 = 10 \times 202 + 6$, $5^{2026} \equiv 5^6\ [11]$. Or $5^2 \equiv 3$, $5^4 \equiv 9$, donc $5^6 \equiv 27 \equiv 5\ [11]$. Le reste est $5$.

---

## À retenir

- Si $d \mid a$ et $d \mid b$, alors $d \mid ua + vb$ : on s'en sert pour éliminer $n$.
- $a \equiv b\ [n]$ : on additionne, on multiplie, on élève à une puissance, mais **on ne divise pas**.
- Euclide : le PGCD est le dernier reste non nul. En remontant, on trouve $u$ et $v$ de Bézout.
- Bézout : premiers entre eux $\iff au + bv = 1$. Gauss : $a \mid bc$ et $a$ premier avec $b$ donne $a \mid c$.
- $ax + by = c$ : solution particulière, soustraction, Gauss, puis $x = x_0 + kb$ et $y = y_0 - ka$ (avec $a$ et $b$ premiers entre eux).
- $\text{PGCD} \times \text{PPCM} = ab$.
- Fermat : $a^{p-1} \equiv 1\ [p]$ si $p$ est premier et ne divise pas $a$.

---

## Exercices d'application

**Exercice 1.**
1. Déterminer le reste de $2^{2026}$ dans la division par $7$.
2. Montrer que pour tout entier naturel $n$, $3^{2n+1} + 2^{n+2}$ est divisible par $7$.

**Indices.**

- 1) Calcule les restes de $2$, $2^2$, $2^3$ modulo $7$. Dès que tu trouves $1$, divise l'exposant.
- 2) Écris $3^{2n+1} = 3 \times 9^n$. À quoi $9$ est-il congru modulo $7$ ?

**Exercice 2.**
1. À l'aide de l'algorithme d'Euclide, trouver deux entiers $u$ et $v$ tels que $43u - 13v = 1$.
2. Résoudre dans $\mathbb{Z}$ l'équation $43x - 13y = 4$.
3. Un commerçant échange des articles à $43$ F contre des articles à $13$ F et doit ajouter $4$ F en monnaie pour équilibrer. Quel est le plus petit nombre d'articles de chaque sorte ?

**Indices.**

- 1) Écris les divisions successives à partir de $43$ et $13$, puis remonte les égalités. 2) Multiplie par $4$ pour avoir une solution particulière, puis utilise le théorème de Gauss.
- 3) Cherche les plus petites valeurs strictement positives de $x$ et de $y$ parmi les solutions.

**Exercice 3.**
1. Écrire $2026$ en base $5$, puis en base $16$.
2. Dans une base $b$, on a l'égalité $\overline{24}^{\,b} \times \overline{3}^{\,b} = \overline{132}^{\,b}$. Déterminer $b$.

**Indices.**

- 1) Fais des divisions successives et lis les restes de bas en haut. En base $16$, $10$ s'écrit $A$ et $14$ s'écrit $E$.
- 2) Traduis chaque nombre avec des puissances de $b$ : tu obtiens une équation du second degré. $b$ doit être plus grand que tous les chiffres utilisés.

**Exercice 4.** Déterminer les couples d'entiers naturels $(a\,;b)$, avec $a \leq b$, dont le PGCD est $6$ et le PPCM est $180$.

**Indices.**

- Écris $a = 6a'$ et $b = 6b'$ : que peut-on dire de $a'$ et $b'$ ?
- Utilise la relation $\text{PGCD} \times \text{PPCM} = ab$ pour trouver le produit $a'b'$, puis liste les couples possibles.

**Exercice 5.**
1. Montrer que pour tout entier $n$, $n^7 - n$ est divisible par $42$.
2. Résoudre dans $\mathbb{Z}$ le système $\begin{cases} n \equiv 2\ [5] \\ n \equiv 3\ [7] \end{cases}$

**Indices.**

- 1) $42 = 2 \times 3 \times 7$. Montre la divisibilité par chacun de ces nombres premiers, avec le petit théorème de Fermat.
- 2) Écris $n = 2 + 5x$ et $n = 3 + 7y$ : tu obtiens une équation du type $ax + by = c$.

### Corrigés

**Exercice 1.**
1. $2^3 = 8 \equiv 1\ [7]$ et $2026 = 3 \times 675 + 1$, donc $2^{2026} \equiv 2\ [7]$. Le reste est $2$.
2. $9 \equiv 2\ [7]$, donc $3^{2n+1} = 3 \times 9^n \equiv 3 \times 2^n\ [7]$ et $2^{n+2} = 4 \times 2^n$. La somme est congrue à $7 \times 2^n \equiv 0\ [7]$.

**Exercice 2.**
1. $43 = 13 \times 3 + 4$ et $13 = 4 \times 3 + 1$. Donc $1 = 13 - 3 \times 4 = 13 - 3(43 - 3 \times 13) = 10 \times 13 - 3 \times 43$. On a $43 \times (-3) - 13 \times (-10) = 1$ : $u = -3$ et $v = -10$.
2. $(-12\,;-40)$ est une solution particulière. $43(x + 12) = 13(y + 40)$. $13$ divise $43(x + 12)$ et est premier avec $43$, donc $x = -12 + 13k$, puis $y = -40 + 43k$. $S = \{(-12 + 13k\,;-40 + 43k),\ k \in \mathbb{Z}\}$.
3. Pour $k = 1$ : $x = 1$ et $y = 3$. Vérification : $43 - 39 = 4$. Il échange un article à $43$ F contre trois articles à $13$ F et $4$ F de monnaie.

**Exercice 3.**
1. En base $5$ : les restes successifs sont $1$, $0$, $1$, $1$, $3$, donc $2026 = \overline{31101}^{\,5}$. En base $16$ : $2026 = 16 \times 126 + 10$, $126 = 16 \times 7 + 14$, donc $2026 = \overline{7EA}^{\,16}$.
2. $(2b + 4) \times 3 = b^2 + 3b + 2$, soit $b^2 - 3b - 10 = 0$, donc $b = 5$ ou $b = -2$. La base est $b = 5$ (tous les chiffres sont bien inférieurs à $5$).

**Exercice 4.** $a = 6a'$ et $b = 6b'$ avec $a'$ et $b'$ premiers entre eux. $36a'b' = 6 \times 180 = 1\,080$, donc $a'b' = 30$. Avec $a' \leq b'$ : $(1\,;30)$, $(2\,;15)$, $(3\,;10)$ et $(5\,;6)$, tous premiers entre eux. Les couples sont $(6\,;180)$, $(12\,;90)$, $(18\,;60)$ et $(30\,;36)$.

**Exercice 5.**
1. D'après Fermat, $n^7 \equiv n\ [7]$. Modulo $3$ : $n^3 \equiv n$, donc $n^7 = (n^3)^2 \times n \equiv n^2 \times n = n^3 \equiv n\ [3]$. Modulo $2$ : $n^7$ et $n$ ont la même parité. $n^7 - n$ est divisible par $2$, $3$ et $7$, premiers entre eux deux à deux, donc par $42$.
2. $2 + 5x = 3 + 7y$ donne $5x - 7y = 1$. Solution particulière : $(3\,;2)$. $5(x - 3) = 7(y - 2)$ et le théorème de Gauss donnent $x = 3 + 7k$. Donc $n = 2 + 5(3 + 7k) = 17 + 35k$. Les solutions sont les entiers $n \equiv 17\ [35]$.
