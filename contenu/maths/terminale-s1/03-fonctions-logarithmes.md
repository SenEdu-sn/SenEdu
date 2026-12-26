---
titre: Fonctions logarithmes
slug: ts1-maths-fonctions-logarithmes-cours
genre: fiche_cours
acces: gratuit
statut: publiee
mode: generee_ia_relue
niveau: terminale
serie: s1
matiere: maths
chapitre: fonctions-logarithmes
duree_minutes: 50
validateur: Omar Nguer
valide_le: 2026-12-26
sources: Programme officiel de mathématiques, Terminales S1 et S3 (2006), publié par l'Office du Bac
---

# Fonctions logarithmes

Le logarithme transforme les produits en sommes : c'est ce qui le rend si utile, en mathématiques comme en physique. En S1, il intervient dans presque tous les problèmes, souvent avec des familles de fonctions, des suites ou des équations fonctionnelles. Ce chapitre est aussi la base du suivant, puisque l'exponentielle est la fonction réciproque du logarithme.

**À la fin du chapitre, tu dois savoir :**

- utiliser les propriétés algébriques de $\ln$ ;
- connaître les limites de $\ln$ et les croissances comparées ;
- résoudre une équation, une inéquation ou un système avec $\ln$ ;
- étudier une fonction qui contient $\ln u$ ;
- trouver une primitive de la forme $\dfrac{u'}{u}$ ;
- utiliser les logarithmes de base $a$.

---

## 1. Définition de la fonction ln

La fonction $x \mapsto \dfrac{1}{x}$ est continue sur $]0\,;+\infty[$, donc elle admet des primitives sur cet intervalle.

**Définition.** La **fonction logarithme népérien**, notée $\ln$, est l'unique primitive de $x \mapsto \dfrac{1}{x}$ sur $]0\,;+\infty[$ qui s'annule en $1$.

Conséquences immédiates :
- $\ln$ est définie, continue et dérivable sur $]0\,;+\infty[$ ;
- $\ln 1 = 0$ ;
- pour tout $x > 0$, $(\ln x)' = \dfrac{1}{x}$.

Attention : $\ln x$ n'existe que pour $x > 0$. Toute étude commence donc par la recherche du domaine.

---

## 2. Propriétés algébriques

**Propriété fondamentale.** Pour tous réels $a > 0$ et $b > 0$ :
$$
\ln(ab) = \ln a + \ln b
$$

*Pourquoi ?* Fixons $a > 0$ et posons $g(x) = \ln(ax)$ sur $]0\,;+\infty[$. Alors $g'(x) = \dfrac{a}{ax} = \dfrac{1}{x}$ : $g$ et $\ln$ ont la même dérivée, donc elles diffèrent d'une constante : $\ln(ax) = \ln x + c$. En prenant $x = 1$, on trouve $c = \ln a$.

On en déduit, pour $a > 0$, $b > 0$ et $n$ entier relatif :
$$
\ln\frac{1}{b} = -\ln b \qquad \ln\frac{a}{b} = \ln a - \ln b \qquad \ln(a^n) = n\ln a \qquad \ln\sqrt{a} = \frac{1}{2}\ln a
$$
Plus généralement, $\ln(a^r) = r\ln a$ pour tout rationnel $r$.

> **Exemple 1.** $\ln 12 - \ln 3 + 2\ln\dfrac{1}{2} = \ln\dfrac{12}{3} - 2\ln 2 = \ln 4 - \ln 4 = 0$.
>
> **Exemple 2.** Comme $72 = 2^3 \times 3^2$, on a $\ln 72 = 3\ln 2 + 2\ln 3$.

---

## 3. Dérivée et sens de variation

Comme $(\ln x)' = \dfrac{1}{x} > 0$ sur $]0\,;+\infty[$, la fonction $\ln$ est **strictement croissante**. On en tire, pour $a > 0$ et $b > 0$ :
$$
\ln a = \ln b \iff a = b \qquad\qquad \ln a < \ln b \iff a < b
$$

**Signe de $\ln x$ :** $\ln x < 0$ si $0 < x < 1$, $\ln 1 = 0$, et $\ln x > 0$ si $x > 1$.

**Le nombre $e$.** La fonction $\ln$ est continue et strictement croissante, et ses limites (partie 4) sont $-\infty$ et $+\infty$ : c'est une bijection de $]0\,;+\infty[$ sur $\mathbb{R}$. Il existe donc un unique réel, noté $e$, tel que :
$$
\ln e = 1 \qquad (e \approx 2{,}718)
$$
Et pour tout rationnel $r$, $\ln(e^r) = r\ln e = r$.

**Tangente en $1$ :** $y = \dfrac{1}{1}(x - 1) + \ln 1$, soit $y = x - 1$. La courbe de $\ln$ est toujours en dessous de cette tangente : pour tout $x > 0$, $\ln x \leq x - 1$.

---

## 4. Limites aux bornes

$$
\lim_{x \to +\infty} \ln x = +\infty \qquad\qquad \lim_{x \to 0^+} \ln x = -\infty
$$
La droite d'équation $x = 0$ (l'axe des ordonnées) est donc asymptote verticale à la courbe de $\ln$.

**Croissances comparées.** En $+\infty$, $\ln x$ tend vers $+\infty$ beaucoup moins vite que $x$. En $0$, $x$ « l'emporte » sur $\ln x$ :
$$
\lim_{x \to +\infty} \frac{\ln x}{x} = 0 \qquad\qquad \lim_{x \to 0^+} x\ln x = 0
$$
Plus généralement, pour tout rationnel $r > 0$ : $\displaystyle \lim_{x \to +\infty} \frac{\ln x}{x^r} = 0$ et $\displaystyle \lim_{x \to 0^+} x^r \ln x = 0$.

Comme $\dfrac{\ln x}{x}$ tend vers $0$ en $+\infty$, la courbe de $\ln$ admet une **branche parabolique de direction l'axe des abscisses**.

**Deux limites liées au nombre dérivé en $1$ :**
$$
\lim_{x \to 1} \frac{\ln x}{x - 1} = 1 \qquad\qquad \lim_{x \to 0} \frac{\ln(1 + x)}{x} = 1
$$

> **Exemple.** En $+\infty$, $x - \ln x$ donne la forme $+\infty - \infty$. On factorise par $x$ : $x - \ln x = x\left(1 - \dfrac{\ln x}{x}\right)$. Comme $\dfrac{\ln x}{x}$ tend vers $0$, la parenthèse tend vers $1$, et la limite vaut $+\infty$.

---

## 5. Équations et inéquations avec ln

**Méthode.**
1. **Chercher le domaine** : chaque expression sous un $\ln$ doit être strictement positive.
2. Regrouper les logarithmes avec les propriétés algébriques pour se ramener à $\ln A = \ln B$ ou $\ln A < \ln B$.
3. Utiliser la stricte croissance : $\ln A = \ln B \iff A = B$, et $\ln A < \ln B \iff A < B$.
4. **Garder seulement les solutions qui sont dans le domaine.**

Pour une équation $\ln x = k$ (avec $k$ réel), il existe une unique solution, puisque $\ln$ est une bijection de $]0\,;+\infty[$ sur $\mathbb{R}$. On la note $e^k$ ; c'est l'objet du chapitre suivant, « Fonctions exponentielles et puissances ».

> **Exemple 1.** Résolvons $\ln(2x - 1) = \ln(x + 3)$. Domaine : $2x - 1 > 0$ et $x + 3 > 0$, soit $x > \dfrac{1}{2}$. L'équation équivaut à $2x - 1 = x + 3$, donc $x = 4$, qui est bien dans le domaine. $S = \{4\}$.
>
> **Exemple 2.** Résolvons $\ln(x - 1) + \ln(x + 1) \leq \ln 3$. Domaine : $x > 1$. L'inéquation s'écrit $\ln\big[(x - 1)(x + 1)\big] \leq \ln 3$, soit $x^2 - 1 \leq 3$, soit $x^2 \leq 4$, donc $-2 \leq x \leq 2$. Avec le domaine : $S = \,]1\,;2]$.
>
> **Exemple 3.** Résolvons $(\ln x)^2 - \ln x - 2 = 0$ sur $]0\,;+\infty[$. On pose $X = \ln x$ : $X^2 - X - 2 = 0$ a pour solutions $X = 2$ et $X = -1$. Donc $\ln x = 2$ ou $\ln x = -1$, c'est-à-dire $x = e^2$ ou $x = e^{-1}$.

---

## 6. Étude de fonctions contenant ln

**Dérivée de $\ln u$.** Si $u$ est dérivable et strictement positive sur un intervalle $I$, alors $\ln u$ est dérivable sur $I$ et :
$$
(\ln u)' = \frac{u'}{u}
$$
Si $u$ ne s'annule pas sur $I$ (mais peut être négative), on a de même $\big(\ln|u|\big)' = \dfrac{u'}{u}$.

Les limites se calculent par composition : par exemple, si $u(x)$ tend vers $+\infty$, alors $\ln u(x)$ tend vers $+\infty$ ; si $u(x)$ tend vers $0^+$, alors $\ln u(x)$ tend vers $-\infty$.

> **Exemple 1.** $f(x) = \ln(x^2 + 1)$ est définie sur $\mathbb{R}$ car $x^2 + 1 > 0$. Elle est paire et $f'(x) = \dfrac{2x}{x^2 + 1}$, du signe de $x$ : $f$ est décroissante sur $]-\infty\,;0]$ et croissante sur $[0\,;+\infty[$, avec un minimum $f(0) = 0$.
>
> **Exemple 2.** Étudions $f(x) = x - \ln x$ sur $]0\,;+\infty[$.
> - $f'(x) = 1 - \dfrac{1}{x} = \dfrac{x - 1}{x}$ : $f$ est décroissante sur $]0\,;1]$ et croissante sur $[1\,;+\infty[$.
> - Son minimum vaut $f(1) = 1$.
> - $\displaystyle \lim_{x \to 0^+} f(x) = +\infty$ (car $-\ln x \to +\infty$), et $\displaystyle \lim_{x \to +\infty} f(x) = +\infty$ (exemple de la partie 4).
>
> On en déduit que $f(x) \geq 1 > 0$ pour tout $x > 0$, c'est-à-dire $\ln x < x$.

---

## 7. Primitives de la forme u'/u

En lisant la dérivée de $\ln|u|$ à l'envers :

**Propriété.** Si $u$ est dérivable et ne s'annule pas sur un intervalle $I$, une primitive de $\dfrac{u'}{u}$ sur $I$ est $\ln|u|$. Si $u > 0$ sur $I$, c'est simplement $\ln u$.

En particulier, une primitive de $\dfrac{1}{x}$ est $\ln x$ sur $]0\,;+\infty[$, et $\ln(-x)$ sur $]-\infty\,;0[$.

> **Exemple 1.** $f(x) = \dfrac{2x}{x^2 + 1}$ : avec $u = x^2 + 1 > 0$, une primitive est $F(x) = \ln(x^2 + 1)$.
>
> **Exemple 2.** $g(x) = \dfrac{1}{2x + 3}$ sur $\left]-\dfrac{3}{2}\,;+\infty\right[$. On fait apparaître $u' = 2$ : $g(x) = \dfrac{1}{2} \times \dfrac{2}{2x + 3}$, donc $G(x) = \dfrac{1}{2}\ln(2x + 3)$.
>
> **Exemple 3.** $\tan x = \dfrac{\sin x}{\cos x} = -\dfrac{(\cos x)'}{\cos x}$. Sur $\left]-\dfrac{\pi}{2}\,;\dfrac{\pi}{2}\right[$, où $\cos x > 0$, une primitive de $\tan$ est $-\ln(\cos x)$.

---

## 8. Logarithmes de base a

**Définition.** Soit $a$ un réel strictement positif et différent de $1$. Le **logarithme de base $a$** est la fonction définie sur $]0\,;+\infty[$ par :
$$
\log_a x = \frac{\ln x}{\ln a}
$$

- Pour $a = e$, on retrouve $\ln$. Pour $a = 10$, c'est le **logarithme décimal**, noté $\log$, utilisé en physique et en chimie (pH, décibels).
- $\log_a 1 = 0$, $\log_a a = 1$ et $\log_a(a^n) = n$ pour tout entier relatif $n$.
- $\log_a$ a les mêmes propriétés algébriques que $\ln$ : $\log_a(xy) = \log_a x + \log_a y$, etc.

**Variations.** $(\log_a x)' = \dfrac{1}{x\ln a}$, du signe de $\ln a$. La fonction est strictement **croissante si $a > 1$** et strictement **décroissante si $0 < a < 1$**.

Attention aux inéquations : si $0 < a < 1$, l'inégalité change de sens quand on enlève $\log_a$.

**Changement de base.** Pour $a$ et $b$ strictement positifs et différents de $1$ : $\log_a x = \dfrac{\log_b x}{\log_b a}$.

> **Exemple 1.** $\log_2 8 = \log_2(2^3) = 3$ et $\log_{\frac{1}{2}} 8 = \dfrac{\ln 8}{-\ln 2} = -3$.
>
> **Exemple 2 (nombre de chiffres).** Un entier naturel non nul $N$ a $n$ chiffres si $10^{n-1} \leq N < 10^n$, c'est-à-dire si $n - 1 \leq \log N < n$. Pour $N = 2^{100}$ : $\log N = 100\log 2 \approx 30{,}1$, donc $2^{100}$ a $31$ chiffres.

---

## À retenir

- $\ln$ est définie sur $]0\,;+\infty[$, avec $\ln 1 = 0$, $\ln e = 1$ et $(\ln x)' = \dfrac{1}{x}$.
- $\ln(ab) = \ln a + \ln b$, $\ln\dfrac{a}{b} = \ln a - \ln b$, $\ln(a^n) = n\ln a$.
- $\ln$ est strictement croissante : $\ln a < \ln b \iff a < b$. Signe : négatif sur $]0\,;1[$, positif sur $]1\,;+\infty[$.
- Limites : $+\infty$ en $+\infty$, $-\infty$ en $0^+$. Croissances comparées : $\dfrac{\ln x}{x} \to 0$ en $+\infty$, $x\ln x \to 0$ en $0^+$.
- Équation ou inéquation : **domaine d'abord**, puis regroupement, puis on vérifie les solutions.
- $(\ln u)' = \dfrac{u'}{u}$, et une primitive de $\dfrac{u'}{u}$ est $\ln|u|$.
- $\log_a x = \dfrac{\ln x}{\ln a}$ : croissante si $a > 1$, décroissante si $0 < a < 1$.

---

## Exercices d'application

**Exercice 1.** Résoudre dans $\mathbb{R}$ ou dans $\mathbb{R}^2$ :
1. $\log_2 x + \log_4 x = 3$ ;
2. $\begin{cases} x + y = 5 \\ \ln x + \ln y = \ln 6 \end{cases}$

**Indices.**

- 1) Écris les deux logarithmes avec $\ln$, et remarque que $\ln 4 = 2\ln 2$.
- 2) Transforme la deuxième équation en une égalité sur le produit $xy$. Deux nombres dont on connaît la somme et le produit sont les solutions d'une équation du second degré.

**Exercice 2.** Soit $f$ définie sur $[0\,;+\infty[$ par $f(x) = x^2\ln x$ si $x > 0$, et $f(0) = 0$.
1. Montrer que $f$ est continue en $0$.
2. Montrer que $f$ est dérivable en $0$ et interpréter graphiquement.
3. Étudier les variations de $f$ et préciser son minimum.

**Indices.**

- 1) et 2) Utilise la limite de croissance comparée $\displaystyle \lim_{x \to 0^+} x\ln x = 0$, après avoir bien découpé les expressions.
- 3) Mets $x$ en facteur dans $f'(x)$, puis résous $2\ln x + 1 > 0$.

**Exercice 3.** Soit $f(x) = \ln\left(\dfrac{x + 1}{x - 1}\right)$ sur $I = \,]1\,;+\infty[$.
1. Calculer les limites de $f$ aux bornes de $I$.
2. Étudier les variations de $f$ et montrer que $f$ réalise une bijection de $I$ sur un intervalle $J$ à préciser.
3. Résoudre $f(x) = \ln 3$, puis calculer $\left(f^{-1}\right)'(\ln 3)$.

**Indices.**

- 1) Cherche d'abord la limite du quotient, puis compose avec $\ln$. 2) Pour dériver plus vite, écris $f(x) = \ln(x + 1) - \ln(x - 1)$.
- 3) Utilise $\left(f^{-1}\right)'(y_0) = \dfrac{1}{f'(x_0)}$ avec $y_0 = f(x_0)$.

**Exercice 4.**
1. Montrer que pour tout $x \geq 0$, $x - \dfrac{x^2}{2} \leq \ln(1 + x) \leq x$.
2. Pour $n \geq 1$, on pose $P_n = \left(1 + \dfrac{1}{n^2}\right)\left(1 + \dfrac{2}{n^2}\right)\dots\left(1 + \dfrac{n}{n^2}\right)$. On rappelle que $\displaystyle \sum_{k=1}^{n} k = \frac{n(n + 1)}{2}$ et $\displaystyle \sum_{k=1}^{n} k^2 = \frac{n(n + 1)(2n + 1)}{6}$. Déterminer la limite de $\ln P_n$, puis celle de $P_n$.

**Indices.**

- 1) Étudie les deux fonctions « différence » sur $[0\,;+\infty[$ : leur dérivée a un signe évident.
- 2) $\ln P_n$ est une somme de termes $\ln\left(1 + \dfrac{k}{n^2}\right)$ : applique la question 1 à chaque terme, additionne, puis utilise le théorème des gendarmes.

**Exercice 5.** Soit $f$ une fonction dérivable sur $]0\,;+\infty[$ telle que $f(xy) = f(x) + f(y)$ pour tous réels $x > 0$ et $y > 0$.
1. Calculer $f(1)$.
2. On pose $k = f'(1)$. Montrer que $f'(y) = \dfrac{k}{y}$ pour tout $y > 0$.
3. En déduire $f$.

**Indices.**

- 1) Remplace $x$ et $y$ par $1$. 2) Fixe $y$ et dérive les deux membres par rapport à $x$.
- 2) Dans l'égalité obtenue, prends $x = 1$. 3) Cherche la primitive de $\dfrac{k}{y}$ qui a la bonne valeur en $1$.

### Corrigés

**Exercice 1.**
1. Domaine : $x > 0$. $\dfrac{\ln x}{\ln 2} + \dfrac{\ln x}{2\ln 2} = 3$ donne $\dfrac{3\ln x}{2\ln 2} = 3$, donc $\ln x = 2\ln 2 = \ln 4$ et $x = 4$. $S = \{4\}$.
2. Domaine : $x > 0$ et $y > 0$. Le système équivaut à $x + y = 5$ et $xy = 6$ : $x$ et $y$ sont les solutions de $t^2 - 5t + 6 = 0$, soit $2$ et $3$. $S = \{(2\,;3)\,;(3\,;2)\}$.

**Exercice 2.**
1. $f(x) = x \times (x\ln x)$, qui tend vers $0 \times 0 = 0 = f(0)$ : $f$ est continue en $0$.
2. $\dfrac{f(x) - f(0)}{x} = x\ln x$, qui tend vers $0$ : $f$ est dérivable en $0$ (à droite) et $f'(0) = 0$. La courbe a une demi-tangente horizontale à l'origine.
3. Pour $x > 0$, $f'(x) = 2x\ln x + x = x(2\ln x + 1)$, du signe de $2\ln x + 1$, positif si $\ln x > -\dfrac{1}{2}$, soit $x > e^{-1/2} = \dfrac{1}{\sqrt{e}}$. $f$ est décroissante sur $\left[0\,;\dfrac{1}{\sqrt{e}}\right]$ puis croissante. Son minimum est $f\left(\dfrac{1}{\sqrt{e}}\right) = \dfrac{1}{e} \times \left(-\dfrac{1}{2}\right) = -\dfrac{1}{2e}$.

**Exercice 3.**
1. En $1^+$, le numérateur tend vers $2$ et le dénominateur vers $0^+$ : le quotient tend vers $+\infty$, et $f(x) \to +\infty$. En $+\infty$, le quotient tend vers $1$, donc $f(x) \to \ln 1 = 0$.
2. $f'(x) = \dfrac{1}{x + 1} - \dfrac{1}{x - 1} = \dfrac{-2}{x^2 - 1} < 0$ : $f$ est continue et strictement décroissante. C'est une bijection de $I$ sur $J = \,]0\,;+\infty[$.
3. $\dfrac{x + 1}{x - 1} = 3$ donne $x + 1 = 3x - 3$, donc $x = 2$. $f'(2) = -\dfrac{2}{3}$, donc $\left(f^{-1}\right)'(\ln 3) = -\dfrac{3}{2}$.

**Exercice 4.**
1. Soit $g(x) = x - \ln(1 + x)$ : $g'(x) = 1 - \dfrac{1}{1 + x} = \dfrac{x}{1 + x} \geq 0$ et $g(0) = 0$, donc $g(x) \geq 0$. Soit $h(x) = \ln(1 + x) - x + \dfrac{x^2}{2}$ : $h'(x) = \dfrac{1}{1 + x} - 1 + x = \dfrac{x^2}{1 + x} \geq 0$ et $h(0) = 0$, donc $h(x) \geq 0$.
2. $\ln P_n = \displaystyle \sum_{k=1}^{n} \ln\left(1 + \frac{k}{n^2}\right)$. D'après la question 1 :
$$
\frac{n(n + 1)}{2n^2} - \frac{n(n + 1)(2n + 1)}{12n^4} \leq \ln P_n \leq \frac{n(n + 1)}{2n^2}
$$
Le terme de droite tend vers $\dfrac{1}{2}$. À gauche, le deuxième terme tend vers $0$. D'après le théorème des gendarmes, $\ln P_n \to \dfrac{1}{2}$, donc $P_n \to e^{1/2} = \sqrt{e}$.

**Exercice 5.**
1. $f(1) = f(1) + f(1)$, donc $f(1) = 0$.
2. On fixe $y$ et on dérive par rapport à $x$ : $y\,f'(xy) = f'(x)$. Avec $x = 1$ : $y\,f'(y) = f'(1) = k$, donc $f'(y) = \dfrac{k}{y}$.
3. $f$ est une primitive de $\dfrac{k}{y}$ sur $]0\,;+\infty[$ : $f(y) = k\ln y + c$. Comme $f(1) = 0$, $c = 0$. Donc $f = k\ln$. Réciproquement, ces fonctions conviennent.
