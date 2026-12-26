---
titre: Suites numériques
slug: ts1-maths-suites-numeriques-cours
genre: fiche_cours
acces: gratuit
statut: publiee
mode: generee_ia_relue
niveau: terminale
serie: s1
matiere: maths
chapitre: suites-numeriques
duree_minutes: 55
validateur: Omar Nguer
valide_le: 2026-12-26
sources: Programme officiel de mathématiques, Terminales S1 et S3 (2006), publié par l'Office du Bac
---

# Suites numériques

Une suite est une liste de nombres indexée par les entiers. En S1, on étudie surtout les **suites récurrentes** $u_{n+1} = f(u_n)$ : sens de variation, convergence, limite, et **vitesse** à laquelle la suite s'approche de sa limite. Le raisonnement par récurrence et l'inégalité des accroissements finis sont les deux outils essentiels.

**À la fin du chapitre, tu dois savoir :**

- étudier le sens de variation d'une suite et montrer qu'elle est bornée ;
- faire une démonstration par récurrence ;
- calculer la limite d'une suite, avec les suites de référence et les comparaisons ;
- utiliser le théorème des suites monotones bornées ;
- étudier une suite récurrente $u_{n+1} = f(u_n)$ ;
- majorer $|u_n - \ell|$ et trouver un rang à partir duquel $u_n$ donne une valeur approchée de $\ell$ ;
- utiliser une suite auxiliaire.

---

## 1. Suites arithmétiques et géométriques

| | Arithmétique de raison $r$ | Géométrique de raison $q$ |
|---|---|---|
| Relation | $u_{n+1} = u_n + r$ | $u_{n+1} = q \times u_n$ |
| Terme général | $u_n = u_0 + nr = u_p + (n - p)r$ | $u_n = u_0 \times q^n = u_p \times q^{n - p}$ |
| Somme de termes consécutifs | $\text{(nombre de termes)} \times \dfrac{\text{premier} + \text{dernier}}{2}$ | $\text{premier} \times \dfrac{1 - q^{\text{nombre de termes}}}{1 - q}$ (si $q \neq 1$) |

En particulier, pour $q \neq 1$ : $1 + q + q^2 + \dots + q^n = \dfrac{1 - q^{n + 1}}{1 - q}$.

**Pour montrer qu'une suite est arithmétique**, on calcule $u_{n+1} - u_n$ et on montre que c'est une constante. **Pour montrer qu'elle est géométrique**, on montre que $u_{n+1} = q\,u_n$ pour une constante $q$.

> **Exemple.** La suite définie par $u_n = 3 \times 2^n$ est géométrique de raison $2$, car $u_{n+1} = 3 \times 2^{n+1} = 2 \times u_n$. La somme $u_0 + u_1 + \dots + u_5$ vaut $3 \times \dfrac{1 - 2^6}{1 - 2} = 3 \times 63 = 189$.

---

## 2. Sens de variation d'une suite

Une suite $(u_n)$ est **croissante** si $u_{n+1} \geq u_n$ pour tout $n$, **décroissante** si $u_{n+1} \leq u_n$ pour tout $n$. On dit « strictement » avec des inégalités strictes.

**Trois méthodes :**
1. **Étudier le signe de $u_{n+1} - u_n$.** C'est la méthode la plus générale.
2. **Si tous les termes sont strictement positifs**, comparer $\dfrac{u_{n+1}}{u_n}$ à $1$.
3. **Si $u_n = f(n)$**, où $f$ est une fonction monotone sur $[0\,;+\infty[$, la suite a le même sens de variation que $f$.

Pour une suite récurrente $u_{n+1} = f(u_n)$, on utilise plutôt un raisonnement par récurrence (parties 3 et 8).

> **Exemple.** Soit $u_n = \dfrac{n}{n + 1}$. Alors :
> $$
> u_{n+1} - u_n = \frac{n + 1}{n + 2} - \frac{n}{n + 1} = \frac{(n + 1)^2 - n(n + 2)}{(n + 1)(n + 2)} = \frac{1}{(n + 1)(n + 2)} > 0
> $$
> La suite est strictement croissante.

---

## 3. Raisonnement par récurrence

Pour démontrer qu'une propriété $P(n)$ est vraie pour tout entier $n \geq n_0$ :
1. **Initialisation :** on vérifie que $P(n_0)$ est vraie.
2. **Hérédité :** on suppose que $P(n)$ est vraie pour un entier $n \geq n_0$ quelconque (c'est l'**hypothèse de récurrence**), et on démontre que $P(n + 1)$ est vraie.
3. **Conclusion :** $P(n)$ est vraie pour tout $n \geq n_0$.

C'est comme une file de dominos : le premier tombe (initialisation), et chaque domino qui tombe fait tomber le suivant (hérédité).

> **Exemple.** Soit $(u_n)$ définie par $u_0 = 1$ et $u_{n+1} = \dfrac{1}{2}u_n + 1$. Montrons que pour tout $n$, $u_n = 2 - \left(\dfrac{1}{2}\right)^n$.
> - **Initialisation :** $2 - \left(\dfrac{1}{2}\right)^0 = 2 - 1 = 1 = u_0$.
> - **Hérédité :** supposons $u_n = 2 - \left(\dfrac{1}{2}\right)^n$. Alors :
> $$
> u_{n+1} = \frac{1}{2}\left[2 - \left(\frac{1}{2}\right)^n\right] + 1 = 1 - \left(\frac{1}{2}\right)^{n + 1} + 1 = 2 - \left(\frac{1}{2}\right)^{n + 1}
> $$
> - **Conclusion :** la formule est vraie pour tout entier $n$.

---

## 4. Suites majorées, minorées, bornées

- $(u_n)$ est **majorée** s'il existe un réel $M$ tel que $u_n \leq M$ pour tout $n$.
- $(u_n)$ est **minorée** s'il existe un réel $m$ tel que $u_n \geq m$ pour tout $n$.
- $(u_n)$ est **bornée** si elle est à la fois majorée et minorée.

Une suite croissante est minorée par son premier terme ; une suite décroissante est majorée par son premier terme.

> **Exemple.** La suite $u_n = \dfrac{n}{n + 1}$ vérifie $0 \leq u_n < 1$ pour tout $n$ : elle est bornée.

---

## 5. Limite d'une suite

- La suite $(u_n)$ **converge** vers un réel $\ell$ si les termes $u_n$ deviennent aussi proches de $\ell$ qu'on veut à partir d'un certain rang. On note $\displaystyle \lim_{n \to +\infty} u_n = \ell$.
- Sinon, la suite **diverge** : soit elle tend vers $+\infty$ ou $-\infty$, soit elle n'a pas de limite (par exemple $(-1)^n$).

**Outils de calcul :**
- les opérations sur les limites et les formes indéterminées sont les mêmes que pour les fonctions ;
- si $u_n = f(n)$ et $\displaystyle \lim_{x \to +\infty} f(x) = \ell$, alors $\displaystyle \lim_{n \to +\infty} u_n = \ell$ ;
- les théorèmes de comparaison et le théorème des gendarmes s'appliquent aussi aux suites.

**Limite de $q^n$ (suite géométrique) :**

| Valeur de $q$ | $q > 1$ | $q = 1$ | $-1 < q < 1$ | $q \leq -1$ |
|---|---|---|---|---|
| $\displaystyle \lim_{n \to +\infty} q^n$ | $+\infty$ | $1$ | $0$ | pas de limite |

> **Exemple.** $\displaystyle \lim_{n \to +\infty} \left[5 - 3\left(\frac{2}{3}\right)^n\right] = 5$, car $-1 < \dfrac{2}{3} < 1$ donne $\left(\dfrac{2}{3}\right)^n \to 0$.

---

## 6. Suites de référence et croissances comparées

Pour $\alpha > 0$ et $a > 1$, les suites $(\ln n)$, $(n^\alpha)$ et $(a^n)$ tendent toutes vers $+\infty$, mais pas à la même vitesse :
$$
\lim_{n \to +\infty} \frac{\ln n}{n^\alpha} = 0 \qquad \lim_{n \to +\infty} \frac{n^\alpha}{a^n} = 0
$$
**La suite géométrique l'emporte sur la puissance, et la puissance l'emporte sur le logarithme.** Si $|q| < 1$, on a aussi $\displaystyle \lim_{n \to +\infty} n^\alpha q^n = 0$.

> **Exemple.** $\displaystyle \lim_{n \to +\infty} \frac{2^n + n^3}{3^n - n} = 0$ : on factorise par les termes dominants, $\dfrac{2^n + n^3}{3^n - n} = \left(\dfrac{2}{3}\right)^n \times \dfrac{1 + \frac{n^3}{2^n}}{1 - \frac{n}{3^n}}$. Le quotient tend vers $1$ et $\left(\dfrac{2}{3}\right)^n \to 0$.

---

## 7. Convergence des suites monotones

**Théorème (admis).**
- Une suite **croissante et majorée** converge.
- Une suite **décroissante et minorée** converge.

Attention : ce théorème dit que la suite converge, **mais pas vers quelle limite**. Si $(u_n)$ est croissante et majorée par $M$, sa limite $\ell$ vérifie $\ell \leq M$, mais elle n'est pas forcément égale à $M$.

**Compléments.** Une suite croissante **non majorée** tend vers $+\infty$. Une suite décroissante non minorée tend vers $-\infty$.

---

## 8. Suites récurrentes u(n+1) = f(u(n))

**Représentation graphique.** On trace la courbe de $f$ et la droite $y = x$. On place $u_0$ sur l'axe des abscisses, on monte jusqu'à la courbe pour lire $u_1 = f(u_0)$, puis on reporte $u_1$ sur l'axe des abscisses grâce à la droite $y = x$, et on recommence. On obtient un « escalier » ou une « spirale », qui permet de conjecturer le sens de variation et la limite.

**Théorème (admis).** Si $(u_n)$ converge vers $\ell$ et si $f$ est continue en $\ell$, alors $\ell = f(\ell)$.

Les limites possibles sont donc à chercher parmi les solutions de l'équation $f(x) = x$, c'est-à-dire les abscisses des points d'intersection de la courbe avec la droite $y = x$.

**Méthode complète** (le schéma classique du bac) :
1. montrer par récurrence que tous les termes restent dans un intervalle $I$ ;
2. montrer par récurrence que la suite est monotone ;
3. en déduire qu'elle converge (partie 7) ;
4. trouver sa limite en résolvant $f(\ell) = \ell$, et choisir la solution qui est dans le bon intervalle.

> **Exemple.** Soit $u_0 = 0$ et $u_{n+1} = \sqrt{u_n + 2}$. On pose $f(x) = \sqrt{x + 2}$, croissante sur $[-2\,;+\infty[$.
> - **Récurrence :** montrons que $0 \leq u_n \leq u_{n+1} \leq 2$ pour tout $n$.
>   - Initialisation : $u_0 = 0$ et $u_1 = \sqrt{2}$, donc $0 \leq u_0 \leq u_1 \leq 2$.
>   - Hérédité : si $0 \leq u_n \leq u_{n+1} \leq 2$, alors comme $f$ est croissante, $f(0) \leq f(u_n) \leq f(u_{n+1}) \leq f(2)$, soit $\sqrt{2} \leq u_{n+1} \leq u_{n+2} \leq 2$, et a fortiori $0 \leq u_{n+1} \leq u_{n+2} \leq 2$.
> - **Convergence :** la suite est croissante et majorée par $2$, donc elle converge vers un réel $\ell$, avec $0 \leq \ell \leq 2$.
> - **Limite :** $f$ est continue, donc $\ell = \sqrt{\ell + 2}$, d'où $\ell^2 = \ell + 2$, soit $\ell^2 - \ell - 2 = 0$. Les solutions sont $2$ et $-1$ ; comme $\ell \geq 0$, on a $\ell = 2$.

---

## 9. Approcher la limite avec les accroissements finis

On sait que $u_{n+1} = f(u_n)$ et que $\alpha$ est une solution de $f(x) = x$ dans un intervalle $I$ qui contient tous les termes de la suite.

**Méthode.** S'il existe un réel $k$ tel que $|f'(x)| \leq k < 1$ pour tout $x$ de $I$ :
1. l'inégalité des accroissements finis entre $u_n$ et $\alpha$ donne $|f(u_n) - f(\alpha)| \leq k\,|u_n - \alpha|$, c'est-à-dire $|u_{n+1} - \alpha| \leq k\,|u_n - \alpha|$ ;
2. par récurrence, $|u_n - \alpha| \leq k^n\,|u_0 - \alpha|$ ;
3. comme $0 \leq k < 1$, $k^n \to 0$ : la suite **converge vers $\alpha$**, même si elle n'est pas monotone ;
4. pour avoir $|u_n - \alpha| \leq 10^{-p}$, il suffit de choisir $n$ tel que $k^n\,|u_0 - \alpha| \leq 10^{-p}$, ce qu'on résout avec $\ln$.

> **Exemple.** Soit $u_0 = 1$ et $u_{n+1} = 1 + \dfrac{1}{4}\sin u_n$. La fonction $f(x) = 1 + \dfrac{1}{4}\sin x$ vérifie $|f'(x)| = \dfrac{1}{4}|\cos x| \leq \dfrac{1}{4}$ sur $\mathbb{R}$. Si $\alpha$ est la solution de $f(x) = x$, alors $|u_n - \alpha| \leq \left(\dfrac{1}{4}\right)^n|u_0 - \alpha|$. La suite converge très vite vers $\alpha$ : l'erreur est divisée au moins par $4$ à chaque étape.

---

## 10. Utiliser une suite auxiliaire

Pour une suite de la forme $u_{n+1} = a\,u_n + b$ (avec $a \neq 1$), on ne connaît pas directement $u_n$ en fonction de $n$. L'énoncé introduit alors une **suite auxiliaire** $v_n = u_n - \ell$, où $\ell$ est la solution de $\ell = a\ell + b$. Cette suite $(v_n)$ est géométrique de raison $a$, ce qui donne l'expression de $u_n$.

> **Exemple.** Reprenons $u_0 = 1$ et $u_{n+1} = \dfrac{1}{2}u_n + 1$, avec $v_n = u_n - 2$.
> - $v_{n+1} = u_{n+1} - 2 = \dfrac{1}{2}u_n - 1 = \dfrac{1}{2}(u_n - 2) = \dfrac{1}{2}v_n$ : $(v_n)$ est géométrique de raison $\dfrac{1}{2}$ et de premier terme $v_0 = -1$.
> - Donc $v_n = -\left(\dfrac{1}{2}\right)^n$ et $u_n = v_n + 2 = 2 - \left(\dfrac{1}{2}\right)^n$.
> - Comme $\left(\dfrac{1}{2}\right)^n \to 0$, on obtient $\displaystyle \lim_{n \to +\infty} u_n = 2$.
>
> On retrouve la formule démontrée par récurrence dans la partie 3, cette fois sans avoir à la deviner.

---

## À retenir

- Arithmétique : $u_n = u_0 + nr$. Géométrique : $u_n = u_0\,q^n$. Somme : $1 + q + \dots + q^n = \dfrac{1 - q^{n+1}}{1 - q}$.
- Sens de variation : signe de $u_{n+1} - u_n$.
- Récurrence : initialisation, hérédité, conclusion.
- $q^n \to 0$ si $-1 < q < 1$, $q^n \to +\infty$ si $q > 1$.
- Croissante et majorée, ou décroissante et minorée : la suite **converge**.
- Si $u_{n+1} = f(u_n)$ converge vers $\ell$ et $f$ est continue en $\ell$, alors $f(\ell) = \ell$.
- Pour $u_{n+1} = a\,u_n + b$ : la suite $v_n = u_n - \ell$ est géométrique.
- En $+\infty$ : $a^n$ (avec $a > 1$) l'emporte sur $n^\alpha$, qui l'emporte sur $\ln n$.
- Si $|f'| \leq k < 1$ : $|u_n - \alpha| \leq k^n|u_0 - \alpha|$, donc $u_n \to \alpha$.

---

## Exercices d'application

**Exercice 1.** Démontrer par récurrence que pour tout entier $n \geq 1$, $1^3 + 2^3 + \dots + n^3 = \left(\dfrac{n(n + 1)}{2}\right)^2$. En déduire la limite de $\dfrac{1^3 + 2^3 + \dots + n^3}{n^4}$.

**Indices.**

- Dans l'hérédité, ajoute $(n + 1)^3$ aux deux membres, puis mets $(n + 1)^2$ en facteur.
- Pour la limite, remplace la somme par la formule et compare les termes de plus haut degré.

**Exercice 2.** Soit $u_0 = 2$ et $u_{n+1} = \dfrac{1}{2}\left(u_n + \dfrac{2}{u_n}\right)$.
1. Montrer que si $u_n > 0$, alors $u_{n+1} - \sqrt{2} = \dfrac{(u_n - \sqrt{2})^2}{2u_n}$. En déduire que $u_n \geq \sqrt{2}$ pour tout $n$.
2. Montrer que $(u_n)$ est décroissante, puis qu'elle converge. Déterminer sa limite.
3. Montrer que $0 \leq u_{n+1} - \sqrt{2} \leq \dfrac{1}{2}(u_n - \sqrt{2})$, puis trouver un rang $n$ à partir duquel $u_n$ est une valeur approchée de $\sqrt{2}$ à $10^{-3}$ près.

**Indices.**

- 1) Mets $u_{n+1} - \sqrt{2}$ au même dénominateur : le numérateur est un carré parfait. 2) Étudie le signe de $u_{n+1} - u_n = \dfrac{2 - u_n^2}{2u_n}$.
- 3) Remarque que $\dfrac{u_n - \sqrt{2}}{u_n} \leq 1$. Ensuite, montre par récurrence que $u_n - \sqrt{2} \leq \left(\dfrac{1}{2}\right)^n(2 - \sqrt{2})$.

**Exercice 3.** Soit $u_0 = 0$ et $u_{n+1} = \cos u_n$. On note $\alpha$ l'unique solution de $\cos x = x$ dans $[0\,;1]$.
1. Montrer que $0 \leq u_n \leq 1$ pour tout $n$.
2. Montrer que $|u_{n+1} - \alpha| \leq 0{,}85\,|u_n - \alpha|$ (on donne $\sin 1 \approx 0{,}841$).
3. En déduire que $(u_n)$ converge vers $\alpha$, et trouver un rang à partir duquel $|u_n - \alpha| \leq 10^{-2}$.

**Indices.**

- 1) Raisonne par récurrence, en utilisant les valeurs de $\cos$ sur $[0\,;1]$.
- 2) Applique l'inégalité des accroissements finis à $\cos$ sur $[0\,;1]$ : quel est le maximum de $|\sin x|$ sur cet intervalle ? 3) Résous $0{,}85^n \leq 10^{-2}$ avec $\ln$, en faisant attention au signe.

**Exercice 4.** Soit $u_0 = 1$, $u_1 = 4$ et $u_{n+2} = 5u_{n+1} - 6u_n$. On pose $v_n = u_{n+1} - 2u_n$ et $w_n = u_{n+1} - 3u_n$.
1. Montrer que $(v_n)$ et $(w_n)$ sont géométriques.
2. En déduire $u_n$ en fonction de $n$.

**Indices.**

- 1) Calcule $v_{n+1} = u_{n+2} - 2u_{n+1}$ et remplace $u_{n+2}$ : tu dois retrouver $v_n$. Fais pareil avec $w_n$.
- 2) Calcule $v_n - w_n$.

**Exercice 5.** Pour $n \geq 1$, on pose $H_n = 1 + \dfrac{1}{2} + \dfrac{1}{3} + \dots + \dfrac{1}{n}$.
1. Montrer que pour tout entier $k \geq 1$, $\dfrac{1}{k + 1} \leq \ln(k + 1) - \ln k \leq \dfrac{1}{k}$.
2. En déduire que $\ln(n + 1) \leq H_n \leq 1 + \ln n$, puis la limite de $(H_n)$ et celle de $\dfrac{H_n}{\ln n}$.
3. On pose $u_n = H_n - \ln n$. Montrer que $(u_n)$ est décroissante et minorée par $0$. Que peut-on en conclure ?

**Indices.**

- 1) Applique le théorème des accroissements finis à $\ln$ sur $[k\,;k + 1]$.
- 2) Additionne les inégalités pour $k$ allant de $1$ à $n$, puis de $1$ à $n - 1$ : les logarithmes se simplifient en cascade. 3) Calcule $u_{n+1} - u_n$ et réutilise la question 1.

### Corrigés

**Exercice 1.** Pour $n = 1$ : $1^3 = 1 = \left(\dfrac{1 \times 2}{2}\right)^2$. Si la formule est vraie au rang $n$ :
$$
\left(\frac{n(n + 1)}{2}\right)^2 + (n + 1)^3 = (n + 1)^2 \times \frac{n^2 + 4(n + 1)}{4} = \frac{(n + 1)^2(n + 2)^2}{4}
$$
Elle est donc vraie pour tout $n \geq 1$. Le quotient vaut $\dfrac{n^2(n + 1)^2}{4n^4} = \dfrac{1}{4}\left(1 + \dfrac{1}{n}\right)^2$, qui tend vers $\dfrac{1}{4}$.

**Exercice 2.**
1. $u_{n+1} - \sqrt{2} = \dfrac{u_n^2 + 2 - 2\sqrt{2}\,u_n}{2u_n} = \dfrac{(u_n - \sqrt{2})^2}{2u_n} \geq 0$ si $u_n > 0$. Comme $u_0 = 2 \geq \sqrt{2}$, une récurrence immédiate donne $u_n \geq \sqrt{2}$ pour tout $n$.
2. $u_{n+1} - u_n = \dfrac{2 - u_n^2}{2u_n} \leq 0$, car $u_n \geq \sqrt{2}$ : la suite est décroissante. Elle est minorée par $\sqrt{2}$, donc elle converge vers $\ell \geq \sqrt{2}$, avec $\ell = \dfrac{1}{2}\left(\ell + \dfrac{2}{\ell}\right)$, soit $\ell^2 = 2$. Donc $\ell = \sqrt{2}$.
3. $u_{n+1} - \sqrt{2} = \dfrac{1}{2}(u_n - \sqrt{2}) \times \dfrac{u_n - \sqrt{2}}{u_n} \leq \dfrac{1}{2}(u_n - \sqrt{2})$. Par récurrence, $u_n - \sqrt{2} \leq \left(\dfrac{1}{2}\right)^n(2 - \sqrt{2})$. Il suffit que $2^n \geq 1000(2 - \sqrt{2}) \approx 586$, donc $n = 10$ convient. En réalité, la convergence est beaucoup plus rapide.

**Exercice 3.**
1. $u_0 = 0 \in [0\,;1]$. Si $u_n \in [0\,;1]$, alors $\cos 1 \leq \cos u_n \leq 1$, donc $u_{n+1} \in [0\,;1]$.
2. Sur $[0\,;1]$, $|\cos' x| = \sin x \leq \sin 1 \leq 0{,}85$. L'inégalité des accroissements finis entre $u_n$ et $\alpha$ donne $|\cos u_n - \cos\alpha| \leq 0{,}85\,|u_n - \alpha|$, c'est-à-dire $|u_{n+1} - \alpha| \leq 0{,}85\,|u_n - \alpha|$.
3. Par récurrence, $|u_n - \alpha| \leq 0{,}85^n\,|u_0 - \alpha| \leq 0{,}85^n$, qui tend vers $0$ : $u_n \to \alpha$. On veut $0{,}85^n \leq 10^{-2}$, soit $n \geq \dfrac{-2\ln 10}{\ln 0{,}85} \approx 28{,}3$ (on divise par $\ln 0{,}85 < 0$). $n = 29$ convient.

**Exercice 4.**
1. $v_{n+1} = 5u_{n+1} - 6u_n - 2u_{n+1} = 3(u_{n+1} - 2u_n) = 3v_n$ et $w_{n+1} = 5u_{n+1} - 6u_n - 3u_{n+1} = 2(u_{n+1} - 3u_n) = 2w_n$. Les raisons sont $3$ et $2$, avec $v_0 = 4 - 2 = 2$ et $w_0 = 4 - 3 = 1$.
2. $v_n = 2 \times 3^n$ et $w_n = 2^n$. Or $v_n - w_n = u_n$, donc $u_n = 2 \times 3^n - 2^n$.

**Exercice 5.**
1. Il existe $c \in \,]k\,;k + 1[$ tel que $\ln(k + 1) - \ln k = \dfrac{1}{c}$, et $\dfrac{1}{k + 1} < \dfrac{1}{c} < \dfrac{1}{k}$.
2. En additionnant l'inégalité de droite pour $k$ de $1$ à $n$ : $\ln(n + 1) \leq H_n$. En additionnant celle de gauche pour $k$ de $1$ à $n - 1$ : $H_n - 1 \leq \ln n$. Comme $\ln(n + 1) \to +\infty$, $H_n \to +\infty$. De plus, $\dfrac{\ln(n + 1)}{\ln n} \leq \dfrac{H_n}{\ln n} \leq \dfrac{1}{\ln n} + 1$ et les deux extrêmes tendent vers $1$, donc $\dfrac{H_n}{\ln n} \to 1$.
3. $u_{n+1} - u_n = \dfrac{1}{n + 1} - \big(\ln(n + 1) - \ln n\big) \leq 0$ : la suite est décroissante. $u_n \geq \ln(n + 1) - \ln n \geq 0$ : elle est minorée par $0$. Donc $(u_n)$ converge. (Sa limite, environ $0{,}577$, s'appelle la constante d'Euler.)
