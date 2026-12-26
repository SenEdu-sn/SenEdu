---
titre: Limites et continuité
slug: ts1-maths-limites-continuite-cours
genre: fiche_cours
acces: gratuit
statut: publiee
mode: generee_ia_relue
niveau: terminale
serie: s1
matiere: maths
chapitre: limites-continuite
duree_minutes: 60
validateur: Omar Nguer
valide_le: 2026-12-26
sources: Programme officiel de mathématiques, Terminales S1 et S3 (2006), publié par l'Office du Bac
---

# Limites et continuité

Ce chapitre sert de base à toute l'analyse de Terminale S1 : étude de fonctions, asymptotes, existence de solutions, fonctions réciproques. En S1, on va plus loin qu'un simple calcul de limite : il faut savoir **justifier**, manier des fonctions données par une propriété et enchaîner plusieurs théorèmes.

**À la fin du chapitre, tu dois savoir :**

- calculer une limite et lever une forme indéterminée, y compris avec $\sin$ et $\cos$ ;
- utiliser les théorèmes de comparaison ;
- trouver les asymptotes et les branches infinies d'une courbe ;
- montrer qu'une fonction est continue, ou la prolonger par continuité ;
- utiliser le théorème des valeurs intermédiaires et déterminer l'image d'un intervalle ;
- justifier qu'une fonction admet une réciproque continue ;
- exploiter une équation fonctionnelle.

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

## 6. Limites trigonométriques en 0

Ces trois limites sont à connaître par cœur :
$$
\lim_{x \to 0} \frac{\sin x}{x} = 1 \qquad \lim_{x \to 0} \frac{\tan x}{x} = 1 \qquad \lim_{x \to 0} \frac{1 - \cos x}{x^2} = \frac{1}{2}
$$

*Pourquoi ?* La première est le nombre dérivé de $\sin$ en $0$, qui vaut $\cos 0 = 1$. La deuxième s'en déduit, car $\dfrac{\tan x}{x} = \dfrac{\sin x}{x} \times \dfrac{1}{\cos x}$. Pour la troisième, on écrit $1 - \cos x = 2\sin^2\dfrac{x}{2}$, donc :
$$
\frac{1 - \cos x}{x^2} = \frac{1}{2}\left(\frac{\sin\frac{x}{2}}{\frac{x}{2}}\right)^2
$$

**Méthode.** On fait apparaître la forme $\dfrac{\sin X}{X}$, avec $X$ qui tend vers $0$.

> **Exemple.** $\displaystyle \lim_{x \to 0} \frac{\sin 5x}{\sin 2x} = \lim_{x \to 0} \left(\frac{\sin 5x}{5x} \times \frac{2x}{\sin 2x} \times \frac{5}{2}\right) = \frac{5}{2}$.

---

## 7. Asymptotes et branches infinies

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

## 8. Continuité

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

## 9. Théorème des valeurs intermédiaires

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

## 10. Bijection et fonction réciproque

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

La dérivée d'une fonction réciproque est traitée dans le chapitre « Dérivation, accroissements finis et primitives ».

---

## 11. Équations fonctionnelles

Une **équation fonctionnelle** est une relation que vérifie une fonction inconnue $f$, par exemple $f(x + y) = f(x) + f(y)$ pour tous réels $x$ et $y$. On cherche les propriétés de $f$, puis $f$ elle-même.

**Méthode :**
1. remplacer $x$ et $y$ par des **valeurs particulières** ($0$, $1$, $y = -x$, $y = x$…) pour trouver $f(0)$, la parité, etc. ;
2. démontrer par récurrence ce que vaut $f(nx)$ ou $f\left(\dfrac{x}{2^n}\right)$ ;
3. utiliser la **continuité** (ou la dérivabilité) donnée par l'énoncé pour conclure.

> **Exemple.** Soit $f$ continue en $0$ telle que $f(2x) = f(x)$ pour tout réel $x$. Montrons que $f$ est constante.
> - En remplaçant $x$ par $\dfrac{x}{2}$ : $f(x) = f\left(\dfrac{x}{2}\right)$. Par récurrence, $f(x) = f\left(\dfrac{x}{2^n}\right)$ pour tout entier $n$.
> - Quand $n \to +\infty$, $\dfrac{x}{2^n} \to 0$. Comme $f$ est continue en $0$, $f\left(\dfrac{x}{2^n}\right) \to f(0)$.
> - Or cette suite est constante, égale à $f(x)$. Donc $f(x) = f(0)$ pour tout réel $x$.

---

## À retenir

- Devant une forme indéterminée, on **transforme l'écriture** : terme de plus haut degré, factorisation, quantité conjuguée.
- Pour une limite en « $\dfrac{a}{0}$ », on étudie le **signe du dénominateur** à gauche et à droite.
- Avec $\sin$ ou $\cos$ en $\pm\infty$, on pense aux **théorèmes de comparaison**.
- Asymptote oblique : on montre que $f(x) - (ax + b)$ tend vers $0$, et son signe donne la position.
- Unique solution de $f(x) = k$ : **continue + strictement monotone + $k$ entre les images**.
- Continue + strictement monotone sur un intervalle : **bijection**, et la réciproque a le même sens de variation.
- En $0$ : $\dfrac{\sin x}{x} \to 1$, $\dfrac{\tan x}{x} \to 1$ et $\dfrac{1 - \cos x}{x^2} \to \dfrac{1}{2}$.
- Équation fonctionnelle : **valeurs particulières**, puis récurrence, puis continuité.

---

## Exercices d'application

**Exercice 1.** Calculer les limites suivantes.
1. $\displaystyle \lim_{x \to 0} \frac{\sin 3x}{\sqrt{1 + x} - 1}$
2. $\displaystyle \lim_{x \to +\infty} \left(\sqrt{x^2 + 3x} - x\right)$
3. $\displaystyle \lim_{x \to 0} \frac{1 - \cos x}{x\sin x}$

**Indices.**

- Chaque limite est une forme indéterminée. Pour 1) et 2), pense à la quantité conjuguée. Pour 3), fais apparaître les limites trigonométriques du cours.
- 1) Après la quantité conjuguée, il reste $\dfrac{\sin 3x}{x}$ à traiter. 2) Au dénominateur, mets $x$ en facteur dans la racine. 3) Divise le numérateur et le dénominateur par $x^2$.

**Exercice 2.** Soit $f(x) = \sqrt{x^2 + 2x + 5}$.
1. Montrer que $f$ est définie sur $\mathbb{R}$.
2. Montrer que la droite d'équation $y = x + 1$ est asymptote à $\mathcal{C}_f$ en $+\infty$. Que se passe-t-il en $-\infty$ ?
3. Préciser la position de $\mathcal{C}_f$ par rapport à ses asymptotes.

**Indices.**

- Mets le trinôme sous forme canonique : $x^2 + 2x + 5 = (x + 1)^2 + \dots$ Tout l'exercice en découle.
- 2) Calcule $f(x) - (x + 1)$ avec la quantité conjuguée. En $-\infty$, essaie avec $-(x + 1)$. 3) Compare $\sqrt{(x + 1)^2 + 4}$ avec $\sqrt{(x + 1)^2} = |x + 1|$.

**Exercice 3.** On note $E(t)$ la partie entière de $t$, c'est-à-dire l'unique entier tel que $E(t) \leq t < E(t) + 1$. Soit $f(x) = x\,E\left(\dfrac{1}{x}\right)$ pour $x \neq 0$. Montrer que $f$ est prolongeable par continuité en $0$.

**Indices.**

- On ne connaît pas $E\left(\dfrac{1}{x}\right)$, mais on peut l'encadrer : $t - 1 < E(t) \leq t$.
- Prends $t = \dfrac{1}{x}$, puis multiplie par $x$. Attention au signe de $x$ : traite séparément $x > 0$ et $x < 0$, puis utilise le théorème des gendarmes.

**Exercice 4.**
1. Soit $f$ une fonction continue de $[0\,;1]$ dans $[0\,;1]$. Montrer que l'équation $f(x) = x$ a au moins une solution.
2. Montrer que l'équation $\cos x = x$ a une unique solution $\alpha$ dans $[0\,;1]$, et en donner un encadrement d'amplitude $0{,}1$.

**Indices.**

- 1) Pose $g(x) = f(x) - x$. Quel est le signe de $g(0)$ ? Celui de $g(1)$ ?
- 2) L'existence vient de la question 1. Pour l'unicité, étudie le sens de variation de $g(x) = \cos x - x$.

**Exercice 5.** Soit $f$ une fonction définie sur $\mathbb{R}$, continue en $0$, telle que $f(x + y) = f(x) + f(y)$ pour tous réels $x$ et $y$.
1. Calculer $f(0)$ et montrer que $f$ est impaire.
2. Montrer que $f$ est continue sur $\mathbb{R}$.
3. On pose $a = f(1)$. Montrer que $f(n) = an$ pour tout entier naturel $n$, puis que $f\left(\dfrac{p}{q}\right) = a\dfrac{p}{q}$ pour tous entiers naturels $p$ et $q$, avec $q \neq 0$.
4. On admet que tout réel est la limite d'une suite de nombres rationnels. En déduire $f(x)$ pour tout réel $x$.

**Indices.**

- 1) Prends $x = y = 0$, puis $y = -x$. 2) Écris $f(x_0 + h) = f(x_0) + f(h)$ et fais tendre $h$ vers $0$.
- 3) Raisonne par récurrence, puis calcule $f\left(q \times \dfrac{p}{q}\right)$ de deux façons. 4) Prends une suite de rationnels $(r_n)$ qui tend vers $x$ et utilise la continuité de $f$.

### Corrigés

**Exercice 1.**
1. $\dfrac{\sin 3x}{\sqrt{1 + x} - 1} = \dfrac{\sin 3x\,(\sqrt{1 + x} + 1)}{x} = 3 \times \dfrac{\sin 3x}{3x} \times (\sqrt{1 + x} + 1)$, qui tend vers $3 \times 1 \times 2 = 6$.
2. Pour $x > 0$, $\sqrt{x^2 + 3x} - x = \dfrac{3x}{\sqrt{x^2 + 3x} + x} = \dfrac{3}{\sqrt{1 + \frac{3}{x}} + 1}$, qui tend vers $\dfrac{3}{2}$.
3. $\dfrac{1 - \cos x}{x\sin x} = \dfrac{1 - \cos x}{x^2} \times \dfrac{x}{\sin x}$, qui tend vers $\dfrac{1}{2} \times 1 = \dfrac{1}{2}$.

**Exercice 2.**
1. $x^2 + 2x + 5 = (x + 1)^2 + 4 \geq 4 > 0$ : $f$ est définie sur $\mathbb{R}$.
2. $f(x) - (x + 1) = \dfrac{(x + 1)^2 + 4 - (x + 1)^2}{f(x) + x + 1} = \dfrac{4}{f(x) + x + 1}$. En $+\infty$, le dénominateur tend vers $+\infty$, donc la différence tend vers $0$ : $y = x + 1$ est asymptote. En $-\infty$, $f(x) + (x + 1) = \dfrac{4}{f(x) - (x + 1)}$ tend vers $0$ : la droite $y = -x - 1$ est asymptote.
3. Pour tout $x$, $f(x) = \sqrt{(x + 1)^2 + 4} > |x + 1|$. Donc $f(x) > x + 1$ et $f(x) > -x - 1$ : la courbe est au-dessus de ses deux asymptotes.

**Exercice 3.** Pour $x \neq 0$, $\dfrac{1}{x} - 1 < E\left(\dfrac{1}{x}\right) \leq \dfrac{1}{x}$.
- Si $x > 0$ : $1 - x < f(x) \leq 1$.
- Si $x < 0$ : $1 \leq f(x) < 1 - x$.

Quand $x \to 0$, $1 - x$ tend vers $1$. D'après le théorème des gendarmes, $f(x)$ tend vers $1$ des deux côtés. On prolonge $f$ par continuité en posant $f(0) = 1$.

**Exercice 4.**
1. $g(x) = f(x) - x$ est continue sur $[0\,;1]$. Comme $f(0) \geq 0$ et $f(1) \leq 1$, on a $g(0) \geq 0$ et $g(1) \leq 0$. D'après le théorème des valeurs intermédiaires, $g$ s'annule au moins une fois : il existe $c$ tel que $f(c) = c$.
2. $\cos$ est continue et, pour $x \in [0\,;1]$, $0 \leq \cos x \leq 1$ : la question 1 donne l'existence. De plus $g'(x) = -\sin x - 1 < 0$ sur $[0\,;1]$ : $g$ est strictement décroissante, donc la solution $\alpha$ est unique. $g(0{,}7) \approx 0{,}065 > 0$ et $g(0{,}8) \approx -0{,}103 < 0$, donc $0{,}7 < \alpha < 0{,}8$.

**Exercice 5.**
1. $x = y = 0$ donne $f(0) = 2f(0)$, donc $f(0) = 0$. Avec $y = -x$ : $0 = f(x) + f(-x)$, donc $f$ est impaire.
2. Soit $x_0$ un réel. $f(x_0 + h) = f(x_0) + f(h)$. Quand $h \to 0$, $f(h) \to f(0) = 0$, car $f$ est continue en $0$. Donc $f(x_0 + h) \to f(x_0)$ : $f$ est continue en $x_0$.
3. $f(0) = 0$, et si $f(n) = an$, alors $f(n + 1) = f(n) + f(1) = a(n + 1)$ : la formule est vraie pour tout $n$. De la même façon, $f(qx) = q\,f(x)$ pour tout réel $x$. Avec $x = \dfrac{p}{q}$ : $q\,f\left(\dfrac{p}{q}\right) = f(p) = ap$, donc $f\left(\dfrac{p}{q}\right) = a\dfrac{p}{q}$.
4. Soit $x$ un réel positif et $(r_n)$ une suite de rationnels positifs qui tend vers $x$. $f(r_n) = a\,r_n$ tend vers $ax$, et vers $f(x)$ par continuité. Donc $f(x) = ax$. Comme $f$ est impaire, c'est vrai aussi pour $x < 0$ : $f$ est l'application linéaire $x \mapsto ax$.
