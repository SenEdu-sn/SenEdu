---
titre: Équations différentielles
slug: ts2-maths-equations-differentielles-cours
genre: fiche_cours
acces: gratuit
statut: publiee
mode: generee_ia_relue
niveau: terminale
serie: s2
matiere: maths
chapitre: equations-differentielles
duree_minutes: 25
validateur: Omar Nguer
valide_le: 2026-12-25
sources: Programme officiel de mathématiques, Terminales S2 et S4 (2006)
---

# Équations différentielles

Une équation différentielle relie une fonction inconnue à ses dérivées. C'est l'outil de base de la physique : décharge d'un condensateur, refroidissement d'un corps, oscillations d'un ressort ou d'un circuit électrique. Le programme se limite aux équations **linéaires à coefficients constants**, du premier et du second ordre, sans théorie générale.

**À la fin du chapitre, tu dois savoir :**

- résoudre $y' = ay$ et $y' = ay + b$ ;
- résoudre $ay'' + by' + cy = 0$ grâce à l'équation caractéristique ;
- résoudre $y'' + \omega^2 y = 0$ ;
- trouver la solution qui vérifie des conditions initiales ;
- résoudre une équation avec second membre, à l'aide de la solution particulière donnée par l'énoncé.

---

## 1. Vocabulaire

Une **équation différentielle** est une égalité entre une fonction inconnue $y$ de la variable $x$ et ses dérivées $y'$, $y''$. Une **solution** sur $\mathbb{R}$ est une fonction $f$, dérivable autant de fois que nécessaire, qui vérifie l'égalité pour tout réel $x$.

**Résoudre** l'équation, c'est trouver **toutes** ses solutions. En général, il y en a une infinité, qui dépendent d'une ou deux constantes. Des **conditions initiales** (la valeur de $y$, et éventuellement de $y'$, en un point) permettent de fixer ces constantes et de trouver une solution unique.

> **Exemple.** La fonction $f(x) = e^{2x}$ est solution de $y' = 2y$, car $f'(x) = 2e^{2x} = 2f(x)$.

---

## 2. Équations y' = ay

**Théorème.** Soit $a$ un réel. Les solutions sur $\mathbb{R}$ de l'équation $y' = ay$ sont les fonctions :
$$
f(x) = C\,e^{ax}, \qquad C \in \mathbb{R}
$$
Pour tous réels $x_0$ et $y_0$, il existe une **unique** solution telle que $f(x_0) = y_0$ : c'est $f(x) = y_0\,e^{a(x - x_0)}$.

*Pourquoi ?* Si $f$ est solution, posons $g(x) = f(x)\,e^{-ax}$. Alors $g'(x) = f'(x)e^{-ax} - a f(x)e^{-ax} = \big(f'(x) - af(x)\big)e^{-ax} = 0$, donc $g$ est constante : $f(x) e^{-ax} = C$.

Attention à la forme de l'équation : $y' + 2y = 0$ s'écrit $y' = -2y$, donc $a = -2$.

> **Exemple.** Résolvons $y' + 2y = 0$ avec $y(0) = 3$. L'équation s'écrit $y' = -2y$, donc $y = C\,e^{-2x}$. La condition $y(0) = 3$ donne $C = 3$ : $y(x) = 3e^{-2x}$.

---

## 3. Équations y' = ay + b

**Théorème.** Soient $a \neq 0$ et $b$ deux réels. Les solutions de $y' = ay + b$ sont les fonctions :
$$
f(x) = C\,e^{ax} - \frac{b}{a}, \qquad C \in \mathbb{R}
$$

*Pourquoi ?* La fonction constante $-\dfrac{b}{a}$ est une solution particulière (sa dérivée est nulle, et $a \times \left(-\dfrac{b}{a}\right) + b = 0$). Et $f$ est solution si et seulement si $f + \dfrac{b}{a}$ est solution de $y' = ay$.

> **Exemple (charge d'un condensateur).** Résolvons $y' = -2y + 4$ avec $y(0) = 0$. La solution constante est $-\dfrac{4}{-2} = 2$, donc $y = C\,e^{-2x} + 2$. La condition $y(0) = 0$ donne $C + 2 = 0$, soit $C = -2$ : $y(x) = 2 - 2e^{-2x}$. Quand $x \to +\infty$, $y(x)$ tend vers $2$.

---

## 4. Équations ay'' + by' + cy = 0

Soient $a$, $b$, $c$ trois réels avec $a \neq 0$. On cherche d'abord des solutions de la forme $e^{rx}$ : on a alors $(ar^2 + br + c)e^{rx} = 0$, ce qui donne l'**équation caractéristique** :
$$
ar^2 + br + c = 0, \qquad \Delta = b^2 - 4ac
$$

**Théorème (solutions selon le signe de $\Delta$).** $C_1$ et $C_2$ désignent des constantes réelles quelconques.

| Cas | Racines de l'équation caractéristique | Solutions de $ay'' + by' + cy = 0$ |
|---|---|---|
| $\Delta > 0$ | deux racines réelles $r_1$ et $r_2$ | $y = C_1\,e^{r_1 x} + C_2\,e^{r_2 x}$ |
| $\Delta = 0$ | une racine double $r_0 = -\dfrac{b}{2a}$ | $y = (C_1 x + C_2)\,e^{r_0 x}$ |
| $\Delta < 0$ | deux racines complexes $\alpha + i\beta$ et $\alpha - i\beta$ | $y = e^{\alpha x}\big(C_1\cos(\beta x) + C_2\sin(\beta x)\big)$ |

Dans le cas $\Delta < 0$ : $\alpha = -\dfrac{b}{2a}$ et $\beta = \dfrac{\sqrt{-\Delta}}{2a}$ (voir le chapitre « Nombres complexes »).

**Conditions initiales (admis).** Pour tous réels $x_0$, $y_0$ et $y_1$, il existe une unique solution telle que $y(x_0) = y_0$ et $y'(x_0) = y_1$.

> **Exemple 1 ($\Delta > 0$).** $y'' - 3y' + 2y = 0$ : l'équation $r^2 - 3r + 2 = 0$ a pour racines $1$ et $2$, donc $y = C_1 e^{x} + C_2 e^{2x}$.
>
> **Exemple 2 ($\Delta = 0$).** $y'' + 4y' + 4y = 0$ : l'équation $r^2 + 4r + 4 = 0$ a la racine double $-2$, donc $y = (C_1 x + C_2)e^{-2x}$.
>
> **Exemple 3 ($\Delta < 0$).** $y'' + 2y' + 5y = 0$ : $\Delta = 4 - 20 = -16$, les racines sont $-1 + 2i$ et $-1 - 2i$, donc $y = e^{-x}\big(C_1\cos 2x + C_2\sin 2x\big)$.

---

## 5. Équations y'' + ω²y = 0

C'est le cas particulier le plus fréquent, avec $\omega$ un réel non nul : l'équation caractéristique $r^2 + \omega^2 = 0$ a pour racines $\pm i\omega$. Les solutions sont :
$$
y = C_1\cos(\omega x) + C_2\sin(\omega x), \qquad C_1, C_2 \in \mathbb{R}
$$
Elles peuvent aussi s'écrire $y = A\cos(\omega x + \varphi)$. Ce sont des fonctions périodiques de période $\dfrac{2\pi}{\omega}$ (si $\omega > 0$) : c'est l'équation d'un **oscillateur** (ressort, pendule simple aux petites oscillations, circuit LC).

> **Exemple.** Résolvons $y'' + 9y = 0$ avec $y(0) = 1$ et $y'(0) = 3$. Les solutions sont $y = C_1\cos 3x + C_2\sin 3x$, et $y' = -3C_1\sin 3x + 3C_2\cos 3x$.
> - $y(0) = C_1 = 1$ ;
> - $y'(0) = 3C_2 = 3$, donc $C_2 = 1$.
>
> La solution est $y(x) = \cos 3x + \sin 3x$.

---

## 6. Équations avec second membre

On considère une équation $(E)$ : $ay'' + by' + cy = g(x)$ (ou $y' = ay + g(x)$), et l'**équation homogène associée** $(E_0)$, obtenue en remplaçant $g(x)$ par $0$.

**Théorème.** Si $y_p$ est une solution particulière de $(E)$, alors les solutions de $(E)$ sont les fonctions :
$$
y = y_p + y_0, \qquad \text{où } y_0 \text{ est une solution quelconque de } (E_0)
$$

*Pourquoi ?* Par linéarité, $y$ est solution de $(E)$ si et seulement si $y - y_p$ est solution de $(E_0)$.

L'énoncé **donne toujours une indication** pour trouver $y_p$ : vérifier qu'une fonction donnée est solution, ou chercher une solution d'une forme donnée (un polynôme, une combinaison de $\cos$ et $\sin$…).

**Méthode :**
1. vérifier ou déterminer la solution particulière $y_p$ (indication de l'énoncé) ;
2. résoudre l'équation homogène $(E_0)$ ;
3. écrire les solutions $y = y_p + y_0$ ;
4. **appliquer les conditions initiales à la solution complète** $y_p + y_0$, jamais à $y_0$ seule.

> **Exemple.** Soit $(E)$ : $y'' - 3y' + 2y = 2x - 3$. Cherchons une solution particulière de la forme $y_p = \alpha x + \beta$.
> - $y_p'' - 3y_p' + 2y_p = -3\alpha + 2\alpha x + 2\beta = 2\alpha x + (2\beta - 3\alpha)$.
> - Par identification avec $2x - 3$ : $2\alpha = 2$ et $2\beta - 3\alpha = -3$, donc $\alpha = 1$ et $\beta = 0$, soit $y_p = x$.
> - D'après l'exemple 1 de la partie 4, les solutions de $(E)$ sont $y = C_1 e^{x} + C_2 e^{2x} + x$.

---

## À retenir

- $y' = ay$ : $y = C\,e^{ax}$. $y' = ay + b$ : $y = C\,e^{ax} - \dfrac{b}{a}$.
- $ay'' + by' + cy = 0$ : équation caractéristique $ar^2 + br + c = 0$, puis trois cas selon le signe de $\Delta$.
- $y'' + \omega^2 y = 0$ : $y = C_1\cos(\omega x) + C_2\sin(\omega x)$.
- Avec second membre : solutions = solution particulière + solutions de l'équation homogène.
- Les conditions initiales se placent **en dernier**, sur la solution complète.

---

## Exercices d'application

**Exercice 1.** Résoudre $y' = 3y$, puis trouver la solution $f$ telle que $f(1) = 2$.

**Indices.**

- Les solutions de $y' = ay$ sont les fonctions $x \mapsto C\,e^{ax}$.
- Remplace $x$ par $1$ dans la solution générale, écris que le résultat vaut $2$ et isole $C$.

**Exercice 2.** Résoudre $y' + y = 2$, puis trouver la solution telle que $y(0) = 5$.

**Indices.**

- Écris l'équation sous la forme $y' = ay + b$, puis cherche d'abord la solution constante.
- Solution générale : $C\,e^{ax}$ plus la solution constante. La condition $y(0) = 5$ donne $C$.

**Exercice 3.** Trouver la solution de $y'' - y' - 6y = 0$ telle que $y(0) = 0$ et $y'(0) = 5$.

**Indices.**

- Écris l'équation caractéristique : remplace $y''$ par $r^2$, $y'$ par $r$ et $y$ par $1$.
- Avec deux racines réelles $r_1$ et $r_2$, $y = C_1e^{r_1x} + C_2e^{r_2x}$. Dérive $y$, puis utilise les deux conditions pour obtenir un système en $C_1$ et $C_2$.

**Exercice 4.** Soit $(E)$ : $y'' + 4y = 8x$.
1. Vérifier que $g(x) = 2x$ est une solution particulière de $(E)$.
2. Résoudre $(E)$.
3. Trouver la solution de $(E)$ telle que $y(0) = 1$ et $y'(0) = 0$.

**Indices.**

- 1) Calcule $g''(x)$ et remplace dans le membre de gauche. 2) Résous d'abord l'équation sans second membre $y'' + 4y = 0$ : ses solutions s'écrivent avec $\cos 2x$ et $\sin 2x$.
- 2) Solutions de $(E)$ = solutions de l'équation homogène + solution particulière. 3) Attention, applique les conditions à la solution complète, avec le terme $2x$.

**Exercice 5.** Résoudre $y'' - 4y' + 4y = 0$.

**Indices.**

- Écris l'équation caractéristique et calcule son discriminant.
- Quand la racine $r$ est double, les solutions ont la forme $(C_1x + C_2)\,e^{rx}$.

### Corrigés

**Exercice 1.** Les solutions sont $y = C\,e^{3x}$. La condition $f(1) = 2$ donne $C\,e^3 = 2$, donc $C = 2e^{-3}$ et $f(x) = 2e^{3(x - 1)}$.

**Exercice 2.** L'équation s'écrit $y' = -y + 2$. La solution constante est $2$, donc $y = C\,e^{-x} + 2$. La condition $y(0) = 5$ donne $C = 3$ : $y(x) = 3e^{-x} + 2$.

**Exercice 3.** L'équation caractéristique $r^2 - r - 6 = 0$ a pour racines $3$ et $-2$, donc $y = C_1 e^{3x} + C_2 e^{-2x}$ et $y' = 3C_1 e^{3x} - 2C_2 e^{-2x}$. Les conditions donnent $C_1 + C_2 = 0$ et $3C_1 - 2C_2 = 5$, d'où $C_1 = 1$ et $C_2 = -1$ : $y(x) = e^{3x} - e^{-2x}$.

**Exercice 4.**
1. $g''(x) = 0$, donc $g''(x) + 4g(x) = 8x$ : $g$ est bien solution.
2. L'équation homogène $y'' + 4y = 0$ a pour solutions $C_1\cos 2x + C_2\sin 2x$. Les solutions de $(E)$ sont donc $y = C_1\cos 2x + C_2\sin 2x + 2x$.
3. $y(0) = C_1 = 1$. Puis $y' = -2C_1\sin 2x + 2C_2\cos 2x + 2$, donc $y'(0) = 2C_2 + 2 = 0$ et $C_2 = -1$. La solution est $y(x) = \cos 2x - \sin 2x + 2x$.

**Exercice 5.** L'équation caractéristique $r^2 - 4r + 4 = 0$ a la racine double $2$, donc $y = (C_1 x + C_2)\,e^{2x}$.
