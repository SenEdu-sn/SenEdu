---
titre: Équations différentielles
slug: ts1-maths-equations-differentielles-cours
genre: fiche_cours
acces: gratuit
statut: publiee
mode: generee_ia_relue
niveau: terminale
serie: s1
matiere: maths
chapitre: equations-differentielles
duree_minutes: 50
validateur: Omar Nguer
valide_le: 2026-12-26
sources: Programme officiel de mathématiques, Terminales S1 et S3 (2006), publié par l'Office du Bac
---

# Équations différentielles

Une équation différentielle relie une fonction inconnue à ses dérivées. C'est l'outil de base de la physique : décharge d'un condensateur, amortissement, oscillations d'un ressort ou d'un circuit électrique. En S1, on résout les équations **linéaires à coefficients constants** du premier et du second ordre, sans second membre, puis avec un second membre, en particulier de la forme $A\cos\alpha t + B\sin\alpha t$.

**À la fin du chapitre, tu dois savoir :**

- résoudre $y' = ay$ et $y' = ay + b$ ;
- résoudre $ay'' + by' + cy = 0$ grâce à l'équation caractéristique ;
- trouver une solution particulière quand le second membre est un polynôme, une exponentielle ou $A\cos\alpha t + B\sin\alpha t$ ;
- trouver la solution qui vérifie des conditions initiales ;
- interpréter un résultat en physique (régime permanent, résonance).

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

## 7. Second membre de la forme A cos αt + B sin αt

C'est le cas d'un système soumis à une excitation périodique. On cherche une solution particulière **de la même forme**, avec la même pulsation :
$$
y_p(t) = \lambda\cos\alpha t + \mu\sin\alpha t
$$
On dérive, on remplace dans l'équation, puis on identifie les coefficients de $\cos\alpha t$ et de $\sin\alpha t$ : on obtient un système de deux équations d'inconnues $\lambda$ et $\mu$.

**Exception : la résonance.** Pour l'équation $y'' + \alpha^2 y = A\cos\alpha t + B\sin\alpha t$, l'excitation a la même pulsation que les oscillations propres. La forme précédente ne marche pas. On cherche alors $y_p(t) = t\,(\lambda\cos\alpha t + \mu\sin\alpha t)$ : l'amplitude augmente sans limite.

> **Exemple.** Résolvons $(E)$ : $y' + y = 2\cos t$. On cherche $y_p = \lambda\cos t + \mu\sin t$.
> - $y_p' + y_p = (\mu + \lambda)\cos t + (\mu - \lambda)\sin t$.
> - Par identification : $\lambda + \mu = 2$ et $\mu - \lambda = 0$, donc $\lambda = \mu = 1$ et $y_p = \cos t + \sin t$.
> - Les solutions de $(E)$ sont $y = C\,e^{-t} + \cos t + \sin t$.
>
> Quand $t \to +\infty$, $C\,e^{-t} \to 0$ : quelle que soit la condition initiale, la solution finit par suivre $\cos t + \sin t$. C'est le **régime permanent** ; $C\,e^{-t}$ est le **régime transitoire**.

---

## À retenir

- $y' = ay$ : $y = C\,e^{ax}$. $y' = ay + b$ : $y = C\,e^{ax} - \dfrac{b}{a}$.
- $ay'' + by' + cy = 0$ : équation caractéristique $ar^2 + br + c = 0$, puis trois cas selon le signe de $\Delta$.
- $y'' + \omega^2 y = 0$ : $y = C_1\cos(\omega x) + C_2\sin(\omega x)$.
- Avec second membre : solutions = solution particulière + solutions de l'équation homogène.
- Les conditions initiales se placent **en dernier**, sur la solution complète.
- Second membre $A\cos\alpha t + B\sin\alpha t$ : on cherche $y_p = \lambda\cos\alpha t + \mu\sin\alpha t$.
- Résonance ($y'' + \alpha^2y$ excité à la pulsation $\alpha$) : on multiplie cette forme par $t$.

---

## Exercices d'application

**Exercice 1.** Soit $(E)$ : $y' + 2y = \cos t$.
1. Déterminer une solution particulière de la forme $\lambda\cos t + \mu\sin t$.
2. Résoudre $(E)$, puis trouver la solution qui s'annule en $0$.

**Indices.**

- 1) Remplace dans l'équation, puis identifie les coefficients de $\cos t$ et de $\sin t$ avec $1$ et $0$.
- 2) Ajoute les solutions de $y' + 2y = 0$. La condition $y(0) = 0$ s'applique à la solution complète.

**Exercice 2.** Résoudre $y'' + 4y = 3\cos t$, puis trouver la solution telle que $y(0) = 0$ et $y'(0) = 0$.

**Indices.**

- La pulsation de l'excitation est $1$, celle des oscillations propres est $2$ : il n'y a pas de résonance. Cherche $y_p = \lambda\cos t + \mu\sin t$.
- Les solutions de $y'' + 4y = 0$ s'écrivent avec $\cos 2t$ et $\sin 2t$. Traduis ensuite les deux conditions.

**Exercice 3.** *Oscillateur amorti entretenu.* Soit $(E)$ : $y'' + 2y' + 5y = 10\cos t$.

1. Résoudre l'équation homogène associée.
2. Déterminer une solution particulière de la forme $\lambda\cos t + \mu\sin t$.
3. Donner toutes les solutions de $(E)$. Que devient $y(t)$ quand $t$ est grand ?

**Indices.**

- 1) L'équation caractéristique est $r^2 + 2r + 5 = 0$ : son discriminant est négatif. 2) Calcule $y_p'' + 2y_p' + 5y_p$ et regroupe les termes en $\cos t$ et en $\sin t$.
- 3) Regarde le facteur exponentiel de la solution homogène : quelle est sa limite en $+\infty$ ?

**Exercice 4.** *Résonance.* Soit $(E)$ : $y'' + y = 2\cos t$.

1. Vérifier que $g(t) = t\sin t$ est une solution de $(E)$.
2. Résoudre $(E)$, puis trouver la solution $f$ telle que $f(0) = 0$ et $f'(0) = 0$.
3. Calculer $f\left(\dfrac{\pi}{2} + 2k\pi\right)$ pour $k$ entier naturel. La fonction $f$ est-elle bornée ?

**Indices.**

- 1) Dérive deux fois le produit $t \times \sin t$. 2) Les solutions de $y'' + y = 0$ sont $C_1\cos t + C_2\sin t$.
- 3) Que vaut $\sin\left(\dfrac{\pi}{2} + 2k\pi\right)$ ? Fais tendre $k$ vers $+\infty$.

**Exercice 5.** *Évolution d'une population.* Une population $y(t)$, exprimée en milliers, vérifie $y' = y(1 - y)$ et $y(0) = \dfrac{1}{4}$. On admet que $y(t) > 0$ pour tout $t \geq 0$.

1. On pose $z = \dfrac{1}{y}$. Montrer que $z' = -z + 1$.
2. Résoudre cette équation et en déduire $y(t)$.
3. Déterminer la limite de $y(t)$ en $+\infty$.

**Indices.**

- 1) Dérive $\dfrac{1}{y}$, puis remplace $y'$ par $y(1 - y)$ et simplifie.
- 2) C'est une équation de la forme $z' = az + b$. Commence par calculer $z(0)$, puis reviens à $y = \dfrac{1}{z}$.

### Corrigés

**Exercice 1.**
1. $y_p' + 2y_p = (\mu + 2\lambda)\cos t + (2\mu - \lambda)\sin t$. On veut $2\lambda + \mu = 1$ et $2\mu - \lambda = 0$, donc $\lambda = 2\mu$, $5\mu = 1$ : $\mu = \dfrac{1}{5}$ et $\lambda = \dfrac{2}{5}$. $y_p = \dfrac{2\cos t + \sin t}{5}$.
2. $y = C\,e^{-2t} + \dfrac{2\cos t + \sin t}{5}$. $y(0) = C + \dfrac{2}{5} = 0$ donne $C = -\dfrac{2}{5}$ : $y(t) = \dfrac{2\cos t + \sin t - 2e^{-2t}}{5}$.

**Exercice 2.** $y_p'' + 4y_p = 3\lambda\cos t + 3\mu\sin t$, donc $\lambda = 1$ et $\mu = 0$ : $y_p = \cos t$. Les solutions sont $y = C_1\cos 2t + C_2\sin 2t + \cos t$. $y(0) = C_1 + 1 = 0$ donne $C_1 = -1$. $y'(0) = 2C_2 = 0$ donne $C_2 = 0$. La solution est $y(t) = \cos t - \cos 2t$.

**Exercice 3.**
1. $\Delta = 4 - 20 = -16$ : les racines sont $-1 \pm 2i$. Les solutions sont $e^{-t}(C_1\cos 2t + C_2\sin 2t)$.
2. $y_p'' + 2y_p' + 5y_p = (4\lambda + 2\mu)\cos t + (4\mu - 2\lambda)\sin t$. On veut $4\lambda + 2\mu = 10$ et $4\mu - 2\lambda = 0$, donc $\lambda = 2\mu$ et $10\mu = 10$ : $\mu = 1$, $\lambda = 2$. $y_p = 2\cos t + \sin t$.
3. $y = e^{-t}(C_1\cos 2t + C_2\sin 2t) + 2\cos t + \sin t$. Quand $t \to +\infty$, le premier terme tend vers $0$ : la solution se rapproche du régime permanent $2\cos t + \sin t$, quelles que soient les conditions initiales.

**Exercice 4.**
1. $g'(t) = \sin t + t\cos t$ et $g''(t) = 2\cos t - t\sin t$, donc $g''(t) + g(t) = 2\cos t$.
2. $y = C_1\cos t + C_2\sin t + t\sin t$. $f(0) = C_1 = 0$. $f'(t) = -C_1\sin t + C_2\cos t + \sin t + t\cos t$, donc $f'(0) = C_2 = 0$. $f(t) = t\sin t$.
3. $f\left(\dfrac{\pi}{2} + 2k\pi\right) = \dfrac{\pi}{2} + 2k\pi$, qui tend vers $+\infty$. $f$ n'est pas bornée : c'est la résonance.

**Exercice 5.**
1. $z' = -\dfrac{y'}{y^2} = -\dfrac{y(1 - y)}{y^2} = -\dfrac{1}{y} + 1 = -z + 1$.
2. $z = C\,e^{-t} + 1$. $z(0) = \dfrac{1}{y(0)} = 4$, donc $C = 3$ et $z = 1 + 3e^{-t}$. $y(t) = \dfrac{1}{1 + 3e^{-t}}$.
3. $e^{-t} \to 0$, donc $y(t) \to 1$ : la population se stabilise à mille individus.
