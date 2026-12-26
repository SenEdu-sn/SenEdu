---
titre: Fonction exponentielle
slug: ts2-maths-fonction-exponentielle-cours
genre: fiche_cours
acces: gratuit
statut: publiee
mode: generee_ia_relue
niveau: terminale
serie: s2
matiere: maths
chapitre: fonction-exponentielle
duree_minutes: 30
validateur: Omar Nguer
valide_le: 2026-12-25
sources: Programme officiel de mathématiques, Terminales S2 et S4 (2006)
---

# Fonction exponentielle

L'exponentielle est la fonction réciproque du logarithme : tout ce qu'on sait sur $\ln$ se « retourne » pour donner ses propriétés. Elle transforme les sommes en produits et décrit les phénomènes de croissance ou de décroissance rapide (radioactivité, charge d'un condensateur, croissance d'une population). Au bac, le problème mêle très souvent $\ln$ et $\exp$.

**À la fin du chapitre, tu dois savoir :**

- passer de $\ln$ à $\exp$ et inversement ;
- utiliser les propriétés algébriques de l'exponentielle ;
- connaître les limites de $\exp$ et les limites de croissance comparée ;
- résoudre une équation ou une inéquation avec $\exp$ ;
- dériver $e^u$ et étudier une fonction qui contient $\exp$ ;
- trouver une primitive de la forme $u'e^u$.

---

## 1. Définition comme réciproque de ln

On a vu que $\ln$ est continue et strictement croissante sur $]0\,;+\infty[$, et réalise une bijection de $]0\,;+\infty[$ sur $\mathbb{R}$.

**Définition.** La **fonction exponentielle**, notée $\exp$, est la fonction réciproque de $\ln$. Elle est définie sur $\mathbb{R}$, à valeurs dans $]0\,;+\infty[$, et pour tout réel $x$ et tout réel $y > 0$ :
$$
y = \exp(x) \iff x = \ln y
$$

Conséquences :
- $\exp(x) > 0$ pour tout réel $x$ ;
- $\exp(0) = 1$ (car $\ln 1 = 0$) et $\exp(1) = e$ (car $\ln e = 1$) ;
- $\ln\big(\exp(x)\big) = x$ pour tout réel $x$, et $\exp(\ln x) = x$ pour tout $x > 0$.

**La notation $e^x$.** Pour tout rationnel $r$, on a $\ln(e^r) = r$, donc $\exp(r) = e^r$. On étend cette notation à tous les réels : pour tout réel $x$, on écrit $\exp(x) = e^x$.

---

## 2. Propriétés algébriques

Pour tous réels $a$ et $b$, et tout entier relatif $n$ :
$$
e^{a + b} = e^a \times e^b \qquad e^{-a} = \frac{1}{e^a} \qquad e^{a - b} = \frac{e^a}{e^b} \qquad \left(e^a\right)^n = e^{na}
$$

*Pourquoi ?* $\ln\left(e^a \times e^b\right) = \ln(e^a) + \ln(e^b) = a + b = \ln\left(e^{a + b}\right)$, et $\ln$ est une bijection, donc $e^a \times e^b = e^{a + b}$. Les autres formules se démontrent de la même façon.

> **Exemple.** $\dfrac{e^{2x + 1} \times e^{-x}}{e^{x - 2}} = e^{(2x + 1) + (-x) - (x - 2)} = e^3$.

---

## 3. Dérivée, sens de variation et courbe

**Dérivée.** La fonction $\exp$ est dérivable sur $\mathbb{R}$, et elle est égale à sa propre dérivée :
$$
\left(e^x\right)' = e^x
$$
*Pourquoi ?* C'est la réciproque de $\ln$, dont la dérivée $\dfrac{1}{x}$ ne s'annule pas. Par la formule de la dérivée d'une réciproque : $(\exp)'(x) = \dfrac{1}{\ln'(e^x)} = \dfrac{1}{1/e^x} = e^x$.

**Sens de variation.** Comme $e^x > 0$, la fonction $\exp$ est **strictement croissante** sur $\mathbb{R}$. Pour tous réels $a$ et $b$ :
$$
e^a = e^b \iff a = b \qquad\qquad e^a < e^b \iff a < b
$$

**Courbe.** Dans un repère orthonormé, la courbe de $\exp$ est la symétrique de celle de $\ln$ par rapport à la droite $y = x$. Sa tangente au point $(0\,;1)$ a pour équation $y = x + 1$, et la courbe est toujours au-dessus : pour tout réel $x$, $e^x \geq x + 1$.

---

## 4. Limites usuelles et croissances comparées

$$
\lim_{x \to +\infty} e^x = +\infty \qquad\qquad \lim_{x \to -\infty} e^x = 0
$$
L'axe des abscisses (la droite $y = 0$) est asymptote horizontale à la courbe en $-\infty$.

**Croissances comparées.** En $+\infty$, $e^x$ tend vers $+\infty$ beaucoup plus vite que $x$. En $-\infty$, $e^x$ tend vers $0$ « plus vite » que $x$ ne tend vers $-\infty$ :
$$
\lim_{x \to +\infty} \frac{e^x}{x} = +\infty \qquad\qquad \lim_{x \to -\infty} x\,e^x = 0
$$
Plus généralement, pour tout rationnel $r > 0$ : $\displaystyle \lim_{x \to +\infty} \frac{x^r}{e^x} = 0$.

Comme $\dfrac{e^x}{x}$ tend vers $+\infty$ en $+\infty$, la courbe de $\exp$ admet une **branche parabolique de direction l'axe des ordonnées**.

**Limite liée au nombre dérivé en $0$ :**
$$
\lim_{x \to 0} \frac{e^x - 1}{x} = 1
$$

> **Exemple.** En $+\infty$, $e^x - x$ donne la forme $+\infty - \infty$. On factorise par $e^x$ : $e^x - x = e^x\left(1 - \dfrac{x}{e^x}\right)$. Comme $\dfrac{x}{e^x}$ tend vers $0$, la parenthèse tend vers $1$, et la limite vaut $+\infty$.

---

## 5. Équations et inéquations avec exp

**Méthode.**
- $e^{A} = e^{B} \iff A = B$, et $e^{A} < e^{B} \iff A < B$.
- Pour $k > 0$ : $e^x = k \iff x = \ln k$. Pour $k \leq 0$, l'équation $e^x = k$ n'a **pas de solution**, puisque $e^x > 0$.
- Quand $e^{2x}$ et $e^x$ apparaissent ensemble, on pose $X = e^x$ (avec $X > 0$), car $e^{2x} = X^2$.

> **Exemple 1.** Résolvons $e^{2x} - 3e^x + 2 = 0$. Avec $X = e^x$ : $X^2 - 3X + 2 = 0$, d'où $X = 1$ ou $X = 2$. Donc $e^x = 1$ ou $e^x = 2$, c'est-à-dire $x = 0$ ou $x = \ln 2$.
>
> **Exemple 2.** Résolvons $e^{2x - 1} > 3$. Comme $3 = e^{\ln 3}$, l'inéquation équivaut à $2x - 1 > \ln 3$, soit $x > \dfrac{1 + \ln 3}{2}$.

---

## 6. Fonctions de la forme e^u

**Dérivée.** Si $u$ est dérivable sur un intervalle $I$, alors $e^u$ est dérivable sur $I$ et :
$$
\left(e^{u}\right)' = u'\,e^{u}
$$
Comme $e^u > 0$, la dérivée $u'e^u$ a **le même signe que $u'$** : $e^u$ a les mêmes variations que $u$.

> **Exemple 1.** $f(x) = e^{-x^2}$ est définie sur $\mathbb{R}$ et paire. $f'(x) = -2x\,e^{-x^2}$, du signe de $-x$ : $f$ est croissante sur $]-\infty\,;0]$ et décroissante sur $[0\,;+\infty[$, avec un maximum $f(0) = 1$. En $\pm\infty$, $-x^2 \to -\infty$, donc $f(x) \to 0$.
>
> **Exemple 2.** Étudions $f(x) = (x - 1)e^x$ sur $\mathbb{R}$.
> - $f'(x) = e^x + (x - 1)e^x = x\,e^x$, du signe de $x$ : $f$ est décroissante sur $]-\infty\,;0]$ et croissante sur $[0\,;+\infty[$, avec un minimum $f(0) = -1$.
> - En $+\infty$ : $f(x) \to +\infty$ (produit de deux termes qui tendent vers $+\infty$).
> - En $-\infty$ : $f(x) = x\,e^x - e^x$, et les deux termes tendent vers $0$, donc $f(x) \to 0$. L'axe des abscisses est asymptote horizontale en $-\infty$.

---

## 7. Primitives de la forme u'e^u

En lisant la dérivée de $e^u$ à l'envers :

**Propriété.** Si $u$ est dérivable sur un intervalle $I$, une primitive de $u'\,e^{u}$ sur $I$ est $e^{u}$.

En particulier, pour $a \neq 0$, une primitive de $e^{ax + b}$ est $\dfrac{1}{a}e^{ax + b}$.

> **Exemple 1.** $f(x) = 2x\,e^{x^2}$ : avec $u = x^2$ et $u' = 2x$, une primitive est $F(x) = e^{x^2}$.
>
> **Exemple 2.** $g(x) = e^{3x - 1}$ : une primitive est $G(x) = \dfrac{1}{3}e^{3x - 1}$.
>
> **Exemple 3.** $h(x) = x\,e^{-x^2}$. Avec $u = -x^2$ et $u' = -2x$, on écrit $h(x) = -\dfrac{1}{2} \times (-2x)\,e^{-x^2}$, donc $H(x) = -\dfrac{1}{2}e^{-x^2}$.

On rencontre aussi souvent la forme $\dfrac{u'}{u}$ avec une exponentielle : par exemple, une primitive de $\dfrac{e^x}{e^x + 1}$ est $\ln\left(e^x + 1\right)$.

---

## À retenir

- $y = e^x \iff x = \ln y$ (avec $y > 0$). $e^0 = 1$, $e^1 = e$, et $e^x > 0$ pour tout $x$.
- $e^{a + b} = e^a e^b$, $e^{-a} = \dfrac{1}{e^a}$, $\left(e^a\right)^n = e^{na}$.
- $\left(e^x\right)' = e^x$ et $\left(e^u\right)' = u'e^u$, du signe de $u'$.
- Limites : $+\infty$ en $+\infty$, $0$ en $-\infty$. Croissances comparées : $\dfrac{e^x}{x} \to +\infty$ en $+\infty$, $x\,e^x \to 0$ en $-\infty$.
- $e^x = k$ a une solution $\ln k$ si $k > 0$, aucune si $k \leq 0$. Avec $e^{2x}$ et $e^x$, on pose $X = e^x$.
- Une primitive de $u'e^u$ est $e^u$ ; une primitive de $e^{ax + b}$ est $\dfrac{1}{a}e^{ax + b}$.

---

## Exercices d'application

**Exercice 1.** Simplifier $A = \dfrac{e^2 \times e^{-3}}{e^{-1}}$, $B = \ln(e^5) + e^{\ln 3}$ et $C = \left(e^x\right)^2 \times e^{-x}$.

**Indices.**

- Les règles des puissances s'appliquent : $e^a \times e^b = e^{a + b}$, $\dfrac{e^a}{e^b} = e^{a - b}$ et $\left(e^a\right)^b = e^{ab}$.
- $\ln$ et $\exp$ se défont l'une l'autre : $\ln(e^a) = a$ et $e^{\ln a} = a$ pour $a > 0$.

**Exercice 2.** Résoudre dans $\mathbb{R}$ l'équation $e^{2x} - e^x - 6 = 0$.

**Indices.**

- Remarque que $e^{2x} = \left(e^x\right)^2$ et pose $X = e^x$.
- Résous l'équation du second degré en $X$, puis souviens-toi qu'une exponentielle est toujours strictement positive avant de revenir à $x$.

**Exercice 3.** Résoudre dans $\mathbb{R}$ l'inéquation $e^{x + 1} \leq e^{2x - 3}$.

**Indices.**

- La fonction exponentielle est strictement croissante : $e^a \leq e^b$ équivaut à $a \leq b$.
- Il te reste une inéquation du premier degré à résoudre.

**Exercice 4.** Soit $f(x) = (x + 1)e^{-x}$ sur $\mathbb{R}$.
1. Calculer les limites de $f$ en $-\infty$ et en $+\infty$.
2. Calculer $f'(x)$ et dresser le tableau de variations de $f$.

**Indices.**

- 1) En $+\infty$, tu as une forme indéterminée : écris $f(x) = \dfrac{x}{e^x} + \dfrac{1}{e^x}$ et pense à la croissance comparée. En $-\infty$, il n'y a pas de piège.
- 2) Dérive le produit $(x + 1) \times e^{-x}$, avec $\left(e^{-x}\right)' = -e^{-x}$, puis mets $e^{-x}$ en facteur : il est toujours positif.

**Exercice 5.** Déterminer une primitive de chaque fonction sur $\mathbb{R}$.
1. $f(x) = (2x + 1)\,e^{x^2 + x}$
2. $g(x) = \dfrac{e^x}{e^x + 2}$

**Indices.**

- Deux formes à reconnaître : une primitive de $u'e^u$ est $e^u$, une primitive de $\dfrac{u'}{u}$ est $\ln|u|$.
- 1) Dérive $x^2 + x$. 2) Dérive $e^x + 2$.

### Corrigés

**Exercice 1.** $A = e^{2 - 3 - (-1)} = e^0 = 1$. $B = 5 + 3 = 8$. $C = e^{2x} \times e^{-x} = e^x$.

**Exercice 2.** Avec $X = e^x > 0$ : $X^2 - X - 6 = 0$, d'où $X = 3$ ou $X = -2$. La valeur $-2$ est impossible car $e^x > 0$. Donc $e^x = 3$, soit $x = \ln 3$. $S = \{\ln 3\}$.

**Exercice 3.** L'inéquation équivaut à $x + 1 \leq 2x - 3$, soit $x \geq 4$. $S = [4\,;+\infty[$.

**Exercice 4.**
1. En $-\infty$ : $x + 1 \to -\infty$ et $e^{-x} \to +\infty$, donc $f(x) \to -\infty$. En $+\infty$ : $f(x) = \dfrac{x}{e^x} + \dfrac{1}{e^x}$, et les deux termes tendent vers $0$ (croissance comparée), donc $f(x) \to 0$.
2. $f'(x) = e^{-x} - (x + 1)e^{-x} = -x\,e^{-x}$, du signe de $-x$. $f$ est croissante sur $]-\infty\,;0]$ et décroissante sur $[0\,;+\infty[$, avec un maximum $f(0) = 1$.

**Exercice 5.**
1. Avec $u = x^2 + x$ et $u' = 2x + 1$ : $F(x) = e^{x^2 + x}$.
2. Avec $u = e^x + 2 > 0$ et $u' = e^x$, on reconnaît $\dfrac{u'}{u}$ : $G(x) = \ln\left(e^x + 2\right)$.
