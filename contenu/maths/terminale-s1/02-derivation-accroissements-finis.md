---
titre: Dérivation, accroissements finis et primitives
slug: ts1-maths-derivation-accroissements-finis-cours
genre: fiche_cours
acces: gratuit
statut: publiee
mode: generee_ia_relue
niveau: terminale
serie: s1
matiere: maths
chapitre: derivation-accroissements-finis
duree_minutes: 60
validateur: Omar Nguer
valide_le: 2026-12-26
sources: Programme officiel de mathématiques, Terminales S1 et S3 (2006), publié par l'Office du Bac
---

# Dérivation, accroissements finis et primitives

La dérivée donne le sens de variation, les tangentes et les extremums. En S1, on ajoute un théorème central, celui des **accroissements finis**, qui relie la variation d'une fonction à sa dérivée : il sert à démontrer des inégalités et à étudier la convergence des suites $u_{n+1} = f(u_n)$. Les primitives préparent le calcul intégral.

**À la fin du chapitre, tu dois savoir :**

- étudier la dérivabilité d'une fonction en un point, par la définition ou par prolongement de la dérivée ;
- dériver une fonction composée et une fonction réciproque ;
- calculer des dérivées successives et démontrer une formule par récurrence ;
- énoncer et utiliser le théorème et l'inégalité des accroissements finis ;
- étudier les variations d'une fonction et trouver un point d'inflexion ;
- calculer une primitive.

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

**Dérivées successives à connaître.** Pour tout entier naturel $n$ :
$$
\sin^{(n)}(x) = \sin\left(x + n\frac{\pi}{2}\right) \qquad \cos^{(n)}(x) = \cos\left(x + n\frac{\pi}{2}\right)
$$

*Pourquoi ?* On a $\sin' x = \cos x = \sin\left(x + \dfrac{\pi}{2}\right)$ : dériver $\sin$, c'est ajouter $\dfrac{\pi}{2}$ à la variable. Une récurrence immédiate donne la formule. C'est la même chose pour $\cos$.

> **Exemple.** $\sin^{(2026)}(x) = \sin\left(x + 1013\pi\right) = -\sin x$, car $1013$ est impair.

---

## 7. Théorème des accroissements finis

**Théorème (admis).** Si $f$ est continue sur $[a\,;b]$ et dérivable sur $]a\,;b[$, avec $a < b$, alors il existe au moins un réel $c$ de $]a\,;b[$ tel que :
$$
f(b) - f(a) = f'(c)\,(b - a)
$$

**Interprétation graphique.** Le nombre $\dfrac{f(b) - f(a)}{b - a}$ est le coefficient directeur de la corde $(AB)$. Le théorème dit qu'il existe un point de la courbe où la tangente est **parallèle à cette corde**.

**Cas particulier (théorème de Rolle).** Si $f(a) = f(b)$, il existe $c$ dans $]a\,;b[$ tel que $f'(c) = 0$.

**Conséquence.** C'est ce théorème qui justifie le lien entre le signe de la dérivée et les variations. Si $f' > 0$ sur $I$ et si $a < b$, alors $f(b) - f(a) = f'(c)(b - a) > 0$ : $f$ est strictement croissante.

> **Exemple.** Montrons que pour tout $x > 0$, $\dfrac{x}{1 + x} < \ln(1 + x) < x$ (la fonction $\ln$ est étudiée au chapitre suivant, avec $(\ln t)' = \dfrac{1}{t}$).
> On applique le théorème à $\ln$ entre $1$ et $1 + x$ : il existe $c \in \,]1\,;1 + x[$ tel que $\ln(1 + x) - \ln 1 = \dfrac{1}{c} \times x$. Comme $1 < c < 1 + x$, on a $\dfrac{1}{1 + x} < \dfrac{1}{c} < 1$. On multiplie par $x > 0$ et on obtient l'encadrement.

---

## 8. Inégalité des accroissements finis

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

## 9. Primitives : définition et propriétés

**Définition.** Soit $f$ définie sur un intervalle $I$. Une **primitive** de $f$ sur $I$ est une fonction $F$ dérivable sur $I$ telle que $F'(x) = f(x)$ pour tout $x$ de $I$.

Chercher une primitive, c'est donc faire le chemin inverse de la dérivation.

**Propriétés.**
- **Existence (admis).** Toute fonction continue sur un intervalle admet des primitives sur cet intervalle.
- **Infinité de primitives.** Si $F$ est une primitive de $f$ sur $I$, les autres sont les fonctions $F + c$, où $c$ est une constante réelle.
- **Primitive avec une condition.** Pour $x_0$ dans $I$ et un réel $y_0$, il existe **une seule** primitive $F$ de $f$ telle que $F(x_0) = y_0$.

> **Exemple.** Cherchons la primitive de $f(x) = 2x + 1$ qui s'annule en $1$. Les primitives de $f$ sont les fonctions $F(x) = x^2 + x + c$. La condition $F(1) = 0$ donne $1 + 1 + c = 0$, donc $c = -2$ et $F(x) = x^2 + x - 2$.

---

## 10. Calcul de primitives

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

Les primitives de $\dfrac{u'}{u}$ et de $u'\,e^{u}$ sont traitées dans les chapitres « Fonctions logarithmes » et « Fonctions exponentielles et puissances ».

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
- Théorème des accroissements finis : il existe $c \in \,]a\,;b[$ tel que $f(b) - f(a) = f'(c)(b - a)$.
- $\sin^{(n)}(x) = \sin\left(x + n\dfrac{\pi}{2}\right)$ et $\cos^{(n)}(x) = \cos\left(x + n\dfrac{\pi}{2}\right)$.

---

## Exercices d'application

**Exercice 1.** Soit $f$ définie sur $\mathbb{R}$ par $f(x) = x^2\sin\dfrac{1}{x}$ si $x \neq 0$, et $f(0) = 0$.
1. Montrer que $f$ est dérivable en $0$ et calculer $f'(0)$.
2. Calculer $f'(x)$ pour $x \neq 0$. La fonction $f'$ est-elle continue en $0$ ?

**Indices.**

- 1) Reviens à la définition : écris le taux d'accroissement en $0$ et encadre $\sin\dfrac{1}{x}$ entre $-1$ et $1$.
- 2) Dérive le produit, puis cherche si $\cos\dfrac{1}{x}$ a une limite en $0$ : regarde ce qui se passe pour $x = \dfrac{1}{n\pi}$.

**Exercice 2.** Soit $f(x) = \tan x$ sur $I = \left]-\dfrac{\pi}{2}\,;\dfrac{\pi}{2}\right[$.
1. Montrer que $f$ réalise une bijection de $I$ sur $\mathbb{R}$. On note $g$ sa réciproque.
2. Montrer que $g$ est dérivable sur $\mathbb{R}$ et que $g'(x) = \dfrac{1}{1 + x^2}$.
3. Montrer que pour tout $x > 0$, $g(x) + g\left(\dfrac{1}{x}\right) = \dfrac{\pi}{2}$.

**Indices.**

- 1) Rappel : $\tan' = 1 + \tan^2$. Quel est son signe ? Calcule les limites aux bornes de $I$.
- 2) Utilise $g'(x) = \dfrac{1}{f'(g(x))}$ et souviens-toi que $\tan(g(x)) = x$. 3) Dérive le membre de gauche, puis calcule sa valeur en $x = 1$.

**Exercice 3.**
1. Soient $a$ et $b$ deux réels tels que $0 < a < b$. Montrer que $\dfrac{b - a}{2\sqrt{b}} < \sqrt{b} - \sqrt{a} < \dfrac{b - a}{2\sqrt{a}}$.
2. En déduire un encadrement de $\sqrt{10\,001}$.

**Indices.**

- 1) Applique le théorème des accroissements finis à la fonction racine carrée sur $[a\,;b]$, puis encadre $\dfrac{1}{2\sqrt{c}}$.
- 2) Choisis $a = 10\,000$ et $b = 10\,001$. Pour le membre de gauche, utilise $\sqrt{10\,001} < 101$.

**Exercice 4.** Déterminer les réels $a$ et $b$ pour que la fonction $f$, définie par $f(x) = ax^2 + b$ si $x < 1$ et $f(x) = \sqrt{x}$ si $x \geq 1$, soit dérivable en $1$.

**Indices.**

- Une fonction dérivable est continue : écris d'abord la condition de continuité en $1$.
- Écris ensuite que le nombre dérivé à gauche et le nombre dérivé à droite en $1$ sont égaux.

**Exercice 5.**
1. Soit $f(x) = \dfrac{1}{x - 1}$ sur $]1\,;+\infty[$. Démontrer par récurrence que $f^{(n)}(x) = \dfrac{(-1)^n\,n!}{(x - 1)^{n + 1}}$ pour tout entier naturel $n$.
2. Déterminer $\alpha$ et $\beta$ tels que $\dfrac{1}{x^2 - 1} = \dfrac{\alpha}{x - 1} + \dfrac{\beta}{x + 1}$.
3. En déduire la dérivée $n$-ième de $g(x) = \dfrac{1}{x^2 - 1}$ sur $]1\,;+\infty[$.

**Indices.**

- 1) Pour l'hérédité, dérive $(x - 1)^{-(n + 1)}$ et utilise $(n + 1) \times n! = (n + 1)!$.
- 2) Mets au même dénominateur et identifie. 3) La dérivée $n$-ième d'une somme est la somme des dérivées $n$-ièmes ; adapte la question 1 à $\dfrac{1}{x + 1}$.

### Corrigés

**Exercice 1.**
1. Pour $x \neq 0$, $\dfrac{f(x) - f(0)}{x} = x\sin\dfrac{1}{x}$, et $\left|x\sin\dfrac{1}{x}\right| \leq |x|$, qui tend vers $0$. Donc $f$ est dérivable en $0$ et $f'(0) = 0$.
2. Pour $x \neq 0$, $f'(x) = 2x\sin\dfrac{1}{x} + x^2 \times \left(-\dfrac{1}{x^2}\right)\cos\dfrac{1}{x} = 2x\sin\dfrac{1}{x} - \cos\dfrac{1}{x}$. Le premier terme tend vers $0$, mais $\cos\dfrac{1}{x}$ n'a pas de limite : pour $x = \dfrac{1}{n\pi}$, il vaut $(-1)^n$. Donc $f'$ n'a pas de limite en $0$ : elle n'est pas continue en $0$, alors que $f$ y est dérivable.

**Exercice 2.**
1. $f'(x) = 1 + \tan^2 x > 0$ : $f$ est continue et strictement croissante sur $I$. Ses limites aux bornes sont $-\infty$ et $+\infty$ : c'est une bijection de $I$ sur $\mathbb{R}$.
2. $f'$ ne s'annule pas, donc $g$ est dérivable sur $\mathbb{R}$ et $g'(x) = \dfrac{1}{f'(g(x))} = \dfrac{1}{1 + \tan^2(g(x))} = \dfrac{1}{1 + x^2}$.
3. Soit $\varphi(x) = g(x) + g\left(\dfrac{1}{x}\right)$ sur $]0\,;+\infty[$. $\varphi'(x) = \dfrac{1}{1 + x^2} - \dfrac{1}{x^2} \times \dfrac{1}{1 + \frac{1}{x^2}} = \dfrac{1}{1 + x^2} - \dfrac{1}{x^2 + 1} = 0$. $\varphi$ est constante, égale à $\varphi(1) = 2g(1) = 2 \times \dfrac{\pi}{4} = \dfrac{\pi}{2}$.

**Exercice 3.**
1. La fonction racine carrée est continue sur $[a\,;b]$ et dérivable sur $]a\,;b[$. Il existe donc $c \in \,]a\,;b[$ tel que $\sqrt{b} - \sqrt{a} = \dfrac{b - a}{2\sqrt{c}}$. Comme $0 < a < c < b$, $\dfrac{1}{2\sqrt{b}} < \dfrac{1}{2\sqrt{c}} < \dfrac{1}{2\sqrt{a}}$. On multiplie par $b - a > 0$.
2. $\dfrac{1}{2\sqrt{10\,001}} < \sqrt{10\,001} - 100 < \dfrac{1}{200}$. Comme $\sqrt{10\,001} < 101$, $\dfrac{1}{202} < \sqrt{10\,001} - 100 < \dfrac{1}{200}$, d'où $100{,}0049 < \sqrt{10\,001} < 100{,}005$.

**Exercice 4.** Continuité : $a + b = \sqrt{1} = 1$. À gauche, le nombre dérivé est $2a \times 1 = 2a$ ; à droite, c'est $\dfrac{1}{2\sqrt{1}} = \dfrac{1}{2}$. Donc $2a = \dfrac{1}{2}$, soit $a = \dfrac{1}{4}$ et $b = \dfrac{3}{4}$. Alors $f$ est dérivable en $1$ et $f'(1) = \dfrac{1}{2}$.

**Exercice 5.**
1. Pour $n = 0$ : $\dfrac{(-1)^0\,0!}{x - 1} = f(x)$. Si la formule est vraie au rang $n$, on dérive : $f^{(n+1)}(x) = (-1)^n\,n! \times \dfrac{-(n + 1)}{(x - 1)^{n + 2}} = \dfrac{(-1)^{n+1}(n + 1)!}{(x - 1)^{n + 2}}$. Elle est vraie pour tout $n$.
2. $\alpha(x + 1) + \beta(x - 1) = 1$ donne $\alpha + \beta = 0$ et $\alpha - \beta = 1$, donc $\alpha = \dfrac{1}{2}$ et $\beta = -\dfrac{1}{2}$.
3. De la même façon, la dérivée $n$-ième de $\dfrac{1}{x + 1}$ est $\dfrac{(-1)^n\,n!}{(x + 1)^{n + 1}}$. Donc $g^{(n)}(x) = \dfrac{(-1)^n\,n!}{2}\left[\dfrac{1}{(x - 1)^{n + 1}} - \dfrac{1}{(x + 1)^{n + 1}}\right]$.
