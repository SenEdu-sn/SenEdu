---
titre: Fonctions exponentielles et puissances
slug: ts1-maths-fonctions-exponentielles-puissances-cours
genre: fiche_cours
acces: gratuit
statut: publiee
mode: generee_ia_relue
niveau: terminale
serie: s1
matiere: maths
chapitre: fonctions-exponentielles-puissances
duree_minutes: 55
validateur: Omar Nguer
valide_le: 2026-12-26
sources: Programme officiel de mathématiques, Terminales S1 et S3 (2006), publié par l'Office du Bac
---

# Fonctions exponentielles et puissances

L'exponentielle est la fonction réciproque du logarithme : tout ce qu'on sait sur $\ln$ se « retourne » pour donner ses propriétés. En S1, on l'utilise aussi pour définir les fonctions $a^x$ et $x^\alpha$ avec un exposant réel quelconque, et pour étudier des familles de fonctions.

**À la fin du chapitre, tu dois savoir :**

- utiliser les propriétés algébriques et les limites de $\exp$ ;
- résoudre une équation ou une inéquation avec $\exp$ ;
- étudier une fonction de la forme $e^u$ et trouver ses primitives ;
- transformer $a^x$ et $x^\alpha$ en exponentielles, puis les étudier ;
- comparer les croissances de $\ln x$, $x^\alpha$ et $e^x$ ;
- calculer une limite de la forme $u(x)^{v(x)}$.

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

## 8. Exponentielles de base a

**Définition.** Pour $a > 0$ et tout réel $x$, on pose :
$$
a^x = e^{x\ln a}
$$

Les règles de calcul sur les exposants restent vraies : pour $a > 0$, $b > 0$ et $x$, $y$ réels,
$$
a^{x + y} = a^x a^y \qquad a^{-x} = \frac{1}{a^x} \qquad (a^x)^y = a^{xy} \qquad (ab)^x = a^x b^x \qquad \ln(a^x) = x\ln a
$$

**Étude.** $(a^x)' = (\ln a)\,a^x$, du signe de $\ln a$.

| | $0 < a < 1$ | $a > 1$ |
|---|---|---|
| Variations de $a^x$ | strictement décroissante | strictement croissante |
| Limite en $+\infty$ | $0$ | $+\infty$ |
| Limite en $-\infty$ | $+\infty$ | $0$ |

Pour $a \neq 1$, la fonction $x \mapsto a^x$ est la réciproque de $\log_a$ : $y = a^x \iff x = \log_a y$.

> **Exemple.** Résolvons $3^{x} \leq 5$. Comme $\ln$ est croissante, l'inéquation équivaut à $x\ln 3 \leq \ln 5$, soit $x \leq \dfrac{\ln 5}{\ln 3} \approx 1{,}46$.

---

## 9. Fonctions puissances

**Définition.** Pour tout réel $\alpha$ et tout $x > 0$, on pose $x^\alpha = e^{\alpha\ln x}$.

**Dérivée.** $(x^\alpha)' = \dfrac{\alpha}{x}e^{\alpha\ln x} = \alpha\,x^{\alpha - 1}$ : c'est la formule habituelle, valable maintenant pour tout exposant réel. De même, $(u^\alpha)' = \alpha\,u'\,u^{\alpha - 1}$ si $u > 0$.

**Variations et limites.**
- Si $\alpha > 0$ : $x^\alpha$ est strictement croissante, tend vers $0$ en $0^+$ et vers $+\infty$ en $+\infty$.
- Si $\alpha < 0$ : $x^\alpha$ est strictement décroissante, tend vers $+\infty$ en $0^+$ et vers $0$ en $+\infty$.

**Croissances comparées.** Pour tout réel $\alpha > 0$ :
$$
\lim_{x \to +\infty} \frac{\ln x}{x^\alpha} = 0 \qquad \lim_{x \to +\infty} \frac{e^x}{x^\alpha} = +\infty \qquad \lim_{x \to 0^+} x^\alpha\ln x = 0 \qquad \lim_{x \to -\infty} |x|^\alpha e^x = 0
$$
En résumé, en $+\infty$ : **l'exponentielle l'emporte sur les puissances, et les puissances l'emportent sur le logarithme.**

**Limite de $u(x)^{v(x)}$.** On écrit toujours $u(x)^{v(x)} = e^{v(x)\ln u(x)}$, puis on cherche la limite de l'exposant.

> **Exemple.** Calculons $\displaystyle \lim_{x \to +\infty} \left(1 + \frac{1}{x}\right)^x$. On a $\left(1 + \dfrac{1}{x}\right)^x = e^{x\ln\left(1 + \frac{1}{x}\right)}$. En posant $h = \dfrac{1}{x}$, l'exposant vaut $\dfrac{\ln(1 + h)}{h}$, qui tend vers $1$ quand $h \to 0$. La limite est donc $e$.

---

## À retenir

- $y = e^x \iff x = \ln y$ (avec $y > 0$). $e^0 = 1$, $e^1 = e$, et $e^x > 0$ pour tout $x$.
- $e^{a + b} = e^a e^b$, $e^{-a} = \dfrac{1}{e^a}$, $\left(e^a\right)^n = e^{na}$.
- $\left(e^x\right)' = e^x$ et $\left(e^u\right)' = u'e^u$, du signe de $u'$.
- Limites : $+\infty$ en $+\infty$, $0$ en $-\infty$. Croissances comparées : $\dfrac{e^x}{x} \to +\infty$ en $+\infty$, $x\,e^x \to 0$ en $-\infty$.
- $e^x = k$ a une solution $\ln k$ si $k > 0$, aucune si $k \leq 0$. Avec $e^{2x}$ et $e^x$, on pose $X = e^x$.
- Une primitive de $u'e^u$ est $e^u$ ; une primitive de $e^{ax + b}$ est $\dfrac{1}{a}e^{ax + b}$.
- $a^x = e^{x\ln a}$ et $x^\alpha = e^{\alpha\ln x}$ : devant un exposant variable, on **repasse à l'exponentielle**.
- $(a^x)' = (\ln a)\,a^x$ et $(x^\alpha)' = \alpha x^{\alpha - 1}$.
- En $+\infty$ : $e^x$ l'emporte sur $x^\alpha$, qui l'emporte sur $\ln x$.

---

## Exercices d'application

**Exercice 1.** Résoudre dans $\mathbb{R}$ :
1. $4^x - 3 \times 2^x + 2 = 0$ ;
2. $e^x - 6e^{-x} < 1$.

**Indices.**

- 1) Remarque que $4^x = (2^x)^2$ et pose $X = 2^x$.
- 2) Multiplie les deux membres par $e^x$, qui est toujours positif, puis pose $X = e^x$. N'oublie pas que $X > 0$.

**Exercice 2.** Soit $f$ définie sur $]0\,;+\infty[$ par $f(x) = x^x$.
1. Calculer les limites de $f$ en $0^+$ et en $+\infty$. Montrer que $f$ se prolonge par continuité en $0$.
2. Étudier les variations de $f$ et préciser son minimum.
3. La fonction prolongée est-elle dérivable en $0$ ?

**Indices.**

- Commence par écrire $f(x) = e^{x\ln x}$. Tout repose sur la limite de $x\ln x$ en $0^+$.
- 3) Écris le taux d'accroissement et fais apparaître $\dfrac{e^X - 1}{X}$ avec $X = x\ln x$.

**Exercice 3.** Soit $f(x) = \dfrac{\ln x}{x}$ sur $]0\,;+\infty[$.
1. Dresser le tableau de variations de $f$.
2. Sans calculatrice, comparer $e^\pi$ et $\pi^e$.
3. Déterminer les couples d'entiers naturels $(a\,;b)$ tels que $1 \leq a < b$ et $a^b = b^a$.

**Indices.**

- 2) Compare les logarithmes : $\ln(e^\pi) = \pi$ et $\ln(\pi^e) = e\ln\pi$. Fais apparaître $f(\pi)$ et $f(e)$.
- 3) Montre que $a^b = b^a$ équivaut à $f(a) = f(b)$. D'après le tableau de variations, où se trouve forcément $a$ par rapport à $e$ ?

**Exercice 4.** Soit $f(x) = \dfrac{e^x - 1}{e^x + 1}$ sur $\mathbb{R}$.
1. Montrer que $f$ est impaire.
2. Calculer ses limites et interpréter graphiquement.
3. Montrer que $f'(x) = \dfrac{1 - f(x)^2}{2}$ et en déduire les variations de $f$.
4. Montrer que $f$ est une bijection de $\mathbb{R}$ sur un intervalle $J$ et déterminer sa réciproque.

**Indices.**

- 1) Multiplie le numérateur et le dénominateur de $f(-x)$ par $e^x$. 2) En $+\infty$, mets $e^x$ en facteur.
- 3) Calcule séparément $f'(x)$ et $1 - f(x)^2$. 4) Résous l'équation $y = f(x)$ d'inconnue $x$.

**Exercice 5.** Soit $f$ une fonction définie sur $\mathbb{R}$, non nulle, dérivable en $0$, telle que $f(x + y) = f(x)\,f(y)$ pour tous réels $x$ et $y$.
1. Montrer que $f(0) = 1$.
2. On pose $a = f'(0)$. Montrer que $f$ est dérivable sur $\mathbb{R}$ et que $f' = af$.
3. En déduire $f$.

**Indices.**

- 1) Prends $y = 0$ et utilise le fait que $f$ n'est pas la fonction nulle. 2) Mets $f(x)$ en facteur dans $f(x + h) - f(x)$.
- 3) Étudie la fonction $g(x) = f(x)\,e^{-ax}$ : que vaut sa dérivée ?

### Corrigés

**Exercice 1.**
1. Avec $X = 2^x$ : $X^2 - 3X + 2 = 0$, donc $X = 1$ ou $X = 2$, soit $x = 0$ ou $x = 1$. $S = \{0\,;1\}$.
2. En multipliant par $e^x > 0$ : $X^2 - X - 6 < 0$ avec $X = e^x$, soit $-2 < X < 3$. Comme $X > 0$, il reste $e^x < 3$. $S = \,]-\infty\,;\ln 3[$.

**Exercice 2.**
1. $f(x) = e^{x\ln x}$. En $0^+$, $x\ln x \to 0$, donc $f(x) \to 1$ : on prolonge $f$ en posant $f(0) = 1$. En $+\infty$, $x\ln x \to +\infty$, donc $f(x) \to +\infty$.
2. $f'(x) = (\ln x + 1)e^{x\ln x}$, du signe de $\ln x + 1$. $f$ est décroissante sur $\left]0\,;\dfrac{1}{e}\right]$ et croissante sur $\left[\dfrac{1}{e}\,;+\infty\right[$. Son minimum est $f\left(\dfrac{1}{e}\right) = e^{-1/e} \approx 0{,}69$.
3. Pour $0 < x < 1$, $\dfrac{f(x) - 1}{x} = \dfrac{e^{x\ln x} - 1}{x\ln x} \times \ln x$. Le premier facteur tend vers $1$ et $\ln x \to -\infty$ : le taux d'accroissement tend vers $-\infty$. $f$ n'est pas dérivable en $0$ : sa courbe y a une demi-tangente verticale.

**Exercice 3.**
1. $f'(x) = \dfrac{1 - \ln x}{x^2}$ : $f$ est strictement croissante sur $]0\,;e]$ et strictement décroissante sur $[e\,;+\infty[$, avec un maximum $f(e) = \dfrac{1}{e}$.
2. Comme $\pi > e$, $f(\pi) < f(e)$, soit $\dfrac{\ln\pi}{\pi} < \dfrac{1}{e}$, donc $e\ln\pi < \pi$, c'est-à-dire $\ln(\pi^e) < \ln(e^\pi)$. Donc $\pi^e < e^\pi$.
3. $a^b = b^a \iff b\ln a = a\ln b \iff f(a) = f(b)$. Comme $a < b$, les variations de $f$ imposent $a < e < b$, donc $a = 1$ ou $a = 2$. Si $a = 1$ : $f(1) = 0$, or $f(b) > 0$ pour $b > 1$ : impossible. Si $a = 2$ : $f(4) = \dfrac{2\ln 2}{4} = f(2)$, et $f$ est strictement décroissante sur $[e\,;+\infty[$, donc $b = 4$ est la seule solution. Le seul couple est $(2\,;4)$ : $2^4 = 4^2 = 16$.

**Exercice 4.**
1. $f(-x) = \dfrac{e^{-x} - 1}{e^{-x} + 1} = \dfrac{1 - e^x}{1 + e^x} = -f(x)$ : $f$ est impaire.
2. $f(x) = \dfrac{1 - e^{-x}}{1 + e^{-x}}$ tend vers $1$ en $+\infty$. Comme $f$ est impaire, elle tend vers $-1$ en $-\infty$. Les droites $y = 1$ et $y = -1$ sont asymptotes horizontales.
3. $f'(x) = \dfrac{e^x(e^x + 1) - (e^x - 1)e^x}{(e^x + 1)^2} = \dfrac{2e^x}{(e^x + 1)^2}$, et $1 - f(x)^2 = \dfrac{(e^x + 1)^2 - (e^x - 1)^2}{(e^x + 1)^2} = \dfrac{4e^x}{(e^x + 1)^2}$. Donc $f'(x) = \dfrac{1 - f(x)^2}{2} > 0$ : $f$ est strictement croissante.
4. $f$ est continue et strictement croissante : c'est une bijection de $\mathbb{R}$ sur $J = \,]-1\,;1[$. $y = \dfrac{e^x - 1}{e^x + 1}$ donne $e^x(1 - y) = 1 + y$, donc $x = \ln\left(\dfrac{1 + y}{1 - y}\right)$. La réciproque est $f^{-1}(x) = \ln\left(\dfrac{1 + x}{1 - x}\right)$ sur $]-1\,;1[$.

**Exercice 5.**
1. Il existe $x_0$ tel que $f(x_0) \neq 0$. $f(x_0) = f(x_0 + 0) = f(x_0)f(0)$, donc $f(0) = 1$.
2. $\dfrac{f(x + h) - f(x)}{h} = f(x) \times \dfrac{f(h) - 1}{h} = f(x) \times \dfrac{f(h) - f(0)}{h}$, qui tend vers $f(x) \times a$ quand $h \to 0$. Donc $f$ est dérivable en tout $x$ et $f'(x) = a\,f(x)$.
3. $g(x) = f(x)e^{-ax}$ a pour dérivée $\big(f'(x) - af(x)\big)e^{-ax} = 0$ : $g$ est constante, égale à $g(0) = 1$. Donc $f(x) = e^{ax}$.
