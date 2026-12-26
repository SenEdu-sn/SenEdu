---
titre: Étude des fonctions usuelles
slug: ts2-maths-etude-fonctions-usuelles-cours
genre: fiche_cours
acces: gratuit
statut: publiee
mode: generee_ia_relue
niveau: terminale
serie: s2
matiere: maths
chapitre: etude-fonctions-usuelles
duree_minutes: 30
validateur: Omar Nguer
valide_le: 2026-12-25
sources: Programme officiel de mathématiques, Terminales S2 et S4 (2006)
---

# Étude des fonctions usuelles

Ce chapitre rassemble tout ce qu'on a vu sur les limites, la continuité et la dérivation pour mener une **étude complète de fonction**. C'est la colonne vertébrale du problème du bac : on y retrouve toujours le domaine de définition, les limites, la dérivée, le tableau de variations, les asymptotes et le tracé de la courbe.

**À la fin du chapitre, tu dois savoir :**

- suivre le plan d'étude d'une fonction, du domaine de définition au tracé ;
- utiliser la parité, la périodicité et les éléments de symétrie pour réduire l'étude ;
- étudier une fonction polynôme, rationnelle, avec racine carrée ou trigonométrique ;
- manipuler les puissances à exposant rationnel et les dériver.

---

## 1. Le plan d'étude d'une fonction

1. **Ensemble de définition** $D_f$ : on exclut les valeurs qui annulent un dénominateur, qui rendent négatif ce qui est sous une racine carrée, etc.
2. **Réduction du domaine d'étude** : si $f$ est paire, impaire ou périodique, on peut l'étudier sur un intervalle plus petit (partie 2).
3. **Limites aux bornes** de $D_f$, et **asymptotes** ou branches infinies.
4. **Dérivée** : ensemble de dérivabilité, calcul de $f'(x)$, étude de son signe.
5. **Tableau de variations**, complété par les limites et les valeurs des extremums.
6. **Points particuliers** : intersections avec les axes, tangentes demandées, points d'inflexion.
7. **Tracé** : asymptotes d'abord, puis les points et tangentes remarquables, puis la courbe.

---

## 2. Parité, périodicité et éléments de symétrie

Pour toutes ces propriétés, on vérifie d'abord que l'ensemble de définition est « compatible » (par exemple, symétrique par rapport à $0$ pour la parité).

**Parité.** Si pour tout $x$ de $D_f$, $-x \in D_f$ :
- $f$ est **paire** si $f(-x) = f(x)$ : la courbe est symétrique par rapport à l'axe des ordonnées ;
- $f$ est **impaire** si $f(-x) = -f(x)$ : la courbe est symétrique par rapport à l'origine.

On étudie alors $f$ sur $D_f \cap [0\,;+\infty[$, et on complète par symétrie.

**Périodicité.** $f$ est **périodique de période $T$** ($T > 0$) si pour tout $x$ de $D_f$, $x + T \in D_f$ et $f(x + T) = f(x)$. On l'étudie sur un intervalle de longueur $T$, puis on reproduit la courbe par translation.

**Axe de symétrie.** La droite d'équation $x = a$ est un axe de symétrie de $\mathcal{C}_f$ si, pour tout $x$ de $D_f$, $2a - x \in D_f$ et :
$$
f(2a - x) = f(x)
$$

**Centre de symétrie.** Le point $\Omega(a\,;b)$ est un centre de symétrie de $\mathcal{C}_f$ si, pour tout $x$ de $D_f$, $2a - x \in D_f$ et :
$$
f(2a - x) + f(x) = 2b
$$

> **Exemple 1.** $f(x) = x^2 - 4x + 1$. On a $f(4 - x) = (4 - x)^2 - 4(4 - x) + 1 = x^2 - 4x + 1 = f(x)$ : la droite $x = 2$ est axe de symétrie de la parabole.
>
> **Exemple 2.** $f(x) = x + \dfrac{1}{x - 1}$ sur $\mathbb{R} \setminus \{1\}$. Pour $x \neq 1$, on a aussi $2 - x \neq 1$, et :
> $$
> f(2 - x) + f(x) = (2 - x) + \frac{1}{1 - x} + x + \frac{1}{x - 1} = 2
> $$
> Le point $\Omega(1\,;1)$ est centre de symétrie de la courbe.

---

## 3. Fonctions polynômes

Une fonction polynôme est définie, continue et dérivable sur $\mathbb{R}$. En $\pm\infty$, elle a la même limite que son terme de plus haut degré. Sa courbe n'a pas d'asymptote, sauf pour les polynômes de degré $0$ ou $1$, qui sont des droites.

> **Exemple.** Étudions $f(x) = x^3 - 3x + 1$.
> - **Limites :** $\displaystyle \lim_{x \to -\infty} f(x) = -\infty$ et $\displaystyle \lim_{x \to +\infty} f(x) = +\infty$ (terme $x^3$).
> - **Dérivée :** $f'(x) = 3x^2 - 3 = 3(x - 1)(x + 1)$. Elle est positive sur $]-\infty\,;-1]$ et sur $[1\,;+\infty[$, négative sur $[-1\,;1]$.
> - **Extremums :** $f(-1) = 3$ (maximum local) et $f(1) = -1$ (minimum local).
> - **Symétrie :** $f(-x) + f(x) = 2$, donc le point $I(0\,;1)$ est centre de symétrie. C'est aussi le point d'inflexion, car $f''(x) = 6x$ s'annule en $0$ en changeant de signe.
>
> | $x$ | $-\infty$ | | $-1$ | | $1$ | | $+\infty$ |
> |---|---|---|---|---|---|---|---|
> | $f'(x)$ | | $+$ | $0$ | $-$ | $0$ | $+$ | |
> | $f(x)$ | $-\infty$ | $\nearrow$ | $3$ | $\searrow$ | $-1$ | $\nearrow$ | $+\infty$ |

---

## 4. Fonctions rationnelles

Une fonction rationnelle $f = \dfrac{P}{Q}$ (avec $P$ et $Q$ des polynômes) est définie, continue et dérivable là où $Q(x) \neq 0$.

**Méthode.** Quand le degré de $P$ est supérieur ou égal à celui de $Q$, on effectue la **division euclidienne** de $P$ par $Q$ pour écrire $f(x) = ax + b + \dfrac{R(x)}{Q(x)}$. On lit alors directement l'asymptote oblique (ou horizontale), et la dérivée est plus simple à calculer.

**Cas des fonctions homographiques** $f(x) = \dfrac{ax + b}{cx + d}$, avec $c \neq 0$ et $ad - bc \neq 0$ :
- $f'(x) = \dfrac{ad - bc}{(cx + d)^2}$, qui garde un signe constant ;
- asymptote verticale $x = -\dfrac{d}{c}$ et asymptote horizontale $y = \dfrac{a}{c}$ ;
- le point d'intersection des deux asymptotes est centre de symétrie de la courbe (une hyperbole).

> **Exemple.** Étudions $f(x) = \dfrac{x^2 + x + 1}{x + 1}$ sur $D_f = \mathbb{R} \setminus \{-1\}$.
> - **Division :** $x^2 + x + 1 = x(x + 1) + 1$, donc $f(x) = x + \dfrac{1}{x + 1}$.
> - **Asymptotes :** $f(x) - x = \dfrac{1}{x + 1}$ tend vers $0$ en $\pm\infty$, donc $y = x$ est asymptote oblique. Comme $\displaystyle \lim_{x \to -1^-} f(x) = -\infty$ et $\displaystyle \lim_{x \to -1^+} f(x) = +\infty$, la droite $x = -1$ est asymptote verticale.
> - **Dérivée :**
> $$
> f'(x) = 1 - \frac{1}{(x + 1)^2} = \frac{(x + 1)^2 - 1}{(x + 1)^2} = \frac{x(x + 2)}{(x + 1)^2}
> $$
> - **Variations :** $f$ est croissante sur $]-\infty\,;-2]$, décroissante sur $[-2\,;-1[$ et sur $]-1\,;0]$, croissante sur $[0\,;+\infty[$, avec $f(-2) = -3$ (maximum local) et $f(0) = 1$ (minimum local).
> - **Symétrie :** $f(-2 - x) + f(x) = -2$, donc $\Omega(-1\,;-1)$, le point d'intersection des asymptotes, est centre de symétrie.

---

## 5. Fonctions avec une racine carrée

Si $u$ est une fonction polynôme ou rationnelle, $f = \sqrt{u}$ est **définie** là où $u(x) \geq 0$, mais elle n'est **dérivable** que là où $u(x) > 0$, avec $f' = \dfrac{u'}{2\sqrt{u}}$.

Aux points où $u$ s'annule, il faut étudier la dérivabilité à la main, avec le taux d'accroissement. On trouve souvent une **demi-tangente verticale**.

**Pour les asymptotes obliques**, on utilise souvent la quantité conjuguée (chapitre « Limites et continuité »).

> **Exemple.** Soit $f(x) = \sqrt{x^2 - 4}$, définie sur $]-\infty\,;-2] \cup [2\,;+\infty[$.
> - **Parité :** $f(-x) = f(x)$, donc $f$ est paire. On l'étudie sur $[2\,;+\infty[$.
> - **Dérivée :** pour $x > 2$, $f'(x) = \dfrac{2x}{2\sqrt{x^2 - 4}} = \dfrac{x}{\sqrt{x^2 - 4}} > 0$ : $f$ est strictement croissante.
> - **En $2$ :** pour $x > 2$,
> $$
> \frac{f(x) - f(2)}{x - 2} = \frac{\sqrt{(x - 2)(x + 2)}}{x - 2} = \sqrt{\frac{x + 2}{x - 2}}
> $$
> qui tend vers $+\infty$ quand $x \to 2^+$ : $f$ n'est pas dérivable en $2$ et la courbe a une demi-tangente verticale au point $(2\,;0)$.
> - **En $+\infty$ :** avec la quantité conjuguée, $f(x) - x = \dfrac{-4}{\sqrt{x^2 - 4} + x}$, qui tend vers $0$. La droite $y = x$ est asymptote oblique en $+\infty$, et par parité, $y = -x$ l'est en $-\infty$.

---

## 6. Fonctions puissances à exposant rationnel

**Racine $n$-ième.** Soit $n$ un entier, $n \geq 2$. Pour tout réel $x \geq 0$, il existe un unique réel $y \geq 0$ tel que $y^n = x$ : c'est la **racine $n$-ième** de $x$, notée $\sqrt[n]{x}$ ou $x^{\frac{1}{n}}$. Par exemple, $\sqrt[3]{8} = 2$ car $2^3 = 8$.

**Puissance rationnelle.** Pour $x > 0$ et $r = \dfrac{p}{q}$ (avec $p$ entier relatif et $q$ entier, $q \geq 1$), on pose :
$$
x^r = x^{\frac{p}{q}} = \left(\sqrt[q]{x}\right)^p
$$

Les règles de calcul sont les mêmes qu'avec les exposants entiers. Pour $x > 0$, $y > 0$ et $r$, $s$ rationnels :
$$
x^r \times x^s = x^{r + s} \qquad \frac{x^r}{x^s} = x^{r - s} \qquad \left(x^r\right)^s = x^{rs} \qquad (xy)^r = x^r y^r
$$

**Dérivée et limites.** La fonction $x \mapsto x^r$ est dérivable sur $]0\,;+\infty[$ et :
$$
\left(x^r\right)' = r\,x^{r - 1}
$$
- si $r > 0$, elle est croissante, tend vers $0$ en $0^+$ et vers $+\infty$ en $+\infty$ ;
- si $r < 0$, elle est décroissante, tend vers $+\infty$ en $0^+$ et vers $0$ en $+\infty$.

Plus généralement, $(u^r)' = r\,u'\,u^{r - 1}$ là où $u > 0$.

> **Exemple.** $f(x) = x^{\frac{3}{2}} = x\sqrt{x}$ sur $[0\,;+\infty[$. Pour $x > 0$, $f'(x) = \dfrac{3}{2}x^{\frac{1}{2}} = \dfrac{3}{2}\sqrt{x}$. En $0$, le taux d'accroissement $\dfrac{x\sqrt{x}}{x} = \sqrt{x}$ tend vers $0$ : $f$ est dérivable en $0$ avec $f'(0) = 0$, et la courbe a une tangente horizontale à l'origine.

---

## 7. Fonctions trigonométriques

| Fonction | Définie sur | Période | Parité | Dérivée |
|---|---|---|---|---|
| $\sin x$ | $\mathbb{R}$ | $2\pi$ | impaire | $\cos x$ |
| $\cos x$ | $\mathbb{R}$ | $2\pi$ | paire | $-\sin x$ |
| $\tan x = \dfrac{\sin x}{\cos x}$ | $x \neq \dfrac{\pi}{2} + k\pi$ | $\pi$ | impaire | $1 + \tan^2 x = \dfrac{1}{\cos^2 x}$ |

Plus généralement, $\sin(ax + b)$ et $\cos(ax + b)$ (avec $a \neq 0$) sont périodiques de période $\dfrac{2\pi}{|a|}$.

**Limite à connaître :** $\displaystyle \lim_{x \to 0} \frac{\sin x}{x} = 1$. C'est le nombre dérivé de $\sin$ en $0$ : $\cos 0 = 1$.

**Méthode.** On réduit l'intervalle d'étude grâce à la période, puis à la parité. Pour le signe de la dérivée, on transforme l'expression (formules de duplication $\cos 2x = 2\cos^2 x - 1$ et $\sin 2x = 2\sin x \cos x$) pour obtenir un produit de facteurs simples.

> **Exemple.** Soit $f(x) = 2\sin x + \sin 2x$.
> - $f$ est $2\pi$-périodique et impaire : on l'étudie sur $[0\,;\pi]$.
> - $f'(x) = 2\cos x + 2\cos 2x = 2(2\cos^2 x + \cos x - 1) = 2(2\cos x - 1)(\cos x + 1)$.
> - Sur $[0\,;\pi]$, $\cos x + 1 \geq 0$, et $2\cos x - 1 > 0$ si et seulement si $x < \dfrac{\pi}{3}$. Donc $f$ est croissante sur $\left[0\,;\dfrac{\pi}{3}\right]$ et décroissante sur $\left[\dfrac{\pi}{3}\,;\pi\right]$.
> - $f(0) = 0$, $f\left(\dfrac{\pi}{3}\right) = 2 \times \dfrac{\sqrt{3}}{2} + \dfrac{\sqrt{3}}{2} = \dfrac{3\sqrt{3}}{2}$ et $f(\pi) = 0$.

---

## À retenir

- Le plan d'étude : domaine, réduction, limites et asymptotes, dérivée, tableau, points particuliers, tracé.
- Axe $x = a$ : $f(2a - x) = f(x)$. Centre $\Omega(a\,;b)$ : $f(2a - x) + f(x) = 2b$.
- Fonction rationnelle : on commence par la **division euclidienne** pour lire l'asymptote.
- $\sqrt{u}$ n'est dérivable que là où $u > 0$. Là où $u$ s'annule, on étudie le taux d'accroissement : souvent une demi-tangente verticale.
- Pour $x > 0$ : $\left(x^r\right)' = r\,x^{r - 1}$, avec les mêmes règles de calcul que pour les puissances entières.
- Fonction trigonométrique : on réduit l'intervalle par la période et la parité, puis on factorise $f'$.

---

## Exercices d'application

**Exercice 1.** Soit $f(x) = \dfrac{x - 1}{x - 2}$. Montrer que le point $\Omega(2\,;1)$ est centre de symétrie de sa courbe.

**Indices.**

- $\Omega(a\,;b)$ est centre de symétrie si, pour tout $x$ du domaine, $2a - x$ est aussi dans le domaine et $f(2a - x) + f(x) = 2b$.
- Ici $2a - x = 4 - x$. Le calcul est plus simple si tu écris d'abord $f(x) = 1 + \dfrac{1}{x - 2}$.

**Exercice 2.** Soit $f(x) = \dfrac{2x^2 - 3x + 3}{x - 1}$.
1. Déterminer les réels $a$, $b$ et $c$ tels que $f(x) = ax + b + \dfrac{c}{x - 1}$, et en déduire les asymptotes de la courbe.
2. Calculer $f'(x)$ et dresser le tableau de variations de $f$.

**Indices.**

- 1) Divise $2x^2 - 3x + 3$ par $x - 1$, ou mets la forme proposée au même dénominateur et compare les coefficients. Pour les asymptotes, regarde les limites en $1$ et en $\pm\infty$.
- 2) Dérive la forme $ax + b + \dfrac{c}{x - 1}$, c'est plus rapide que le quotient. Mets ensuite au même dénominateur et factorise le numérateur avant d'étudier son signe.

**Exercice 3.** Soit $f(x) = x\sqrt{x + 3}$, définie sur $[-3\,;+\infty[$.
1. Calculer $f'(x)$ pour $x > -3$ et étudier les variations de $f$.
2. Étudier la dérivabilité de $f$ en $-3$ et interpréter graphiquement.

**Indices.**

- 1) C'est un produit $u \times v$ avec $u = x$ et $v = \sqrt{x + 3}$. Mets $f'(x)$ sur le dénominateur $2\sqrt{x + 3}$ : seul le numérateur décide du signe.
- 2) Reviens à la définition : cherche la limite de $\dfrac{f(x) - f(-3)}{x + 3}$ quand $x \to -3^+$, en écrivant $x + 3 = \left(\sqrt{x + 3}\right)^2$.

**Exercice 4.** Calculer sans calculatrice $8^{\frac{2}{3}}$, $16^{\frac{3}{4}}$ et $27^{-\frac{1}{3}}$.

**Indices.**

- $a^{\frac{p}{q}}$ se lit : la racine $q$-ième de $a$, élevée à la puissance $p$. Un exposant négatif donne un inverse.
- Commence par la racine, les nombres restent petits : quel nombre au cube donne $8$ ? À la puissance $4$ donne $16$ ? Au cube donne $27$ ?

### Corrigés

**Exercice 1.** $f$ est définie sur $\mathbb{R} \setminus \{2\}$, et si $x \neq 2$, alors $4 - x \neq 2$. On écrit $f(x) = 1 + \dfrac{1}{x - 2}$. Alors $f(4 - x) = 1 + \dfrac{1}{2 - x} = 1 - \dfrac{1}{x - 2}$, donc $f(4 - x) + f(x) = 2 = 2 \times 1$. Le point $\Omega(2\,;1)$ est centre de symétrie.

**Exercice 2.**
1. $2x^2 - 3x + 3 = (x - 1)(2x - 1) + 2$, donc $f(x) = 2x - 1 + \dfrac{2}{x - 1}$ : $a = 2$, $b = -1$, $c = 2$. Comme $\dfrac{2}{x - 1}$ tend vers $0$ en $\pm\infty$, la droite $y = 2x - 1$ est asymptote oblique. La droite $x = 1$ est asymptote verticale ($f$ tend vers $-\infty$ à gauche de $1$ et vers $+\infty$ à droite).
2. $f'(x) = 2 - \dfrac{2}{(x - 1)^2} = \dfrac{2\left[(x - 1)^2 - 1\right]}{(x - 1)^2} = \dfrac{2x(x - 2)}{(x - 1)^2}$. $f$ est croissante sur $]-\infty\,;0]$, décroissante sur $[0\,;1[$ et sur $]1\,;2]$, croissante sur $[2\,;+\infty[$. Maximum local $f(0) = -3$, minimum local $f(2) = 5$.

**Exercice 3.**
1. $f'(x) = \sqrt{x + 3} + \dfrac{x}{2\sqrt{x + 3}} = \dfrac{2(x + 3) + x}{2\sqrt{x + 3}} = \dfrac{3(x + 2)}{2\sqrt{x + 3}}$. $f$ est décroissante sur $[-3\,;-2]$ et croissante sur $[-2\,;+\infty[$, avec un minimum $f(-2) = -2$.
2. Pour $x > -3$ : $\dfrac{f(x) - f(-3)}{x + 3} = \dfrac{x\sqrt{x + 3}}{x + 3} = \dfrac{x}{\sqrt{x + 3}}$, qui tend vers $-\infty$ quand $x \to -3^+$. $f$ n'est pas dérivable en $-3$ : la courbe a une demi-tangente verticale au point $(-3\,;0)$.

**Exercice 4.** $8^{\frac{2}{3}} = \left(\sqrt[3]{8}\right)^2 = 2^2 = 4$. $16^{\frac{3}{4}} = \left(\sqrt[4]{16}\right)^3 = 2^3 = 8$. $27^{-\frac{1}{3}} = \dfrac{1}{\sqrt[3]{27}} = \dfrac{1}{3}$.
