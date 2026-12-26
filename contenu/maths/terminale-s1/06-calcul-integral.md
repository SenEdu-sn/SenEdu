---
titre: Calcul intégral
slug: ts1-maths-calcul-integral-cours
genre: fiche_cours
acces: gratuit
statut: publiee
mode: generee_ia_relue
niveau: terminale
serie: s1
matiere: maths
chapitre: calcul-integral
duree_minutes: 60
validateur: Omar Nguer
valide_le: 2026-12-26
sources: Programme officiel de mathématiques, Terminales S1 et S3 (2006), publié par l'Office du Bac
---

# Calcul intégral

L'intégrale permet de calculer des aires, des volumes et des grandeurs physiques. En S1, on l'utilise aussi pour définir de nouvelles fonctions, étudier des **suites d'intégrales** et obtenir des valeurs approchées quand on ne connaît pas de primitive.

**À la fin du chapitre, tu dois savoir :**

- calculer une intégrale à l'aide d'une primitive, d'une intégration par parties ou d'un changement de variable affine ;
- encadrer une intégrale et calculer une valeur moyenne ;
- étudier une fonction définie par une intégrale ;
- étudier une suite d'intégrales ;
- calculer une aire, un volume, la position d'un centre d'inertie ;
- donner une valeur approchée par la méthode des rectangles ou des trapèzes.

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

**Valeur moyenne.** Pour $a < b$, la **valeur moyenne** de $f$ sur $[a\,;b]$ est $\mu = \dfrac{1}{b - a}\displaystyle \int_a^b f(x)\,dx$. Si $f$ est continue, il existe au moins un réel $c$ de $[a\,;b]$ tel que $f(c) = \mu$.

> **Exemple.** La valeur moyenne de $\sin$ sur $[0\,;\pi]$ est $\dfrac{1}{\pi}\Big[-\cos x\Big]_0^\pi = \dfrac{2}{\pi} \approx 0{,}64$.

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

## 5. Changement de variable affine

**Propriété.** Soit $f$ continue, $\alpha \neq 0$ et $\beta$ réels. En posant $t = \alpha x + \beta$, on a $dt = \alpha\,dx$ et :
$$
\int_a^b f(\alpha x + \beta)\,dx = \frac{1}{\alpha}\int_{\alpha a + \beta}^{\alpha b + \beta} f(t)\,dt
$$

**Méthode.** On change **trois choses** : l'expression, le « $dx$ » **et les bornes**.

**Conséquences utiles.**
- Si $f$ est **paire** : $\displaystyle \int_{-a}^{a} f(x)\,dx = 2\int_0^a f(x)\,dx$. Si $f$ est **impaire** : $\displaystyle \int_{-a}^{a} f(x)\,dx = 0$.
- Si $f$ est **périodique** de période $T$ : $\displaystyle \int_a^{a + T} f(x)\,dx = \int_0^T f(x)\,dx$.

> **Exemple.** Calculons $\displaystyle \int_1^2 x(x - 1)^4\,dx$. On pose $t = x - 1$, donc $x = t + 1$, $dt = dx$. Quand $x$ va de $1$ à $2$, $t$ va de $0$ à $1$ :
> $$
> \int_1^2 x(x - 1)^4\,dx = \int_0^1 (t + 1)t^4\,dt = \left[\frac{t^6}{6} + \frac{t^5}{5}\right]_0^1 = \frac{11}{30}
> $$

---

## 6. Fonctions définies par une intégrale

Soit $f$ continue sur un intervalle $I$ et $a$ un réel de $I$. La fonction $F(x) = \displaystyle \int_a^x f(t)\,dt$ est la primitive de $f$ qui s'annule en $a$. On peut donc l'étudier **sans la calculer** : $F$ est dérivable et $F'(x) = f(x)$.

**Cas composé.** Si $u$ est dérivable à valeurs dans $I$, la fonction $G(x) = \displaystyle \int_a^{u(x)} f(t)\,dt = F(u(x))$ a pour dérivée $G'(x) = u'(x)\,f(u(x))$.

> **Exemple.** Soit $F(x) = \displaystyle \int_0^x e^{-t^2}\,dt$. On ne connaît pas d'expression simple de $F$, mais $F'(x) = e^{-x^2} > 0$ : $F$ est strictement croissante. De plus $F$ est impaire : en posant $t = -s$, $F(-x) = \displaystyle \int_0^{-x} e^{-t^2}\,dt = -\int_0^x e^{-s^2}\,ds = -F(x)$.

---

## 7. Calcul d'aires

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

## 8. Calcul de volumes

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

## 9. Centre d'inertie d'une plaque

Une plaque homogène occupe le domaine compris entre deux courbes. Pour une tranche fine à la cote $y$, de longueur $\ell(y)$, l'ordonnée du **centre d'inertie** $G$ est :
$$
y_G = \frac{1}{\mathcal{A}}\int_{a}^{b} y\,\ell(y)\,dy \qquad \text{où } \mathcal{A} = \int_a^b \ell(y)\,dy \text{ est l'aire de la plaque.}
$$
Si la plaque a un axe de symétrie, $G$ est sur cet axe.

> **Exemple.** Triangle de base $b$ (posée sur l'axe des abscisses) et de hauteur $h$ : $\ell(y) = b\left(1 - \dfrac{y}{h}\right)$, $\mathcal{A} = \dfrac{bh}{2}$ et $\displaystyle \int_0^h y\,b\left(1 - \frac{y}{h}\right)dy = b\left(\frac{h^2}{2} - \frac{h^2}{3}\right) = \frac{bh^2}{6}$. Donc $y_G = \dfrac{h}{3}$ : on retrouve la position du centre de gravité.

---

## 10. Valeurs approchées d'une intégrale

On partage $[a\,;b]$ en $n$ intervalles de même longueur $h = \dfrac{b - a}{n}$, avec $x_k = a + kh$.

**Méthode des rectangles.** On remplace l'aire sous la courbe par une somme d'aires de rectangles :
$$
R_n = h\big(f(x_0) + f(x_1) + \dots + f(x_{n-1})\big) \qquad R_n' = h\big(f(x_1) + f(x_2) + \dots + f(x_n)\big)
$$
Si $f$ est **croissante**, $R_n \leq \displaystyle \int_a^b f(x)\,dx \leq R_n'$ (et l'inverse si elle est décroissante). L'écart $R_n' - R_n = h\big(f(b) - f(a)\big)$ tend vers $0$.

**Méthode des trapèzes.** On relie les points de la courbe par des segments :
$$
T_n = \frac{R_n + R_n'}{2} = h\left(\frac{f(x_0) + f(x_n)}{2} + f(x_1) + \dots + f(x_{n-1})\right)
$$

> **Exemple.** Pour $\displaystyle \int_1^2 \frac{dx}{x} = \ln 2$ avec $n = 2$ : $h = 0{,}5$ et $T_2 = 0{,}5\left(\dfrac{1 + 0{,}5}{2} + \dfrac{1}{1{,}5}\right) \approx 0{,}708$. La valeur exacte est $\ln 2 \approx 0{,}693$.

---

## À retenir

- $\displaystyle \int_a^b f(x)\,dx = F(b) - F(a)$, où $F$ est une primitive de $f$.
- Linéarité et relation de Chasles pour découper ou regrouper.
- Si $a \leq b$ : $f \leq g$ donne $\int_a^b f \leq \int_a^b g$, et $m \leq f \leq M$ donne $m(b - a) \leq \int_a^b f \leq M(b - a)$.
- Intégration par parties : $\displaystyle \int_a^b uv' = \Big[uv\Big]_a^b - \int_a^b u'v$, avec $u = \ln x$ ou $u$ = polynôme.
- Aire entre deux courbes : $\displaystyle \int_a^b (f - g)$ avec $f \geq g$. Une aire est toujours positive ; on la convertit en $\text{cm}^2$ avec l'unité graphique.
- Volume de révolution : $V = \pi\displaystyle \int_a^b f(x)^2\,dx$.
- Changement de variable affine : on change l'expression, $dx$ **et les bornes**.
- Paire : $\int_{-a}^{a} f = 2\int_0^a f$. Impaire : $\int_{-a}^{a} f = 0$.
- $F(x) = \displaystyle \int_a^x f(t)\,dt$ a pour dérivée $f(x)$ : on l'étudie sans la calculer.
- Valeur moyenne : $\dfrac{1}{b - a}\displaystyle \int_a^b f$. Trapèzes : $T_n = \dfrac{R_n + R_n'}{2}$.

---

## Exercices d'application

**Exercice 1.** À l'aide d'un changement de variable affine, calculer $I = \displaystyle \int_0^1 x\sqrt{2x + 1}\,dx$. Sans calcul, donner la valeur de $J = \displaystyle \int_{-1}^{1} \frac{x^3}{1 + x^4}\,dx$.

**Indices.**

- $I$ : pose $t = 2x + 1$. N'oublie pas d'exprimer $x$ et $dx$ avec $t$, et de changer les bornes.
- $I$ : écris $t\sqrt{t} = t^{3/2}$ et $\sqrt{t} = t^{1/2}$ pour trouver les primitives. $J$ : étudie la parité de la fonction.

**Exercice 2.** Calculer $I = \displaystyle \int_0^{\pi} e^x\sin x\,dx$ à l'aide de deux intégrations par parties.

**Indices.**

- Fais une première intégration par parties, avec par exemple $u = \sin x$ et $v' = e^x$. Tu obtiens une intégrale avec $\cos x$.
- Recommence avec le même choix pour $v'$ : tu retrouves $I$ dans le second membre. Il reste une équation d'inconnue $I$.

**Exercice 3.** Pour tout entier naturel $n$, on pose $I_n = \displaystyle \int_0^1 x^n e^x\,dx$.
1. Calculer $I_0$ et montrer que $I_{n+1} = e - (n + 1)I_n$. En déduire $I_1$ et $I_2$.
2. Montrer que $(I_n)$ est décroissante et que $\dfrac{1}{n + 1} \leq I_n \leq \dfrac{e}{n + 1}$.
3. En déduire les limites de $(I_n)$ et de $(nI_n)$.

**Indices.**

- 1) Fais une intégration par parties sur $I_{n+1}$ avec $u = x^{n+1}$ et $v' = e^x$.
- 2) Sur $[0\,;1]$, compare $x^{n+1}$ et $x^n$, puis encadre $e^x$. 3) Pour $nI_n$, utilise la relation de récurrence : que vaut $(n + 1)I_n$ ?

**Exercice 4.** Soit $F(x) = \displaystyle \int_0^x \frac{dt}{1 + t^2}$ sur $\mathbb{R}$.
1. Montrer que $F$ est impaire et étudier ses variations.
2. Pour $\theta \in \left]-\dfrac{\pi}{2}\,;\dfrac{\pi}{2}\right[$, on pose $\varphi(\theta) = F(\tan\theta)$. Calculer $\varphi'(\theta)$ et en déduire $\varphi(\theta)$.
3. En déduire la valeur exacte de $K = \displaystyle \int_0^1 \frac{dt}{1 + t^2}$.
4. Calculer une valeur approchée de $K$ par la méthode des trapèzes avec $n = 4$.

**Indices.**

- 1) Pour la parité, pose $t = -s$. 2) Utilise la dérivée d'une fonction composée et $\tan'\theta = 1 + \tan^2\theta$.
- 3) Pour quel angle $\theta$ a-t-on $\tan\theta = 1$ ? 4) Ici $h = 0{,}25$ : calcule $f$ en $0$ ; $0{,}25$ ; $0{,}5$ ; $0{,}75$ ; $1$.

**Exercice 5.** Dans un repère orthonormé, on considère la plaque homogène comprise entre la parabole d'équation $y = x^2$ et la droite d'équation $y = 1$.
1. Calculer son aire.
2. Déterminer les coordonnées de son centre d'inertie $G$.
3. Calculer le volume du solide obtenu en la faisant tourner autour de l'axe des ordonnées.

**Indices.**

- 1) La droite et la parabole se coupent en $x = -1$ et $x = 1$ : quelle courbe est au-dessus ? 2) Quel est l'axe de symétrie ? À la cote $y$, la tranche a pour longueur $\ell(y) = 2\sqrt{y}$.
- 3) À la cote $y$, la section du solide est un disque : quel est son rayon ? Utilise $V = \displaystyle \int_0^1 S(y)\,dy$.

### Corrigés

**Exercice 1.** $t = 2x + 1$, $x = \dfrac{t - 1}{2}$, $dx = \dfrac{dt}{2}$, et $t$ va de $1$ à $3$ :
$$
I = \frac{1}{4}\int_1^3 \left(t^{3/2} - t^{1/2}\right)dt = \frac{1}{4}\left[\frac{2}{5}t^{5/2} - \frac{2}{3}t^{3/2}\right]_1^3 = \frac{2\sqrt{3}}{5} + \frac{1}{15}
$$
La fonction $x \mapsto \dfrac{x^3}{1 + x^4}$ est impaire, donc $J = 0$.

**Exercice 2.** $I = \Big[e^x\sin x\Big]_0^\pi - \displaystyle \int_0^\pi e^x\cos x\,dx = -\int_0^\pi e^x\cos x\,dx$. Puis $\displaystyle \int_0^\pi e^x\cos x\,dx = \Big[e^x\cos x\Big]_0^\pi + \int_0^\pi e^x\sin x\,dx = -e^\pi - 1 + I$. Donc $I = e^\pi + 1 - I$, soit $I = \dfrac{e^\pi + 1}{2}$.

**Exercice 3.**
1. $I_0 = e - 1$. $I_{n+1} = \Big[x^{n+1}e^x\Big]_0^1 - (n + 1)\displaystyle \int_0^1 x^n e^x\,dx = e - (n + 1)I_n$. $I_1 = e - I_0 = 1$ et $I_2 = e - 2I_1 = e - 2$.
2. Sur $[0\,;1]$, $x^{n+1} \leq x^n$, donc $x^{n+1}e^x \leq x^n e^x$ et $I_{n+1} \leq I_n$. De plus $1 \leq e^x \leq e$, donc $x^n \leq x^n e^x \leq e\,x^n$ ; en intégrant, $\dfrac{1}{n + 1} \leq I_n \leq \dfrac{e}{n + 1}$.
3. D'après le théorème des gendarmes, $I_n \to 0$. De $I_{n+1} = e - (n + 1)I_n$, on tire $nI_n = e - I_{n+1} - I_n$, qui tend vers $e$.

**Exercice 4.**
1. $F(-x) = \displaystyle \int_0^{-x} \frac{dt}{1 + t^2} = -\int_0^x \frac{ds}{1 + s^2} = -F(x)$ avec $t = -s$ : $F$ est impaire. $F'(x) = \dfrac{1}{1 + x^2} > 0$ : $F$ est strictement croissante.
2. $\varphi'(\theta) = (1 + \tan^2\theta) \times \dfrac{1}{1 + \tan^2\theta} = 1$. Comme $\varphi(0) = F(0) = 0$, $\varphi(\theta) = \theta$.
3. $\tan\dfrac{\pi}{4} = 1$, donc $K = F(1) = \varphi\left(\dfrac{\pi}{4}\right) = \dfrac{\pi}{4}$.
4. Les deux bouts donnent $\dfrac{1 + 0{,}5}{2} = 0{,}75$. Les trois valeurs du milieu sont $\dfrac{1}{1{,}0625} \approx 0{,}9412$, $\dfrac{1}{1{,}25} = 0{,}8$ et $\dfrac{1}{1{,}5625} = 0{,}64$. Donc $T_4 \approx 0{,}25 \times 3{,}1312 \approx 0{,}783$. La valeur exacte est $\dfrac{\pi}{4} \approx 0{,}785$.

**Exercice 5.**
1. $\mathcal{A} = \displaystyle \int_{-1}^{1} (1 - x^2)\,dx = 2\left(1 - \frac{1}{3}\right) = \frac{4}{3}$ u.a.
2. L'axe des ordonnées est axe de symétrie, donc $x_G = 0$. $\displaystyle \int_0^1 y \times 2\sqrt{y}\,dy = 2\left[\frac{2}{5}y^{5/2}\right]_0^1 = \frac{4}{5}$, donc $y_G = \dfrac{4/5}{4/3} = \dfrac{3}{5}$. $G\left(0\,;\dfrac{3}{5}\right)$.
3. À la cote $y$, la section est un disque de rayon $\sqrt{y}$, d'aire $\pi y$. $V = \displaystyle \int_0^1 \pi y\,dy = \frac{\pi}{2}$ unités de volume.
