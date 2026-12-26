---
titre: Dérivation et primitives
slug: ts2-maths-derivation-primitives-cours
genre: fiche_cours
acces: gratuit
statut: publiee
mode: generee_ia_relue
niveau: terminale
serie: s2
matiere: maths
chapitre: derivation-primitives
duree_minutes: 30
validateur: Omar Nguer
valide_le: 2026-12-25
sources: Programme officiel de mathématiques, Terminales S2 et S4 (2006)
---

# Dérivation et primitives

La dérivée est l'outil central de l'étude de fonction : elle donne le sens de variation, les extremums, les tangentes et les points d'inflexion. Les primitives font le chemin inverse et préparent le calcul intégral. Au bac, presque chaque problème commence par une dérivée à calculer et un tableau de variations à dresser.

**À la fin du chapitre, tu dois savoir :**

- justifier qu'une fonction est dérivable en un point et écrire l'équation de la tangente ;
- dériver une fonction composée et une fonction réciproque ;
- étudier le sens de variation d'une fonction et trouver ses extremums ;
- trouver un point d'inflexion grâce à la dérivée seconde ;
- utiliser l'inégalité des accroissements finis pour encadrer ;
- calculer une primitive, et celle qui prend une valeur donnée en un point.

---

## 1. Nombre dérivé et tangente

**Définition.** Soit $f$ définie sur un intervalle contenant $a$. On dit que $f$ est **dérivable en $a$** si le taux d'accroissement a une limite finie :
$$
f'(a) = \lim_{h \to 0} \frac{f(a + h) - f(a)}{h}
$$
Le réel $f'(a)$ est le **nombre dérivé** de $f$ en $a$.

**Tangente.** Si $f$ est dérivable en $a$, la courbe $\mathcal{C}_f$ admet au point d'abscisse $a$ une tangente de coefficient directeur $f'(a)$, d'équation :
$$
y = f'(a)(x - a) + f(a)
$$

**Dérivabilité à gauche et à droite.** On peut calculer la limite du taux d'accroissement seulement pour $h < 0$ (dérivée à gauche) ou pour $h > 0$ (dérivée à droite). $f$ est dérivable en $a$ si et seulement si ces deux limites existent, sont finies et sont égales. Ce cas se présente surtout pour une fonction définie par morceaux, ou pour une valeur absolue.

Deux situations à savoir interpréter :
- les dérivées à gauche et à droite sont finies mais différentes : la courbe a deux **demi-tangentes** et forme un **point anguleux** ;
- le taux d'accroissement tend vers $\pm\infty$ : la courbe a une **tangente verticale** (ou une demi-tangente verticale).

> **Exemple 1.** $f(x) = |x|$ en $0$. Pour $h > 0$, $\dfrac{f(h) - f(0)}{h} = \dfrac{h}{h} = 1$. Pour $h < 0$, il vaut $\dfrac{-h}{h} = -1$. Les deux limites sont différentes : $f$ n'est pas dérivable en $0$, et sa courbe a un point anguleux à l'origine.
>
> **Exemple 2.** $f(x) = \sqrt{x}$ en $0$. Pour $h > 0$, $\dfrac{\sqrt{h} - 0}{h} = \dfrac{1}{\sqrt{h}}$, qui tend vers $+\infty$. $f$ n'est pas dérivable en $0$ : sa courbe a une demi-tangente verticale à l'origine.

**Dérivable implique continue.** Si $f$ est dérivable en $a$, elle est continue en $a$. La réciproque est fausse : $|x|$ est continue en $0$ sans y être dérivable.

**Théorème (admis).** Soit $f$ continue en $a$ et dérivable sur un intervalle autour de $a$, sauf peut-être en $a$. Si $\displaystyle \lim_{x \to a} f'(x) = \ell$ (un réel), alors $f$ est dérivable en $a$ et $f'(a) = \ell$. C'est pratique pour une fonction définie par morceaux : on calcule la dérivée de chaque morceau, puis sa limite au point de raccord.

---

## 2. Dérivées usuelles et opérations

| Fonction $f$ | Dérivée $f'$ | Valable sur |
|---|---|---|
| $k$ (constante) | $0$ | $\mathbb{R}$ |
| $x^n$ ($n$ entier, $n \geq 1$) | $n x^{n - 1}$ | $\mathbb{R}$ |
| $\dfrac{1}{x}$ | $-\dfrac{1}{x^2}$ | $]-\infty\,;0[$ et $]0\,;+\infty[$ |
| $\dfrac{1}{x^n}$ ($n \geq 1$) | $-\dfrac{n}{x^{n + 1}}$ | $]-\infty\,;0[$ et $]0\,;+\infty[$ |
| $\sqrt{x}$ | $\dfrac{1}{2\sqrt{x}}$ | $]0\,;+\infty[$ |
| $\sin x$ | $\cos x$ | $\mathbb{R}$ |
| $\cos x$ | $-\sin x$ | $\mathbb{R}$ |

Pour $u$ et $v$ dérivables et $k$ un réel :
$$
(u + v)' = u' + v' \qquad (ku)' = k u' \qquad (uv)' = u'v + uv'
$$
$$
\left(\frac{1}{v}\right)' = -\frac{v'}{v^2} \qquad \left(\frac{u}{v}\right)' = \frac{u'v - uv'}{v^2} \qquad \text{là où } v \neq 0
$$

---

## 3. Dérivée d'une fonction composée

**Théorème.** Si $u$ est dérivable en $x$ et $v$ dérivable en $u(x)$, alors $v \circ u$ est dérivable en $x$ et :
$$
(v \circ u)'(x) = u'(x) \times v'\big(u(x)\big)
$$
On dérive la fonction « extérieure » en gardant l'intérieur, puis on multiplie par la dérivée de l'intérieur.

Les cas à connaître par cœur :

| Fonction | Dérivée | Condition |
|---|---|---|
| $u^n$ ($n$ entier, $n \geq 1$) | $n\,u'\,u^{n - 1}$ | |
| $\dfrac{1}{u}$ | $-\dfrac{u'}{u^2}$ | $u \neq 0$ |
| $\sqrt{u}$ | $\dfrac{u'}{2\sqrt{u}}$ | $u > 0$ |
| $\sin(ax + b)$ | $a\cos(ax + b)$ | |
| $\cos(ax + b)$ | $-a\sin(ax + b)$ | |

> **Exemple 1.** $f(x) = (2x - 1)^5$. Ici $u = 2x - 1$, $u' = 2$, donc $f'(x) = 5 \times 2 \times (2x - 1)^4 = 10(2x - 1)^4$.
>
> **Exemple 2.** $g(x) = \sqrt{x^2 + 1}$, définie et dérivable sur $\mathbb{R}$ car $x^2 + 1 > 0$. Ici $u = x^2 + 1$, $u' = 2x$, donc :
> $$
> g'(x) = \frac{2x}{2\sqrt{x^2 + 1}} = \frac{x}{\sqrt{x^2 + 1}}
> $$

---

## 4. Dérivée d'une fonction réciproque

On a vu au chapitre « Limites et continuité » qu'une fonction $f$ continue et strictement monotone sur un intervalle $I$ réalise une bijection de $I$ sur $J = f(I)$, et admet une fonction réciproque $f^{-1}$.

**Théorème.** Si de plus $f$ est dérivable en $x_0$ avec $f'(x_0) \neq 0$, alors $f^{-1}$ est dérivable en $y_0 = f(x_0)$ et :
$$
\left(f^{-1}\right)'(y_0) = \frac{1}{f'(x_0)} = \frac{1}{f'\big(f^{-1}(y_0)\big)}
$$
Si $f'(x_0) = 0$, alors $f^{-1}$ n'est pas dérivable en $y_0$ : sa courbe y a une tangente verticale.

Graphiquement, les tangentes aux deux courbes sont symétriques par rapport à la droite $y = x$, ce qui explique qu'on « inverse » le coefficient directeur.

> **Exemple.** $f(x) = x^3 + x$ est continue et strictement croissante sur $\mathbb{R}$, car $f'(x) = 3x^2 + 1 > 0$. Ses limites en $-\infty$ et $+\infty$ sont $-\infty$ et $+\infty$ : c'est une bijection de $\mathbb{R}$ sur $\mathbb{R}$.
>
> On a $f(1) = 2$, donc $f^{-1}(2) = 1$, et :
> $$
> \left(f^{-1}\right)'(2) = \frac{1}{f'(1)} = \frac{1}{4}
> $$
> On a obtenu ce résultat sans jamais connaître l'expression de $f^{-1}$.

---

## 5. Sens de variation et extremums

**Théorème.** Soit $f$ dérivable sur un intervalle $I$.
- Si $f'(x) > 0$ sur $I$ (sauf peut-être en des points isolés où elle s'annule), $f$ est strictement croissante sur $I$.
- Si $f'(x) < 0$ sur $I$ (même remarque), $f$ est strictement décroissante sur $I$.
- Si $f'(x) = 0$ sur tout $I$, $f$ est constante sur $I$.

**Extremum local.** Si $f'$ s'annule en $x_0$ **en changeant de signe**, alors $f$ admet un extremum local en $x_0$ : un maximum si $f'$ passe de $+$ à $-$, un minimum si elle passe de $-$ à $+$. La tangente y est horizontale.

Attention : $f'(x_0) = 0$ ne suffit pas. Pour $f(x) = x^3$, on a $f'(0) = 0$, mais $f'$ reste positive des deux côtés : $0$ n'est pas un extremum.

**Méthode pour dresser un tableau de variations :**
1. préciser l'ensemble de définition et de dérivabilité ;
2. calculer $f'(x)$ et la factoriser le plus possible ;
3. étudier le signe de $f'(x)$ (tableau de signes) ;
4. en déduire les variations, et compléter avec les limites aux bornes et les valeurs des extremums.

---

## 6. Dérivées successives et points d'inflexion

Si $f'$ est elle-même dérivable, sa dérivée est la **dérivée seconde** de $f$, notée $f''$. On définit de même $f'''$, puis la dérivée $n$-ième $f^{(n)}$.

**Point d'inflexion.** Si $f''$ s'annule en $x_0$ **en changeant de signe**, le point $A\big(x_0\,;f(x_0)\big)$ est un **point d'inflexion** de $\mathcal{C}_f$ : la courbe traverse sa tangente en ce point.

> **Exemple.** Soit $f(x) = x^3 - 3x^2 + 1$.
> - $f'(x) = 3x^2 - 6x$ et $f''(x) = 6x - 6$.
> - $f''$ s'annule en $1$ et change de signe : elle est négative pour $x < 1$ et positive pour $x > 1$.
> - $f(1) = 1 - 3 + 1 = -1$ : le point $A(1\,;-1)$ est un point d'inflexion.
> - La tangente en $A$ a pour coefficient directeur $f'(1) = 3 - 6 = -3$, d'où son équation : $y = -3(x - 1) - 1$, soit $y = -3x + 2$.

---

## 7. Inégalité des accroissements finis

**Théorème.** Soit $f$ dérivable sur un intervalle $[a\,;b]$. S'il existe deux réels $m$ et $M$ tels que $m \leq f'(x) \leq M$ pour tout $x$ de $[a\,;b]$, alors :
$$
m(b - a) \leq f(b) - f(a) \leq M(b - a)
$$

**Forme avec la valeur absolue.** Si $|f'(x)| \leq M$ pour tout $x$ d'un intervalle $I$, alors pour tous $a$ et $b$ de $I$ :
$$
|f(b) - f(a)| \leq M\,|b - a|
$$

Cette inégalité sert à **encadrer** une expression qu'on ne sait pas calculer exactement. On la retrouve dans l'étude des suites $u_{n+1} = g(u_n)$, pour montrer que $|u_{n+1} - \ell| \leq k\,|u_n - \ell|$.

> **Exemple 1.** Pour $f = \sin$, on a $|f'(x)| = |\cos x| \leq 1$. Donc, pour tous réels $a$ et $b$ : $|\sin b - \sin a| \leq |b - a|$.
>
> **Exemple 2.** Montrons que pour tout $x \geq 0$, $\sqrt{1 + x} \leq 1 + \dfrac{x}{2}$.
> Soit $f(t) = \sqrt{1 + t}$ sur $[0\,;x]$. On a $f'(t) = \dfrac{1}{2\sqrt{1 + t}} \leq \dfrac{1}{2}$, car $\sqrt{1 + t} \geq 1$.
> L'inégalité des accroissements finis donne $f(x) - f(0) \leq \dfrac{1}{2}(x - 0)$, soit $\sqrt{1 + x} - 1 \leq \dfrac{x}{2}$.

---

## 8. Primitives : définition et propriétés

**Définition.** Soit $f$ définie sur un intervalle $I$. Une **primitive** de $f$ sur $I$ est une fonction $F$ dérivable sur $I$ telle que $F'(x) = f(x)$ pour tout $x$ de $I$.

Chercher une primitive, c'est donc faire le chemin inverse de la dérivation.

**Propriétés.**
- **Existence (admis).** Toute fonction continue sur un intervalle admet des primitives sur cet intervalle.
- **Infinité de primitives.** Si $F$ est une primitive de $f$ sur $I$, les autres sont les fonctions $F + c$, où $c$ est une constante réelle.
- **Primitive avec une condition.** Pour $x_0$ dans $I$ et un réel $y_0$, il existe **une seule** primitive $F$ de $f$ telle que $F(x_0) = y_0$.

> **Exemple.** Cherchons la primitive de $f(x) = 2x + 1$ qui s'annule en $1$. Les primitives de $f$ sont les fonctions $F(x) = x^2 + x + c$. La condition $F(1) = 0$ donne $1 + 1 + c = 0$, donc $c = -2$ et $F(x) = x^2 + x - 2$.

---

## 9. Calcul de primitives

On lit le tableau des dérivées « à l'envers ». Dans le tableau, $c$ est une constante réelle quelconque.

| Fonction $f$ | Une primitive $F$ | Valable sur |
|---|---|---|
| $k$ (constante) | $kx$ | $\mathbb{R}$ |
| $x^n$ ($n$ entier, $n \geq 0$) | $\dfrac{x^{n + 1}}{n + 1}$ | $\mathbb{R}$ |
| $\dfrac{1}{x^2}$ | $-\dfrac{1}{x}$ | $]-\infty\,;0[$ ou $]0\,;+\infty[$ |
| $\dfrac{1}{\sqrt{x}}$ | $2\sqrt{x}$ | $]0\,;+\infty[$ |
| $\cos x$ | $\sin x$ | $\mathbb{R}$ |
| $\sin x$ | $-\cos x$ | $\mathbb{R}$ |
| $\cos(ax + b)$, $a \neq 0$ | $\dfrac{1}{a}\sin(ax + b)$ | $\mathbb{R}$ |
| $\sin(ax + b)$, $a \neq 0$ | $-\dfrac{1}{a}\cos(ax + b)$ | $\mathbb{R}$ |

Et les formes composées, où $u$ est une fonction dérivable :

| Fonction $f$ | Une primitive $F$ | Condition |
|---|---|---|
| $u'\,u^n$ ($n$ entier, $n \geq 0$) | $\dfrac{u^{n + 1}}{n + 1}$ | |
| $\dfrac{u'}{u^2}$ | $-\dfrac{1}{u}$ | $u \neq 0$ |
| $\dfrac{u'}{\sqrt{u}}$ | $2\sqrt{u}$ | $u > 0$ |

Les primitives de $\dfrac{u'}{u}$ et de $u'\,e^{u}$ sont traitées dans les chapitres sur le logarithme et l'exponentielle.

**Méthode.** On cherche à reconnaître une forme du tableau. S'il manque une constante multiplicative, on la fait apparaître.

> **Exemple 1.** $f(x) = x(x^2 + 1)^3$. Avec $u = x^2 + 1$, on a $u' = 2x$. On écrit $f(x) = \dfrac{1}{2} \times 2x\,(x^2 + 1)^3 = \dfrac{1}{2}\,u'\,u^3$. Une primitive est donc :
> $$
> F(x) = \frac{1}{2} \times \frac{(x^2 + 1)^4}{4} = \frac{(x^2 + 1)^4}{8}
> $$
> **Vérification :** $F'(x) = \dfrac{4 \times 2x\,(x^2 + 1)^3}{8} = x(x^2 + 1)^3$.
>
> **Exemple 2.** $g(x) = \dfrac{3}{(2x + 1)^2}$ sur $\left]-\dfrac{1}{2}\,;+\infty\right[$. Avec $u = 2x + 1$, on a $u' = 2$, donc $g(x) = \dfrac{3}{2} \times \dfrac{u'}{u^2}$. Une primitive est :
> $$
> G(x) = -\frac{3}{2(2x + 1)}
> $$

Prends l'habitude de **vérifier une primitive en la dérivant** : c'est rapide et ça évite la plupart des erreurs.

---

## À retenir

- Tangente en $a$ : $y = f'(a)(x - a) + f(a)$.
- Dérivées à gauche et à droite différentes : point anguleux. Taux d'accroissement infini : tangente verticale.
- Fonction composée : $(v \circ u)' = u' \times (v' \circ u)$. À connaître : $(u^n)'$, $\left(\dfrac{1}{u}\right)'$ et $(\sqrt{u})'$.
- Réciproque : $\left(f^{-1}\right)'(y_0) = \dfrac{1}{f'(x_0)}$ avec $y_0 = f(x_0)$, à condition que $f'(x_0) \neq 0$.
- Extremum ou point d'inflexion : la dérivée (ou la dérivée seconde) s'annule **en changeant de signe**.
- Accroissements finis : $|f'| \leq M$ donne $|f(b) - f(a)| \leq M|b - a|$.
- Deux primitives d'une même fonction diffèrent d'une constante. Une condition $F(x_0) = y_0$ fixe cette constante.

---

## Exercices d'application

**Exercice 1.** Calculer la dérivée de chaque fonction.
1. $f(x) = (3x^2 - 1)^4$ sur $\mathbb{R}$
2. $g(x) = \sqrt{4 - x^2}$ sur $]-2\,;2[$
3. $h(x) = \dfrac{x}{x^2 + 1}$ sur $\mathbb{R}$

**Indices.**

- Repère d'abord la forme de chaque fonction : une puissance $u^n$, une racine $\sqrt{u}$, un quotient $\dfrac{u}{v}$.
- $(u^n)' = n\,u'\,u^{n-1}$, $\left(\sqrt{u}\right)' = \dfrac{u'}{2\sqrt{u}}$ et $\left(\dfrac{u}{v}\right)' = \dfrac{u'v - uv'}{v^2}$. Écris $u$ et $u'$ avant de remplacer.

**Exercice 2.** Soit $f(x) = x^3 + 3x - 1$ sur $\mathbb{R}$.
1. Montrer que $f$ réalise une bijection de $\mathbb{R}$ sur $\mathbb{R}$.
2. Calculer $f(1)$, puis $\left(f^{-1}\right)'(3)$.

**Indices.**

- 1) Une fonction continue et strictement monotone sur un intervalle réalise une bijection de cet intervalle sur son image. Étudie le signe de $f'(x)$ et les limites en $\pm\infty$.
- 2) $f(1)$ te donne un nombre dont tu connais l'image par $f^{-1}$. Utilise ensuite $\left(f^{-1}\right)'(b) = \dfrac{1}{f'(a)}$ avec $f(a) = b$.

**Exercice 3.** Déterminer une primitive de chaque fonction.
1. $f(x) = x^2 - 4x + 3$ sur $\mathbb{R}$
2. $g(x) = \dfrac{2x}{(x^2 + 1)^2}$ sur $\mathbb{R}$
3. $h(x) = \cos(2x)$ sur $\mathbb{R}$
4. La primitive de $k(x) = 6x^2 - 2$ qui prend la valeur $1$ en $1$.

**Indices.**

- Une primitive se vérifie toujours : dérive ta réponse, tu dois retrouver la fonction de départ.
- 2) Pose $u = x^2 + 1$ : que vaut $u'$ ? 3) Dérive $\sin(2x)$ et regarde le coefficient qui apparaît en trop. 4) Écris toutes les primitives avec une constante $c$, puis utilise $K(1) = 1$.

**Exercice 4.** À l'aide de l'inégalité des accroissements finis, montrer que pour tout $x \geq 0$, $\sin x \leq x$.

**Indices.**

- Applique l'inégalité à la fonction $\sin$ entre $0$ et $x$.
- La dérivée de $\sin$ est $\cos$. Par quel nombre $\cos t$ est-il toujours majoré ?

### Corrigés

**Exercice 1.**
1. Avec $u = 3x^2 - 1$ et $u' = 6x$ : $f'(x) = 4 \times 6x\,(3x^2 - 1)^3 = 24x\,(3x^2 - 1)^3$.
2. Avec $u = 4 - x^2$ et $u' = -2x$ : $g'(x) = \dfrac{-2x}{2\sqrt{4 - x^2}} = -\dfrac{x}{\sqrt{4 - x^2}}$.
3. Formule du quotient : $h'(x) = \dfrac{1 \times (x^2 + 1) - x \times 2x}{(x^2 + 1)^2} = \dfrac{1 - x^2}{(x^2 + 1)^2}$.

**Exercice 2.**
1. $f$ est dérivable sur $\mathbb{R}$ et $f'(x) = 3x^2 + 3 > 0$ : $f$ est continue et strictement croissante. Ses limites en $-\infty$ et en $+\infty$ sont $-\infty$ et $+\infty$, donc $f(\mathbb{R}) = \mathbb{R}$ : $f$ réalise une bijection de $\mathbb{R}$ sur $\mathbb{R}$.
2. $f(1) = 1 + 3 - 1 = 3$, donc $f^{-1}(3) = 1$. Comme $f'(1) = 6 \neq 0$ : $\left(f^{-1}\right)'(3) = \dfrac{1}{f'(1)} = \dfrac{1}{6}$.

**Exercice 3.**
1. $F(x) = \dfrac{x^3}{3} - 2x^2 + 3x$.
2. Avec $u = x^2 + 1$ et $u' = 2x$, on reconnaît $\dfrac{u'}{u^2}$ : $G(x) = -\dfrac{1}{x^2 + 1}$.
3. $H(x) = \dfrac{1}{2}\sin(2x)$.
4. Les primitives de $k$ sont $K(x) = 2x^3 - 2x + c$. La condition $K(1) = 1$ donne $2 - 2 + c = 1$, donc $c = 1$ et $K(x) = 2x^3 - 2x + 1$.

**Exercice 4.** Soit $x \geq 0$. La fonction $\sin$ est dérivable sur $[0\,;x]$ et sa dérivée $\cos$ vérifie $\cos t \leq 1$. L'inégalité des accroissements finis, avec $M = 1$, donne $\sin x - \sin 0 \leq 1 \times (x - 0)$, c'est-à-dire $\sin x \leq x$.
