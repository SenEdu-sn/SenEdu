---
titre: Suites numériques
slug: ts2-maths-suites-numeriques-cours
genre: fiche_cours
acces: gratuit
statut: publiee
mode: generee_ia_relue
niveau: terminale
serie: s2
matiere: maths
chapitre: suites-numeriques
duree_minutes: 30
validateur: Omar Nguer
valide_le: 2026-12-25
sources: Programme officiel de mathématiques, Terminales S2 et S4 (2006)
---

# Suites numériques

Une suite est une liste de nombres indexée par les entiers : $u_0$, $u_1$, $u_2$… On s'en sert pour décrire une évolution pas à pas (un capital placé, une population, une approximation qui s'affine). En Terminale, on complète ce qui a été vu en Première sur les suites arithmétiques et géométriques, et on étudie surtout les **suites récurrentes** $u_{n+1} = f(u_n)$ : leur sens de variation, leur convergence et leur limite.

**À la fin du chapitre, tu dois savoir :**

- utiliser les formules des suites arithmétiques et géométriques ;
- étudier le sens de variation d'une suite ;
- faire une démonstration par récurrence ;
- calculer la limite d'une suite, en particulier celle de $q^n$ ;
- utiliser le théorème des suites monotones bornées ;
- étudier une suite récurrente $u_{n+1} = f(u_n)$, y compris graphiquement ;
- utiliser une suite auxiliaire pour obtenir l'expression de $u_n$.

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

Pour une suite récurrente $u_{n+1} = f(u_n)$, on utilise plutôt un raisonnement par récurrence (parties 3 et 7).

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

## 6. Convergence des suites monotones

**Théorème (admis).**
- Une suite **croissante et majorée** converge.
- Une suite **décroissante et minorée** converge.

Attention : ce théorème dit que la suite converge, **mais pas vers quelle limite**. Si $(u_n)$ est croissante et majorée par $M$, sa limite $\ell$ vérifie $\ell \leq M$, mais elle n'est pas forcément égale à $M$.

**Compléments.** Une suite croissante **non majorée** tend vers $+\infty$. Une suite décroissante non minorée tend vers $-\infty$.

---

## 7. Suites récurrentes u(n+1) = f(u(n))

**Représentation graphique.** On trace la courbe de $f$ et la droite $y = x$. On place $u_0$ sur l'axe des abscisses, on monte jusqu'à la courbe pour lire $u_1 = f(u_0)$, puis on reporte $u_1$ sur l'axe des abscisses grâce à la droite $y = x$, et on recommence. On obtient un « escalier » ou une « spirale », qui permet de conjecturer le sens de variation et la limite.

**Théorème (admis).** Si $(u_n)$ converge vers $\ell$ et si $f$ est continue en $\ell$, alors $\ell = f(\ell)$.

Les limites possibles sont donc à chercher parmi les solutions de l'équation $f(x) = x$, c'est-à-dire les abscisses des points d'intersection de la courbe avec la droite $y = x$.

**Méthode complète** (le schéma classique du bac) :
1. montrer par récurrence que tous les termes restent dans un intervalle $I$ ;
2. montrer par récurrence que la suite est monotone ;
3. en déduire qu'elle converge (partie 6) ;
4. trouver sa limite en résolvant $f(\ell) = \ell$, et choisir la solution qui est dans le bon intervalle.

> **Exemple.** Soit $u_0 = 0$ et $u_{n+1} = \sqrt{u_n + 2}$. On pose $f(x) = \sqrt{x + 2}$, croissante sur $[-2\,;+\infty[$.
> - **Récurrence :** montrons que $0 \leq u_n \leq u_{n+1} \leq 2$ pour tout $n$.
>   - Initialisation : $u_0 = 0$ et $u_1 = \sqrt{2}$, donc $0 \leq u_0 \leq u_1 \leq 2$.
>   - Hérédité : si $0 \leq u_n \leq u_{n+1} \leq 2$, alors comme $f$ est croissante, $f(0) \leq f(u_n) \leq f(u_{n+1}) \leq f(2)$, soit $\sqrt{2} \leq u_{n+1} \leq u_{n+2} \leq 2$, et a fortiori $0 \leq u_{n+1} \leq u_{n+2} \leq 2$.
> - **Convergence :** la suite est croissante et majorée par $2$, donc elle converge vers un réel $\ell$, avec $0 \leq \ell \leq 2$.
> - **Limite :** $f$ est continue, donc $\ell = \sqrt{\ell + 2}$, d'où $\ell^2 = \ell + 2$, soit $\ell^2 - \ell - 2 = 0$. Les solutions sont $2$ et $-1$ ; comme $\ell \geq 0$, on a $\ell = 2$.

---

## 8. Utiliser une suite auxiliaire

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

---

## Exercices d'application

**Exercice 1.** $(u_n)$ est une suite arithmétique telle que $u_3 = 7$ et $u_{10} = 28$. Calculer sa raison, $u_0$, puis la somme $S = u_0 + u_1 + \dots + u_{10}$.

**Indices.**

- Dans une suite arithmétique, $u_n - u_p = (n - p)\,r$. Utilise-la avec les deux termes que tu connais.
- Pour la somme : (nombre de termes) $\times$ (premier + dernier) $\div\ 2$. Attention, de $u_0$ à $u_{10}$ il n'y a pas $10$ termes.

**Exercice 2.** Soit $u_0 = 1$ et $u_{n+1} = \dfrac{1}{3}u_n + 2$. On pose $v_n = u_n - 3$.
1. Montrer que $(v_n)$ est géométrique.
2. En déduire $u_n$ en fonction de $n$, puis la limite de $(u_n)$.

**Indices.**

- 1) Calcule $v_{n+1} = u_{n+1} - 3$, remplace $u_{n+1}$ par son expression, puis cherche à faire apparaître $u_n - 3$.
- 2) Écris $v_n = v_0 \times q^n$, puis reviens à $u_n = v_n + 3$. Que devient $q^n$ quand $-1 < q < 1$ ?

**Exercice 3.** Démontrer par récurrence que pour tout entier $n \geq 0$, $2^n \geq n + 1$.

**Indices.**

- Trois étapes : initialisation (vérifie pour $n = 0$), hérédité, conclusion.
- Pour l'hérédité, écris $2^{n+1} = 2 \times 2^n$, utilise l'hypothèse, puis compare ce que tu obtiens avec $n + 2$.

**Exercice 4.** Soit $u_0 = 1$ et $u_{n+1} = \dfrac{u_n}{1 + u_n}$.
1. Démontrer par récurrence que $u_n = \dfrac{1}{n + 1}$ pour tout entier $n$.
2. En déduire le sens de variation et la limite de $(u_n)$.

**Indices.**

- 1) Dans l'hérédité, remplace $u_n$ par $\dfrac{1}{n + 1}$ dans $\dfrac{u_n}{1 + u_n}$, puis mets $1 + \dfrac{1}{n + 1}$ au même dénominateur.
- 2) Travaille directement avec la formule $u_n = \dfrac{1}{n + 1}$ : que fait cette fraction quand $n$ augmente ?

### Corrigés

**Exercice 1.** $u_{10} - u_3 = 7r$, donc $7r = 21$ et $r = 3$. Puis $u_0 = u_3 - 3r = 7 - 9 = -2$. La somme a $11$ termes : $S = 11 \times \dfrac{u_0 + u_{10}}{2} = 11 \times \dfrac{-2 + 28}{2} = 143$.

**Exercice 2.**
1. $v_{n+1} = u_{n+1} - 3 = \dfrac{1}{3}u_n - 1 = \dfrac{1}{3}(u_n - 3) = \dfrac{1}{3}v_n$ : $(v_n)$ est géométrique de raison $\dfrac{1}{3}$, avec $v_0 = 1 - 3 = -2$.
2. $v_n = -2\left(\dfrac{1}{3}\right)^n$, donc $u_n = 3 - 2\left(\dfrac{1}{3}\right)^n$. Comme $-1 < \dfrac{1}{3} < 1$, $\left(\dfrac{1}{3}\right)^n \to 0$ et $\displaystyle \lim_{n \to +\infty} u_n = 3$.

**Exercice 3.**
- Initialisation : $2^0 = 1 \geq 0 + 1$.
- Hérédité : si $2^n \geq n + 1$, alors $2^{n+1} = 2 \times 2^n \geq 2(n + 1) = 2n + 2 \geq n + 2$.
- Conclusion : pour tout $n \geq 0$, $2^n \geq n + 1$.

**Exercice 4.**
1. Initialisation : $u_0 = 1 = \dfrac{1}{0 + 1}$. Hérédité : si $u_n = \dfrac{1}{n + 1}$, alors $u_{n+1} = \dfrac{\frac{1}{n+1}}{1 + \frac{1}{n+1}} = \dfrac{\frac{1}{n+1}}{\frac{n+2}{n+1}} = \dfrac{1}{n + 2}$. Conclusion : la formule est vraie pour tout $n$.
2. La fonction $x \mapsto \dfrac{1}{x + 1}$ est décroissante sur $[0\,;+\infty[$, donc $(u_n)$ est décroissante, et $\displaystyle \lim_{n \to +\infty} u_n = 0$.
