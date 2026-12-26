---
titre: Limites et continuité
slug: ts2-maths-limites-continuite-cours
genre: fiche_cours
acces: gratuit
statut: publiee
mode: generee_ia_relue
niveau: terminale
serie: s2
matiere: maths
chapitre: limites-continuite
duree_minutes: 25
validateur: Omar Nguer
valide_le: 2026-12-21
sources: Programme officiel de mathématiques, Terminales S2 et S4 (2006)
---

# Limites et continuité

Ce chapitre sert de base à toute l'analyse de Terminale : on en a besoin pour étudier une fonction, chercher ses asymptotes, montrer qu'une équation a une solution et définir une fonction réciproque. Au bac, ces notions reviennent dans presque tous les problèmes d'étude de fonction.

**À la fin du chapitre, tu dois savoir :**

- calculer une limite et lever une forme indéterminée ;
- utiliser les théorèmes de comparaison ;
- trouver les asymptotes et les branches infinies d'une courbe ;
- montrer qu'une fonction est continue, ou la prolonger par continuité ;
- montrer qu'une équation $f(x) = k$ a une unique solution et l'encadrer ;
- justifier qu'une fonction admet une réciproque.

---

## 1. Limites des fonctions de référence

Pour tout entier $n \geq 1$ :

| Fonction | En $+\infty$ | En $-\infty$ | En $0$ |
|---|---|---|---|
| $x^n$ | $+\infty$ | $+\infty$ si $n$ pair, $-\infty$ si $n$ impair | $0$ |
| $\dfrac{1}{x^n}$ | $0$ | $0$ | voir ci-dessous |
| $\sqrt{x}$ | $+\infty$ | non définie | $0$ |

En $0$, $\dfrac{1}{x^n}$ tend vers $+\infty$ à droite. À gauche, elle tend vers $+\infty$ si $n$ est pair et vers $-\infty$ si $n$ est impair.

---

## 2. Opérations sur les limites et formes indéterminées

On calcule la limite d'une somme, d'un produit ou d'un quotient à partir des limites de chaque morceau. Les règles sont intuitives (par exemple $+\infty + \ell = +\infty$, ou $\ell \times (+\infty) = -\infty$ si $\ell < 0$), sauf dans quatre cas où on ne peut pas conclure directement. Ce sont les **formes indéterminées** :

$$
+\infty - \infty \qquad 0 \times \infty \qquad \frac{\infty}{\infty} \qquad \frac{0}{0}
$$

Face à une forme indéterminée, on transforme l'écriture de la fonction.

**Méthode 1 : polynôme ou fonction rationnelle en $\pm\infty$.**
En $+\infty$ ou en $-\infty$, un polynôme a la même limite que son terme de plus haut degré. Une fonction rationnelle a la même limite que le quotient des termes de plus haut degré.

> **Exemple.** $\displaystyle \lim_{x \to +\infty} \frac{3x^2 - x + 5}{2x^2 + 7} = \lim_{x \to +\infty} \frac{3x^2}{2x^2} = \frac{3}{2}$.

**Méthode 2 : forme $\dfrac{0}{0}$ avec des polynômes.**
Si $P(a) = 0$ et $Q(a) = 0$, alors $x - a$ divise $P(x)$ et $Q(x)$ : on factorise et on simplifie.

> **Exemple.** $\displaystyle \lim_{x \to 2} \frac{x^2 - 4}{x - 2} = \lim_{x \to 2} \frac{(x - 2)(x + 2)}{x - 2} = \lim_{x \to 2} (x + 2) = 4$.

**Méthode 3 : expression avec une racine carrée.**
On multiplie par la **quantité conjuguée**, en utilisant $(\sqrt{A} - B)(\sqrt{A} + B) = A - B^2$.

> **Exemple.** En $+\infty$, $\sqrt{x^2 + 1} - x$ donne la forme $+\infty - \infty$. On écrit :
> $$
> \sqrt{x^2 + 1} - x = \frac{(\sqrt{x^2 + 1} - x)(\sqrt{x^2 + 1} + x)}{\sqrt{x^2 + 1} + x} = \frac{1}{\sqrt{x^2 + 1} + x}
> $$
> Le dénominateur tend vers $+\infty$, donc $\displaystyle \lim_{x \to +\infty} \left(\sqrt{x^2 + 1} - x\right) = 0$.

---

## 3. Limites à gauche et à droite : la forme « $\dfrac{a}{0}$ »

Quand le numérateur tend vers un réel $a \neq 0$ et le dénominateur vers $0$, la limite est infinie. Son signe dépend du signe du dénominateur : on calcule donc séparément la limite à gauche ($x \to x_0^-$) et à droite ($x \to x_0^+$).

> **Exemple.** Soit $f(x) = \dfrac{2x + 1}{x - 1}$. Quand $x \to 1$, le numérateur tend vers $3$.
> - Si $x > 1$, alors $x - 1 > 0$, donc $\displaystyle \lim_{x \to 1^+} f(x) = +\infty$.
> - Si $x < 1$, alors $x - 1 < 0$, donc $\displaystyle \lim_{x \to 1^-} f(x) = -\infty$.

---

## 4. Théorèmes de comparaison

Ils servent quand on ne sait pas calculer directement la limite, en particulier avec $\sin$ et $\cos$, qui n'ont pas de limite en $\pm\infty$.

Soient $f$, $g$ et $h$ trois fonctions définies au voisinage de $+\infty$ (les théorèmes restent vrais en $-\infty$ et en un réel $a$).

**Minoration.** Si $f(x) \geq g(x)$ et $\displaystyle \lim_{x \to +\infty} g(x) = +\infty$, alors $\displaystyle \lim_{x \to +\infty} f(x) = +\infty$.

**Majoration.** Si $f(x) \leq g(x)$ et $\displaystyle \lim_{x \to +\infty} g(x) = -\infty$, alors $\displaystyle \lim_{x \to +\infty} f(x) = -\infty$.

**Théorème des gendarmes.** Si $g(x) \leq f(x) \leq h(x)$ et si $g$ et $h$ ont la même limite $\ell$, alors $\displaystyle \lim_{x \to +\infty} f(x) = \ell$.

> **Exemple 1.** Pour tout réel $x$, $\sin x \geq -1$, donc $x + \sin x \geq x - 1$. Comme $\displaystyle \lim_{x \to +\infty} (x - 1) = +\infty$, on obtient $\displaystyle \lim_{x \to +\infty} (x + \sin x) = +\infty$.
>
> **Exemple 2.** Pour $x > 0$, $-1 \leq \cos x \leq 1$, donc $-\dfrac{1}{x} \leq \dfrac{\cos x}{x} \leq \dfrac{1}{x}$. Les deux encadrements tendent vers $0$, donc $\displaystyle \lim_{x \to +\infty} \frac{\cos x}{x} = 0$.

---

## 5. Limite d'une fonction composée

Si $\displaystyle \lim_{x \to a} u(x) = b$ et $\displaystyle \lim_{X \to b} v(X) = c$, alors $\displaystyle \lim_{x \to a} v\big(u(x)\big) = c$.

Ici $a$, $b$ et $c$ peuvent être des réels ou $\pm\infty$. En pratique, on calcule d'abord la limite de la fonction « intérieure », puis on l'injecte dans la fonction « extérieure ».

> **Exemple.** Calculons $\displaystyle \lim_{x \to +\infty} \sqrt{\frac{4x + 1}{x + 3}}$.
> - Intérieur : $\displaystyle \lim_{x \to +\infty} \frac{4x + 1}{x + 3} = \lim_{x \to +\infty} \frac{4x}{x} = 4$.
> - Extérieur : $\displaystyle \lim_{X \to 4} \sqrt{X} = 2$.
>
> Donc la limite vaut $2$.

---

## 6. Asymptotes et branches infinies

On note $\mathcal{C}_f$ la courbe représentative de $f$ dans un repère.

**Asymptote verticale.** Si $\displaystyle \lim_{x \to x_0} f(x) = \pm\infty$ (à gauche ou à droite), la droite d'équation $x = x_0$ est asymptote verticale à $\mathcal{C}_f$.

**Asymptote horizontale.** Si $\displaystyle \lim_{x \to \pm\infty} f(x) = \ell$, la droite d'équation $y = \ell$ est asymptote horizontale à $\mathcal{C}_f$.

**Asymptote oblique.** La droite d'équation $y = ax + b$ (avec $a \neq 0$) est asymptote oblique à $\mathcal{C}_f$ en $+\infty$ si :
$$
\lim_{x \to +\infty} \big[f(x) - (ax + b)\big] = 0
$$
(même définition en $-\infty$). Le signe de $f(x) - (ax + b)$ donne la **position** de la courbe par rapport à l'asymptote : au-dessus si ce signe est positif, en dessous s'il est négatif.

**Comment trouver $a$ et $b$ quand on ne les connaît pas.** Quand $\displaystyle \lim_{x \to +\infty} f(x) = \pm\infty$, on calcule :
$$
a = \lim_{x \to +\infty} \frac{f(x)}{x} \qquad \text{puis} \qquad b = \lim_{x \to +\infty} \big[f(x) - ax\big]
$$

**Branches infinies : le tableau à suivre.** Quand $\displaystyle \lim_{x \to +\infty} f(x) = \pm\infty$, on calcule la limite de $\dfrac{f(x)}{x}$ et on conclut ainsi :

| Si $\displaystyle \lim_{x \to +\infty} \frac{f(x)}{x}$ vaut… | et… | alors $\mathcal{C}_f$ admet… |
|---|---|---|
| $\pm\infty$ | | une branche parabolique de direction l'axe des ordonnées |
| $0$ | | une branche parabolique de direction l'axe des abscisses |
| un réel $a \neq 0$ | $\displaystyle \lim_{x \to +\infty} \big[f(x) - ax\big] = \pm\infty$ | une branche parabolique de direction la droite $y = ax$ |
| un réel $a \neq 0$ | $\displaystyle \lim_{x \to +\infty} \big[f(x) - ax\big] = b$ réel | une asymptote oblique $y = ax + b$ |

> **Exemple.** Soit $f(x) = \dfrac{x^2 + 1}{x - 1}$ sur $\mathbb{R} \setminus \{1\}$. On vérifie que
> $$
> f(x) = x + 1 + \frac{2}{x - 1}
> $$
> en réduisant au même dénominateur : $(x + 1)(x - 1) + 2 = x^2 + 1$.
> - $\displaystyle \lim_{x \to +\infty} \big[f(x) - (x + 1)\big] = \lim_{x \to +\infty} \frac{2}{x - 1} = 0$ : la droite $y = x + 1$ est asymptote oblique en $+\infty$ (et de même en $-\infty$).
> - Pour $x > 1$, $\dfrac{2}{x - 1} > 0$ : la courbe est au-dessus de l'asymptote. Pour $x < 1$, elle est en dessous.
> - $\displaystyle \lim_{x \to 1^+} f(x) = +\infty$ et $\displaystyle \lim_{x \to 1^-} f(x) = -\infty$ : la droite $x = 1$ est asymptote verticale.

---

## 7. Continuité

**Définition.** Soit $f$ une fonction définie sur un intervalle contenant $a$. On dit que $f$ est **continue en $a$** si :
$$
\lim_{x \to a} f(x) = f(a)
$$
Graphiquement, la courbe se trace « sans lever le crayon » autour du point d'abscisse $a$. On dit que $f$ est continue sur un intervalle $I$ si elle est continue en tout point de $I$.

**Continuité à gauche et à droite.** $f$ est continue en $a$ si et seulement si :
$$
\lim_{x \to a^-} f(x) = \lim_{x \to a^+} f(x) = f(a)
$$
C'est la méthode à utiliser pour une fonction définie par morceaux.

**Fonctions continues à connaître.** Sont continues sur chaque intervalle de leur ensemble de définition :
- les polynômes, les fonctions rationnelles, $\sqrt{x}$, $\sin x$ et $\cos x$ ;
- les sommes, produits, quotients (dénominateur non nul) et composées de fonctions continues.

> **Exemple (fonction définie par morceaux).** Soit $f$ définie par $f(x) = x^2 + m$ si $x < 1$ et $f(x) = 2x + 1$ si $x \geq 1$, où $m$ est un réel.
> - $\displaystyle \lim_{x \to 1^-} f(x) = 1 + m$ ;
> - $\displaystyle \lim_{x \to 1^+} f(x) = f(1) = 3$.
>
> $f$ est continue en $1$ si et seulement si $1 + m = 3$, c'est-à-dire $m = 2$.

**Prolongement par continuité.** Si $f$ n'est pas définie en $a$ mais que $\displaystyle \lim_{x \to a} f(x) = \ell$ (un réel), on peut définir une nouvelle fonction $g$ égale à $f$ partout et telle que $g(a) = \ell$. Cette fonction $g$ est continue en $a$ : c'est le **prolongement par continuité** de $f$ en $a$.

> **Exemple.** $f(x) = \dfrac{x^2 - 1}{x - 1}$ n'est pas définie en $1$, mais $\displaystyle \lim_{x \to 1} f(x) = \lim_{x \to 1} (x + 1) = 2$. On prolonge $f$ par continuité en posant $g(1) = 2$.

---

## 8. Théorème des valeurs intermédiaires

**Théorème (admis).** Si $f$ est continue sur $[a\,;b]$, alors pour tout réel $k$ compris entre $f(a)$ et $f(b)$, l'équation $f(x) = k$ admet **au moins une** solution dans $[a\,;b]$.

Pour avoir **une seule** solution, il faut en plus que $f$ soit strictement monotone.

**Corollaire.** Si $f$ est continue et strictement monotone sur $[a\,;b]$, alors pour tout réel $k$ compris entre $f(a)$ et $f(b)$, l'équation $f(x) = k$ admet **une unique** solution dans $[a\,;b]$.

Cas le plus fréquent au bac : si de plus $f(a) \times f(b) < 0$, l'équation $f(x) = 0$ admet une unique solution dans $]a\,;b[$.

**Image d'un intervalle.** Si $f$ est continue et strictement croissante sur $[a\,;b]$, alors $f([a\,;b]) = [f(a)\,;f(b)]$. Si elle est strictement décroissante, $f([a\,;b]) = [f(b)\,;f(a)]$. Sur un intervalle ouvert ou non borné, on remplace les valeurs par les limites aux bornes.

> **Exemple.** Montrons que l'équation $x^3 + x - 1 = 0$ a une unique solution $\alpha$ dans $[0\,;1]$, puis encadrons-la.
> - $f(x) = x^3 + x - 1$ est continue sur $[0\,;1]$ (c'est un polynôme).
> - $f'(x) = 3x^2 + 1 > 0$, donc $f$ est strictement croissante.
> - $f(0) = -1 < 0$ et $f(1) = 1 > 0$.
>
> D'après le corollaire, l'équation a une unique solution $\alpha$ dans $]0\,;1[$.
>
> Encadrement : $f(0{,}6) = -0{,}184 < 0$ et $f(0{,}7) = 0{,}043 > 0$, donc $0{,}6 < \alpha < 0{,}7$.

---

## 9. Bijection et fonction réciproque

**Théorème.** Si $f$ est continue et strictement monotone sur un intervalle $I$, alors $f$ réalise une **bijection** de $I$ sur l'intervalle $J = f(I)$ : chaque réel $y$ de $J$ a exactement un antécédent $x$ dans $I$.

On peut alors définir la **fonction réciproque** $f^{-1}$, de $J$ dans $I$ :
$$
y = f(x) \iff x = f^{-1}(y) \qquad \text{pour } x \in I \text{ et } y \in J
$$

**Propriétés de $f^{-1}$.**
- $f^{-1}$ est continue sur $J$ ;
- $f^{-1}$ a le même sens de variation que $f$ ;
- dans un repère orthonormé, les courbes de $f$ et de $f^{-1}$ sont symétriques par rapport à la droite d'équation $y = x$.

> **Exemple.** $f(x) = x^2$ est continue et strictement croissante sur $I = [0\,;+\infty[$, et $f(I) = [0\,;+\infty[$. C'est donc une bijection de $[0\,;+\infty[$ sur $[0\,;+\infty[$, et sa réciproque est $f^{-1}(x) = \sqrt{x}$.

La dérivée d'une fonction réciproque est traitée dans le chapitre « Dérivation et primitives ».

---

## À retenir

- Devant une forme indéterminée, on **transforme l'écriture** : terme de plus haut degré, factorisation, quantité conjuguée.
- Pour une limite en « $\dfrac{a}{0}$ », on étudie le **signe du dénominateur** à gauche et à droite.
- Avec $\sin$ ou $\cos$ en $\pm\infty$, on pense aux **théorèmes de comparaison**.
- Asymptote oblique : on montre que $f(x) - (ax + b)$ tend vers $0$, et son signe donne la position.
- Unique solution de $f(x) = k$ : **continue + strictement monotone + $k$ entre les images**.
- Continue + strictement monotone sur un intervalle : **bijection**, et la réciproque a le même sens de variation.

---

## Exercices d'application

**Exercice 1.** Calculer les limites suivantes.
1. $\displaystyle \lim_{x \to -\infty} \frac{2x^3 - x}{x^2 + 1}$
2. $\displaystyle \lim_{x \to 3} \frac{x^2 - 9}{x^2 - 3x}$
3. $\displaystyle \lim_{x \to +\infty} \left(\sqrt{x + 2} - \sqrt{x}\right)$

**Indices.**

- Remplace d'abord $x$ par sa limite. Si tu tombes sur une forme indéterminée, c'est elle qui te dit quelle méthode choisir.
- 1) En l'infini, garde seulement les termes de plus haut degré en haut et en bas. 2) Le numérateur et le dénominateur s'annulent en $3$ : mets $x - 3$ en facteur. 3) Multiplie et divise par $\sqrt{x + 2} + \sqrt{x}$.

**Exercice 2.** Soit $f(x) = \dfrac{2x^2 - 3x}{x + 1}$.
1. Déterminer les réels $a$, $b$ et $c$ tels que $f(x) = ax + b + \dfrac{c}{x + 1}$.
2. En déduire que $\mathcal{C}_f$ admet une asymptote oblique et préciser la position de la courbe par rapport à elle.

**Indices.**

- 1) Mets $ax + b + \dfrac{c}{x + 1}$ au même dénominateur, puis compare les coefficients du numérateur avec ceux de $2x^2 - 3x$. Tu peux aussi faire la division de $2x^2 - 3x$ par $x + 1$.
- 2) L'asymptote oblique est la droite $y = ax + b$. Pour la position, regarde le signe de $f(x) - (ax + b)$ selon que $x$ est plus grand ou plus petit que $-1$.

**Exercice 3.** Montrer que l'équation $x^3 - 3x + 1 = 0$ admet une unique solution $\beta$ dans $[0\,;1]$, et en donner un encadrement d'amplitude $0{,}1$.

**Indices.**

- Pense au théorème des valeurs intermédiaires pour l'existence, et à la stricte monotonie pour l'unicité.
- Pose $f(x) = x^3 - 3x + 1$. Étudie le signe de $f'(x)$ sur $[0\,;1]$, puis calcule $f(0)$ et $f(1)$.
- Pour l'encadrement, calcule $f(0{,}1)$, $f(0{,}2)$, $f(0{,}3)$… jusqu'à ce que le signe change.

### Corrigés

**Exercice 1.**
1. Quotient des termes de plus haut degré : $\dfrac{2x^3}{x^2} = 2x$, qui tend vers $-\infty$. La limite vaut $-\infty$.
2. Forme $\dfrac{0}{0}$. On factorise : $\dfrac{(x - 3)(x + 3)}{x(x - 3)} = \dfrac{x + 3}{x}$, qui tend vers $\dfrac{6}{3} = 2$.
3. Forme $+\infty - \infty$. Avec la quantité conjuguée : $\sqrt{x + 2} - \sqrt{x} = \dfrac{2}{\sqrt{x + 2} + \sqrt{x}}$, qui tend vers $0$.

**Exercice 2.**
1. $\dfrac{2x^2 - 3x}{x + 1} = 2x - 5 + \dfrac{5}{x + 1}$. Vérification : $(2x - 5)(x + 1) + 5 = 2x^2 - 3x - 5 + 5 = 2x^2 - 3x$. Donc $a = 2$, $b = -5$, $c = 5$.
2. $f(x) - (2x - 5) = \dfrac{5}{x + 1}$ tend vers $0$ en $\pm\infty$ : la droite $y = 2x - 5$ est asymptote oblique. Pour $x > -1$, $\dfrac{5}{x + 1} > 0$ et la courbe est au-dessus. Pour $x < -1$, elle est en dessous.

**Exercice 3.** Soit $f(x) = x^3 - 3x + 1$, continue sur $[0\,;1]$. On a $f'(x) = 3x^2 - 3 = 3(x - 1)(x + 1)$, qui est strictement négatif sur $[0\,;1[$ : $f$ est strictement décroissante sur $[0\,;1]$. Comme $f(0) = 1 > 0$ et $f(1) = -1 < 0$, l'équation a une unique solution $\beta$ dans $]0\,;1[$. Enfin, $f(0{,}3) = 0{,}127 > 0$ et $f(0{,}4) = -0{,}136 < 0$, donc $0{,}3 < \beta < 0{,}4$.
