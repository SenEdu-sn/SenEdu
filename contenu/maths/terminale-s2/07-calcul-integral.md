---
titre: Calcul intégral
slug: ts2-maths-calcul-integral-cours
genre: fiche_cours
acces: gratuit
statut: publiee
mode: generee_ia_relue
niveau: terminale
serie: s2
matiere: maths
chapitre: calcul-integral
duree_minutes: 30
validateur: Omar Nguer
valide_le: 2026-12-25
sources: Programme officiel de mathématiques, Terminales S2 et S4 (2006)
---

# Calcul intégral

L'intégrale permet de calculer des aires et des volumes à partir des primitives vues au chapitre « Dérivation et primitives ». Au bac, la dernière partie du problème demande souvent l'aire d'un domaine délimité par la courbe, parfois à l'aide d'une intégration par parties.

**À la fin du chapitre, tu dois savoir :**

- calculer une intégrale à l'aide d'une primitive ;
- utiliser la linéarité, la relation de Chasles et les propriétés liées à l'ordre ;
- encadrer une intégrale avec l'inégalité de la moyenne ;
- faire une intégration par parties ;
- calculer une aire en unités d'aire, puis en $\text{cm}^2$ ;
- calculer un volume, en particulier celui d'un solide de révolution.

---

## 1. Intégrale d'une fonction continue

**Définition.** Soit $f$ une fonction continue sur un intervalle $I$, $a$ et $b$ deux réels de $I$, et $F$ une primitive de $f$ sur $I$. L'**intégrale de $a$ à $b$** de $f$ est le réel :
$$
\int_a^b f(x)\,dx = F(b) - F(a) = \Big[F(x)\Big]_a^b
$$

Ce nombre ne dépend pas de la primitive choisie, car deux primitives diffèrent d'une constante, qui s'élimine dans la différence. La lettre $x$ est « muette » : $\displaystyle \int_a^b f(x)\,dx = \int_a^b f(t)\,dt$.

**Premières propriétés :** $\displaystyle \int_a^a f(x)\,dx = 0$ et $\displaystyle \int_b^a f(x)\,dx = -\int_a^b f(x)\,dx$.

**Interprétation graphique.** Si $f$ est continue et **positive** sur $[a\,;b]$ (avec $a \leq b$), l'intégrale $\displaystyle \int_a^b f(x)\,dx$ est l'aire, en unités d'aire, du domaine compris entre la courbe, l'axe des abscisses et les droites $x = a$ et $x = b$.

**Une primitive particulière.** La fonction $x \mapsto \displaystyle \int_a^x f(t)\,dt$ est la primitive de $f$ sur $I$ qui s'annule en $a$.

> **Exemple 1.** $\displaystyle \int_0^2 (3x^2 - 2x)\,dx = \Big[x^3 - x^2\Big]_0^2 = (8 - 4) - 0 = 4$.
>
> **Exemple 2.** $\displaystyle \int_1^e \frac{1}{x}\,dx = \Big[\ln x\Big]_1^e = \ln e - \ln 1 = 1$.

---

## 2. Linéarité et relation de Chasles

Pour $f$ et $g$ continues sur $I$, $a$, $b$, $c$ dans $I$, et $\alpha$, $\beta$ réels :

**Linéarité :**
$$
\int_a^b \big(\alpha f(x) + \beta g(x)\big)\,dx = \alpha\int_a^b f(x)\,dx + \beta\int_a^b g(x)\,dx
$$

**Relation de Chasles :**
$$
\int_a^c f(x)\,dx = \int_a^b f(x)\,dx + \int_b^c f(x)\,dx
$$

La relation de Chasles sert à découper une intégrale, par exemple quand la fonction change d'expression (valeur absolue, fonction définie par morceaux).

> **Exemple 1.** $\displaystyle \int_0^{\pi} (2\sin x + 1)\,dx = 2\Big[-\cos x\Big]_0^{\pi} + \Big[x\Big]_0^{\pi} = 2(1 + 1) + \pi = 4 + \pi$.
>
> **Exemple 2.** Comme $|x| = -x$ sur $[-1\,;0]$ et $|x| = x$ sur $[0\,;2]$ :
> $$
> \int_{-1}^{2} |x|\,dx = \int_{-1}^{0} (-x)\,dx + \int_0^2 x\,dx = \frac{1}{2} + 2 = \frac{5}{2}
> $$

---

## 3. Intégrale et ordre, inégalité de la moyenne

Dans cette partie, $a \leq b$.

**Positivité.** Si $f \geq 0$ sur $[a\,;b]$, alors $\displaystyle \int_a^b f(x)\,dx \geq 0$.

**Croissance.** Si $f \leq g$ sur $[a\,;b]$, alors $\displaystyle \int_a^b f(x)\,dx \leq \int_a^b g(x)\,dx$.

**Inégalité de la moyenne.** Si $m \leq f(x) \leq M$ pour tout $x$ de $[a\,;b]$, alors :
$$
m(b - a) \leq \int_a^b f(x)\,dx \leq M(b - a)
$$

Ces propriétés servent à **encadrer** une intégrale qu'on ne sait pas calculer, ou à étudier une suite d'intégrales.

Attention : si $a > b$, les inégalités changent de sens.

> **Exemple.** On ne sait pas calculer $I = \displaystyle \int_0^1 e^{-x^2}\,dx$, mais on peut l'encadrer. Pour $x \in [0\,;1]$, on a $-1 \leq -x^2 \leq 0$, donc $e^{-1} \leq e^{-x^2} \leq 1$ (l'exponentielle est croissante). L'inégalité de la moyenne donne :
> $$
> \frac{1}{e} \leq I \leq 1
> $$

---

## 4. Intégration par parties

**Théorème.** Soient $u$ et $v$ deux fonctions dérivables sur $[a\,;b]$, dont les dérivées $u'$ et $v'$ sont continues. Alors :
$$
\int_a^b u(x)\,v'(x)\,dx = \Big[u(x)\,v(x)\Big]_a^b - \int_a^b u'(x)\,v(x)\,dx
$$

*Pourquoi ?* $(uv)' = u'v + uv'$, donc $uv' = (uv)' - u'v$. On intègre de $a$ à $b$, et $uv$ est une primitive de $(uv)'$.

**Comment choisir $u$ et $v'$ ?** On choisit pour $u$ la fonction qui se simplifie en la dérivant (un polynôme, $\ln x$), et pour $v'$ une fonction dont on connaît une primitive ($e^x$, $\sin x$, $\cos x$, un polynôme). Avec $\ln x$, on prend toujours $u = \ln x$.

> **Exemple 1.** $I = \displaystyle \int_0^1 x\,e^x\,dx$. On pose $u(x) = x$ et $v'(x) = e^x$, donc $u'(x) = 1$ et $v(x) = e^x$ :
> $$
> I = \Big[x\,e^x\Big]_0^1 - \int_0^1 e^x\,dx = e - \Big[e^x\Big]_0^1 = e - (e - 1) = 1
> $$
>
> **Exemple 2.** $J = \displaystyle \int_1^e \ln x\,dx$. On pose $u(x) = \ln x$ et $v'(x) = 1$, donc $u'(x) = \dfrac{1}{x}$ et $v(x) = x$ :
> $$
> J = \Big[x\ln x\Big]_1^e - \int_1^e \frac{1}{x} \times x\,dx = e - \Big[x\Big]_1^e = e - (e - 1) = 1
> $$

---

## 5. Calcul d'aires

Dans un repère orthogonal, l'**unité d'aire** (u.a.) est l'aire du rectangle construit sur les vecteurs unités. Si l'unité graphique est de $2$ cm sur chaque axe, alors $1 \text{ u.a.} = 2 \times 2 = 4\ \text{cm}^2$.

Pour $a \leq b$ et $f$, $g$ continues sur $[a\,;b]$ :
- si $f \geq 0$ sur $[a\,;b]$, l'aire entre la courbe et l'axe des abscisses est $\displaystyle \int_a^b f(x)\,dx$ ;
- si $f \leq 0$ sur $[a\,;b]$, cette aire est $\displaystyle -\int_a^b f(x)\,dx$ ;
- si $f \geq g$ sur $[a\,;b]$, l'aire entre les deux courbes est $\displaystyle \int_a^b \big(f(x) - g(x)\big)\,dx$.

Si $f$ change de signe, on découpe l'intervalle avec la relation de Chasles. **Une aire est toujours positive** : si tu trouves un résultat négatif, c'est que tu as mal étudié le signe.

> **Exemple 1.** Sur $[0\,;1]$, on a $x \geq x^2$. L'aire entre la droite $y = x$ et la parabole $y = x^2$ est :
> $$
> \int_0^1 (x - x^2)\,dx = \left[\frac{x^2}{2} - \frac{x^3}{3}\right]_0^1 = \frac{1}{2} - \frac{1}{3} = \frac{1}{6}\ \text{u.a.}
> $$
>
> **Exemple 2 (aire entre la courbe et son asymptote).** Soit $f(x) = x + 1 + \dfrac{2}{x - 1}$, dont la courbe a pour asymptote oblique la droite $y = x + 1$. Sur $[2\,;3]$, $f(x) - (x + 1) = \dfrac{2}{x - 1} > 0$, donc l'aire entre la courbe, l'asymptote et les droites $x = 2$ et $x = 3$ est :
> $$
> \int_2^3 \frac{2}{x - 1}\,dx = \Big[2\ln(x - 1)\Big]_2^3 = 2\ln 2\ \text{u.a.}
> $$
> Avec une unité graphique de $2$ cm, cela fait $2\ln 2 \times 4 = 8\ln 2 \approx 5{,}55\ \text{cm}^2$.

---

## 6. Calcul de volumes

**Cas général.** On coupe un solide par des plans perpendiculaires à un axe, entre les cotes $a$ et $b$. Si la section à la cote $z$ a pour aire $S(z)$, avec $S$ continue, le volume du solide est :
$$
V = \int_a^b S(z)\,dz
$$

**Solide de révolution.** Si on fait tourner autour de l'axe des abscisses la courbe d'une fonction $f$ continue sur $[a\,;b]$, chaque section est un disque de rayon $|f(x)|$, donc d'aire $\pi f(x)^2$. Le volume obtenu est :
$$
V = \pi\int_a^b f(x)^2\,dx \quad \text{(en unités de volume)}
$$

> **Exemple 1 (la boule).** La boule de rayon $R$ s'obtient en faisant tourner $f(x) = \sqrt{R^2 - x^2}$ sur $[-R\,;R]$ :
> $$
> V = \pi\int_{-R}^{R} (R^2 - x^2)\,dx = \pi\left[R^2 x - \frac{x^3}{3}\right]_{-R}^{R} = \pi\left(2R^3 - \frac{2R^3}{3}\right) = \frac{4}{3}\pi R^3
> $$
>
> **Exemple 2 (le cône).** Un cône de hauteur $h$ et de rayon de base $r$, de sommet à la cote $0$, a une section de rayon $\dfrac{rz}{h}$ à la cote $z$. Donc $S(z) = \pi\dfrac{r^2 z^2}{h^2}$ et :
> $$
> V = \int_0^h \pi\frac{r^2 z^2}{h^2}\,dz = \pi\frac{r^2}{h^2} \times \frac{h^3}{3} = \frac{1}{3}\pi r^2 h
> $$

---

## À retenir

- $\displaystyle \int_a^b f(x)\,dx = F(b) - F(a)$, où $F$ est une primitive de $f$.
- Linéarité et relation de Chasles pour découper ou regrouper.
- Si $a \leq b$ : $f \leq g$ donne $\int_a^b f \leq \int_a^b g$, et $m \leq f \leq M$ donne $m(b - a) \leq \int_a^b f \leq M(b - a)$.
- Intégration par parties : $\displaystyle \int_a^b uv' = \Big[uv\Big]_a^b - \int_a^b u'v$, avec $u = \ln x$ ou $u$ = polynôme.
- Aire entre deux courbes : $\displaystyle \int_a^b (f - g)$ avec $f \geq g$. Une aire est toujours positive ; on la convertit en $\text{cm}^2$ avec l'unité graphique.
- Volume de révolution : $V = \pi\displaystyle \int_a^b f(x)^2\,dx$.

---

## Exercices d'application

**Exercice 1.** Calculer les intégrales suivantes.
1. $A = \displaystyle \int_1^2 \left(2x - \frac{1}{x^2}\right)dx$
2. $B = \displaystyle \int_0^{\ln 2} e^{2x}\,dx$
3. $C = \displaystyle \int_0^1 \frac{x}{x^2 + 1}\,dx$

**Indices.**

- Cherche une primitive $F$, puis calcule $F(b) - F(a)$.
- 1) Une primitive de $-\dfrac{1}{x^2}$ est $\dfrac{1}{x}$. 2) Une primitive de $e^{2x}$ est $\dfrac{1}{2}e^{2x}$, et $e^{2\ln 2} = 4$. 3) Au numérateur, tu as presque la dérivée de $x^2 + 1$ : il manque un facteur $2$.

**Exercice 2.** À l'aide d'une intégration par parties, calculer :
1. $I = \displaystyle \int_0^{\pi} x\cos x\,dx$
2. $J = \displaystyle \int_1^e x\ln x\,dx$

**Indices.**

- Formule : $\displaystyle \int_a^b u\,v' = \big[uv\big]_a^b - \int_a^b u'v$. Choisis pour $u$ la fonction qui devient plus simple quand on la dérive.
- 1) Prends $u = x$ et $v' = \cos x$. 2) Prends $u = \ln x$ et $v' = x$ : on ne connaît pas de primitive immédiate de $\ln x$.

**Exercice 3.** Le plan est muni d'un repère orthonormé d'unité graphique $2$ cm. Calculer, en $\text{cm}^2$, l'aire du domaine compris entre la courbe de $x \mapsto e^x$, la droite $y = x + 1$ et les droites $x = 0$ et $x = 1$.

**Indices.**

- L'aire entre deux courbes est l'intégrale de « celle du dessus moins celle du dessous ». Commence par savoir laquelle est au-dessus.
- On sait que $e^x \geq x + 1$. Calcule l'intégrale en unités d'aire, puis convertis : une unité d'aire est un carré de $2$ cm de côté.

**Exercice 4.** Sans calculer l'intégrale, montrer que $\dfrac{1}{2} \leq \displaystyle \int_0^1 \frac{1}{1 + x^2}\,dx \leq 1$.

**Indices.**

- Pense à l'inégalité de la moyenne : si $m \leq f(x) \leq M$ sur $[a\,;b]$, alors $m(b - a) \leq \displaystyle \int_a^b f \leq M(b - a)$.
- Pars de $0 \leq x \leq 1$ et construis étape par étape un encadrement de $x^2$, puis de $1 + x^2$, puis de son inverse.

**Exercice 5.** Calculer le volume du solide obtenu en faisant tourner autour de l'axe des abscisses la courbe de $f(x) = \dfrac{1}{x}$ sur $[1\,;2]$.

**Indices.**

- Le volume de révolution autour de l'axe des abscisses est $V = \pi\displaystyle \int_a^b f(x)^2\,dx$.
- Ici $f(x)^2 = \dfrac{1}{x^2}$, dont une primitive est $-\dfrac{1}{x}$.

### Corrigés

**Exercice 1.**
1. $A = \left[x^2 + \dfrac{1}{x}\right]_1^2 = \left(4 + \dfrac{1}{2}\right) - (1 + 1) = \dfrac{5}{2}$.
2. $B = \left[\dfrac{e^{2x}}{2}\right]_0^{\ln 2} = \dfrac{e^{2\ln 2} - 1}{2} = \dfrac{4 - 1}{2} = \dfrac{3}{2}$.
3. Avec $u = x^2 + 1$ : $C = \left[\dfrac{1}{2}\ln(x^2 + 1)\right]_0^1 = \dfrac{1}{2}\ln 2$.

**Exercice 2.**
1. $u = x$, $v' = \cos x$, donc $u' = 1$ et $v = \sin x$ : $I = \Big[x\sin x\Big]_0^{\pi} - \displaystyle \int_0^{\pi} \sin x\,dx = 0 - \Big[-\cos x\Big]_0^{\pi} = -2$.
2. $u = \ln x$, $v' = x$, donc $u' = \dfrac{1}{x}$ et $v = \dfrac{x^2}{2}$ : $J = \left[\dfrac{x^2}{2}\ln x\right]_1^e - \displaystyle \int_1^e \frac{x}{2}\,dx = \dfrac{e^2}{2} - \left[\dfrac{x^2}{4}\right]_1^e = \dfrac{e^2}{2} - \dfrac{e^2 - 1}{4} = \dfrac{e^2 + 1}{4}$.

**Exercice 3.** On sait que $e^x \geq x + 1$ pour tout réel $x$. L'aire vaut :
$$
\int_0^1 \left(e^x - x - 1\right)dx = \left[e^x - \frac{x^2}{2} - x\right]_0^1 = \left(e - \frac{3}{2}\right) - 1 = e - \frac{5}{2}\ \text{u.a.}
$$
Avec $1 \text{ u.a.} = 4\ \text{cm}^2$ : l'aire vaut $4e - 10 \approx 0{,}87\ \text{cm}^2$.

**Exercice 4.** Pour $x \in [0\,;1]$, $1 \leq 1 + x^2 \leq 2$, donc $\dfrac{1}{2} \leq \dfrac{1}{1 + x^2} \leq 1$. L'inégalité de la moyenne, sur un intervalle de longueur $1$, donne l'encadrement demandé.

**Exercice 5.** $V = \pi\displaystyle \int_1^2 \frac{1}{x^2}\,dx = \pi\left[-\frac{1}{x}\right]_1^2 = \pi\left(-\frac{1}{2} + 1\right) = \frac{\pi}{2}$ unités de volume.
