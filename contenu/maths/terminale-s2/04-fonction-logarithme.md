---
titre: Fonction logarithme népérien
slug: ts2-maths-fonction-logarithme-cours
genre: fiche_cours
acces: gratuit
statut: publiee
mode: generee_ia_relue
niveau: terminale
serie: s2
matiere: maths
chapitre: fonction-logarithme
duree_minutes: 30
validateur: Omar Nguer
valide_le: 2026-12-25
sources: Programme officiel de mathématiques, Terminales S2 et S4 (2006)
---

# Fonction logarithme népérien

Le logarithme transforme les produits en sommes : c'est ce qui le rend si utile, en mathématiques comme en physique et en chimie. Au bac, il apparaît presque chaque année dans le problème, souvent combiné avec l'exponentielle. Ce chapitre est aussi la base du suivant, puisque l'exponentielle est définie comme la fonction réciproque du logarithme.

**À la fin du chapitre, tu dois savoir :**

- utiliser les propriétés algébriques de $\ln$ pour simplifier une expression ;
- connaître les limites de $\ln$ et les limites de croissance comparée ;
- résoudre une équation ou une inéquation avec $\ln$, en commençant par le domaine ;
- dériver $\ln u$ et étudier une fonction qui contient $\ln$ ;
- trouver une primitive de la forme $\dfrac{u'}{u}$ ;
- utiliser le logarithme décimal.

---

## 1. Définition de la fonction ln

La fonction $x \mapsto \dfrac{1}{x}$ est continue sur $]0\,;+\infty[$, donc elle admet des primitives sur cet intervalle.

**Définition.** La **fonction logarithme népérien**, notée $\ln$, est l'unique primitive de $x \mapsto \dfrac{1}{x}$ sur $]0\,;+\infty[$ qui s'annule en $1$.

Conséquences immédiates :
- $\ln$ est définie, continue et dérivable sur $]0\,;+\infty[$ ;
- $\ln 1 = 0$ ;
- pour tout $x > 0$, $(\ln x)' = \dfrac{1}{x}$.

Attention : $\ln x$ n'existe que pour $x > 0$. Toute étude commence donc par la recherche du domaine.

---

## 2. Propriétés algébriques

**Propriété fondamentale.** Pour tous réels $a > 0$ et $b > 0$ :
$$
\ln(ab) = \ln a + \ln b
$$

*Pourquoi ?* Fixons $a > 0$ et posons $g(x) = \ln(ax)$ sur $]0\,;+\infty[$. Alors $g'(x) = \dfrac{a}{ax} = \dfrac{1}{x}$ : $g$ et $\ln$ ont la même dérivée, donc elles diffèrent d'une constante : $\ln(ax) = \ln x + c$. En prenant $x = 1$, on trouve $c = \ln a$.

On en déduit, pour $a > 0$, $b > 0$ et $n$ entier relatif :
$$
\ln\frac{1}{b} = -\ln b \qquad \ln\frac{a}{b} = \ln a - \ln b \qquad \ln(a^n) = n\ln a \qquad \ln\sqrt{a} = \frac{1}{2}\ln a
$$
Plus généralement, $\ln(a^r) = r\ln a$ pour tout rationnel $r$.

> **Exemple 1.** $\ln 12 - \ln 3 + 2\ln\dfrac{1}{2} = \ln\dfrac{12}{3} - 2\ln 2 = \ln 4 - \ln 4 = 0$.
>
> **Exemple 2.** Comme $72 = 2^3 \times 3^2$, on a $\ln 72 = 3\ln 2 + 2\ln 3$.

---

## 3. Dérivée et sens de variation

Comme $(\ln x)' = \dfrac{1}{x} > 0$ sur $]0\,;+\infty[$, la fonction $\ln$ est **strictement croissante**. On en tire, pour $a > 0$ et $b > 0$ :
$$
\ln a = \ln b \iff a = b \qquad\qquad \ln a < \ln b \iff a < b
$$

**Signe de $\ln x$ :** $\ln x < 0$ si $0 < x < 1$, $\ln 1 = 0$, et $\ln x > 0$ si $x > 1$.

**Le nombre $e$.** La fonction $\ln$ est continue et strictement croissante, et ses limites (partie 4) sont $-\infty$ et $+\infty$ : c'est une bijection de $]0\,;+\infty[$ sur $\mathbb{R}$. Il existe donc un unique réel, noté $e$, tel que :
$$
\ln e = 1 \qquad (e \approx 2{,}718)
$$
Et pour tout rationnel $r$, $\ln(e^r) = r\ln e = r$.

**Tangente en $1$ :** $y = \dfrac{1}{1}(x - 1) + \ln 1$, soit $y = x - 1$. La courbe de $\ln$ est toujours en dessous de cette tangente : pour tout $x > 0$, $\ln x \leq x - 1$.

---

## 4. Limites aux bornes

$$
\lim_{x \to +\infty} \ln x = +\infty \qquad\qquad \lim_{x \to 0^+} \ln x = -\infty
$$
La droite d'équation $x = 0$ (l'axe des ordonnées) est donc asymptote verticale à la courbe de $\ln$.

**Croissances comparées.** En $+\infty$, $\ln x$ tend vers $+\infty$ beaucoup moins vite que $x$. En $0$, $x$ « l'emporte » sur $\ln x$ :
$$
\lim_{x \to +\infty} \frac{\ln x}{x} = 0 \qquad\qquad \lim_{x \to 0^+} x\ln x = 0
$$
Plus généralement, pour tout rationnel $r > 0$ : $\displaystyle \lim_{x \to +\infty} \frac{\ln x}{x^r} = 0$ et $\displaystyle \lim_{x \to 0^+} x^r \ln x = 0$.

Comme $\dfrac{\ln x}{x}$ tend vers $0$ en $+\infty$, la courbe de $\ln$ admet une **branche parabolique de direction l'axe des abscisses**.

**Deux limites liées au nombre dérivé en $1$ :**
$$
\lim_{x \to 1} \frac{\ln x}{x - 1} = 1 \qquad\qquad \lim_{x \to 0} \frac{\ln(1 + x)}{x} = 1
$$

> **Exemple.** En $+\infty$, $x - \ln x$ donne la forme $+\infty - \infty$. On factorise par $x$ : $x - \ln x = x\left(1 - \dfrac{\ln x}{x}\right)$. Comme $\dfrac{\ln x}{x}$ tend vers $0$, la parenthèse tend vers $1$, et la limite vaut $+\infty$.

---

## 5. Équations et inéquations avec ln

**Méthode.**
1. **Chercher le domaine** : chaque expression sous un $\ln$ doit être strictement positive.
2. Regrouper les logarithmes avec les propriétés algébriques pour se ramener à $\ln A = \ln B$ ou $\ln A < \ln B$.
3. Utiliser la stricte croissance : $\ln A = \ln B \iff A = B$, et $\ln A < \ln B \iff A < B$.
4. **Garder seulement les solutions qui sont dans le domaine.**

Pour une équation $\ln x = k$ (avec $k$ réel), il existe une unique solution, puisque $\ln$ est une bijection de $]0\,;+\infty[$ sur $\mathbb{R}$. On la note $e^k$ ; c'est l'objet du chapitre suivant.

> **Exemple 1.** Résolvons $\ln(2x - 1) = \ln(x + 3)$. Domaine : $2x - 1 > 0$ et $x + 3 > 0$, soit $x > \dfrac{1}{2}$. L'équation équivaut à $2x - 1 = x + 3$, donc $x = 4$, qui est bien dans le domaine. $S = \{4\}$.
>
> **Exemple 2.** Résolvons $\ln(x - 1) + \ln(x + 1) \leq \ln 3$. Domaine : $x > 1$. L'inéquation s'écrit $\ln\big[(x - 1)(x + 1)\big] \leq \ln 3$, soit $x^2 - 1 \leq 3$, soit $x^2 \leq 4$, donc $-2 \leq x \leq 2$. Avec le domaine : $S = \,]1\,;2]$.
>
> **Exemple 3.** Résolvons $(\ln x)^2 - \ln x - 2 = 0$ sur $]0\,;+\infty[$. On pose $X = \ln x$ : $X^2 - X - 2 = 0$ a pour solutions $X = 2$ et $X = -1$. Donc $\ln x = 2$ ou $\ln x = -1$, c'est-à-dire $x = e^2$ ou $x = e^{-1}$.

---

## 6. Étude de fonctions contenant ln

**Dérivée de $\ln u$.** Si $u$ est dérivable et strictement positive sur un intervalle $I$, alors $\ln u$ est dérivable sur $I$ et :
$$
(\ln u)' = \frac{u'}{u}
$$
Si $u$ ne s'annule pas sur $I$ (mais peut être négative), on a de même $\big(\ln|u|\big)' = \dfrac{u'}{u}$.

Les limites se calculent par composition : par exemple, si $u(x)$ tend vers $+\infty$, alors $\ln u(x)$ tend vers $+\infty$ ; si $u(x)$ tend vers $0^+$, alors $\ln u(x)$ tend vers $-\infty$.

> **Exemple 1.** $f(x) = \ln(x^2 + 1)$ est définie sur $\mathbb{R}$ car $x^2 + 1 > 0$. Elle est paire et $f'(x) = \dfrac{2x}{x^2 + 1}$, du signe de $x$ : $f$ est décroissante sur $]-\infty\,;0]$ et croissante sur $[0\,;+\infty[$, avec un minimum $f(0) = 0$.
>
> **Exemple 2.** Étudions $f(x) = x - \ln x$ sur $]0\,;+\infty[$.
> - $f'(x) = 1 - \dfrac{1}{x} = \dfrac{x - 1}{x}$ : $f$ est décroissante sur $]0\,;1]$ et croissante sur $[1\,;+\infty[$.
> - Son minimum vaut $f(1) = 1$.
> - $\displaystyle \lim_{x \to 0^+} f(x) = +\infty$ (car $-\ln x \to +\infty$), et $\displaystyle \lim_{x \to +\infty} f(x) = +\infty$ (exemple de la partie 4).
>
> On en déduit que $f(x) \geq 1 > 0$ pour tout $x > 0$, c'est-à-dire $\ln x < x$.

---

## 7. Primitives de la forme u'/u

En lisant la dérivée de $\ln|u|$ à l'envers :

**Propriété.** Si $u$ est dérivable et ne s'annule pas sur un intervalle $I$, une primitive de $\dfrac{u'}{u}$ sur $I$ est $\ln|u|$. Si $u > 0$ sur $I$, c'est simplement $\ln u$.

En particulier, une primitive de $\dfrac{1}{x}$ est $\ln x$ sur $]0\,;+\infty[$, et $\ln(-x)$ sur $]-\infty\,;0[$.

> **Exemple 1.** $f(x) = \dfrac{2x}{x^2 + 1}$ : avec $u = x^2 + 1 > 0$, une primitive est $F(x) = \ln(x^2 + 1)$.
>
> **Exemple 2.** $g(x) = \dfrac{1}{2x + 3}$ sur $\left]-\dfrac{3}{2}\,;+\infty\right[$. On fait apparaître $u' = 2$ : $g(x) = \dfrac{1}{2} \times \dfrac{2}{2x + 3}$, donc $G(x) = \dfrac{1}{2}\ln(2x + 3)$.
>
> **Exemple 3.** $\tan x = \dfrac{\sin x}{\cos x} = -\dfrac{(\cos x)'}{\cos x}$. Sur $\left]-\dfrac{\pi}{2}\,;\dfrac{\pi}{2}\right[$, où $\cos x > 0$, une primitive de $\tan$ est $-\ln(\cos x)$.

---

## 8. Logarithme décimal

**Définition.** Le **logarithme décimal**, noté $\log$, est défini sur $]0\,;+\infty[$ par :
$$
\log x = \frac{\ln x}{\ln 10}
$$

Il a les mêmes propriétés algébriques que $\ln$, et il vérifie $\log 10 = 1$, donc $\log(10^n) = n$ pour tout entier relatif $n$. C'est le logarithme utilisé en physique et en chimie, parce qu'il « compte » les puissances de $10$.

> **Exemple 1 (chimie).** Le pH d'une solution est $\text{pH} = -\log\left[\text{H}_3\text{O}^+\right]$. Si $\left[\text{H}_3\text{O}^+\right] = 10^{-3}$ mol/L, alors $\text{pH} = -(-3) = 3$.
>
> **Exemple 2.** $\log(2 \times 10^5) = \log 2 + 5 \approx 5{,}301$.

---

## À retenir

- $\ln$ est définie sur $]0\,;+\infty[$, avec $\ln 1 = 0$, $\ln e = 1$ et $(\ln x)' = \dfrac{1}{x}$.
- $\ln(ab) = \ln a + \ln b$, $\ln\dfrac{a}{b} = \ln a - \ln b$, $\ln(a^n) = n\ln a$.
- $\ln$ est strictement croissante : $\ln a < \ln b \iff a < b$. Signe : négatif sur $]0\,;1[$, positif sur $]1\,;+\infty[$.
- Limites : $+\infty$ en $+\infty$, $-\infty$ en $0^+$. Croissances comparées : $\dfrac{\ln x}{x} \to 0$ en $+\infty$, $x\ln x \to 0$ en $0^+$.
- Équation ou inéquation : **domaine d'abord**, puis regroupement, puis on vérifie les solutions.
- $(\ln u)' = \dfrac{u'}{u}$, et une primitive de $\dfrac{u'}{u}$ est $\ln|u|$.
- $\log x = \dfrac{\ln x}{\ln 10}$ et $\log(10^n) = n$.

---

## Exercices d'application

**Exercice 1.** Simplifier $A = \ln 50 + \ln 2 - 2\ln 5$ et $B = \ln(e^3) - \ln\dfrac{1}{e}$.

**Indices.**

- Rappelle-toi : $\ln a + \ln b = \ln(ab)$, $\ln a - \ln b = \ln\dfrac{a}{b}$ et $n\ln a = \ln(a^n)$.
- Pour $A$, regroupe tout dans un seul $\ln$, avec $2\ln 5 = \ln 25$. Pour $B$, écris $\dfrac{1}{e} = e^{-1}$.

**Exercice 2.** Résoudre dans $\mathbb{R}$ l'équation $\ln(x + 2) + \ln(x - 2) = \ln 5$.

**Indices.**

- Commence par le domaine : ce qui est dans chaque $\ln$ doit être strictement positif.
- Regroupe le membre de gauche en un seul logarithme, puis utilise $\ln a = \ln b \iff a = b$. N'oublie pas de vérifier que tes solutions sont dans le domaine.

**Exercice 3.** Résoudre dans $\mathbb{R}$ l'inéquation $\ln(3 - x) \geq 0$.

**Indices.**

- Cherche d'abord pour quels $x$ l'expression $\ln(3 - x)$ existe.
- Remplace $0$ par $\ln 1$ : la fonction $\ln$ est strictement croissante, donc tu peux comparer ce qu'il y a à l'intérieur.

**Exercice 4.** Soit $f(x) = \dfrac{\ln x}{x}$ sur $]0\,;+\infty[$.
1. Calculer les limites de $f$ en $0$ et en $+\infty$, et interpréter graphiquement.
2. Calculer $f'(x)$ et dresser le tableau de variations de $f$.

**Indices.**

- 1) En $0^+$, regarde séparément $\ln x$ et $\dfrac{1}{x}$. En $+\infty$, c'est une limite de croissance comparée du cours.
- 2) Utilise la formule du quotient. Le dénominateur $x^2$ est positif, donc le signe de $f'(x)$ est celui du numérateur : résous $1 - \ln x > 0$.

**Exercice 5.** Déterminer une primitive de chaque fonction.
1. $f(x) = \dfrac{3x^2}{x^3 + 1}$ sur $]-1\,;+\infty[$
2. $g(x) = \dfrac{1}{x\ln x}$ sur $]1\,;+\infty[$

**Indices.**

- Les deux fonctions cachent la même forme : $\dfrac{u'}{u}$, dont une primitive est $\ln|u|$.
- 1) Essaie $u = x^3 + 1$. 2) Écris $g(x) = \dfrac{1/x}{\ln x}$ : qui est $u$ ?

### Corrigés

**Exercice 1.** $A = \ln(50 \times 2) - \ln 25 = \ln\dfrac{100}{25} = \ln 4 = 2\ln 2$. $B = 3 - (-1) = 4$.

**Exercice 2.** Domaine : $x + 2 > 0$ et $x - 2 > 0$, soit $x > 2$. L'équation s'écrit $\ln\big[(x + 2)(x - 2)\big] = \ln 5$, soit $x^2 - 4 = 5$, donc $x = 3$ ou $x = -3$. Seul $3$ est dans le domaine : $S = \{3\}$.

**Exercice 3.** Domaine : $3 - x > 0$, soit $x < 3$. Comme $0 = \ln 1$, l'inéquation équivaut à $3 - x \geq 1$, soit $x \leq 2$. $S = \,]-\infty\,;2]$.

**Exercice 4.**
1. En $0^+$ : $\ln x \to -\infty$ et $\dfrac{1}{x} \to +\infty$, donc $f(x) \to -\infty$ ; l'axe des ordonnées est asymptote verticale. En $+\infty$ : $f(x) \to 0$ par croissance comparée ; l'axe des abscisses est asymptote horizontale.
2. $f'(x) = \dfrac{\frac{1}{x} \times x - \ln x}{x^2} = \dfrac{1 - \ln x}{x^2}$, positive si $\ln x < 1$, c'est-à-dire $x < e$. $f$ est croissante sur $]0\,;e]$ et décroissante sur $[e\,;+\infty[$, avec un maximum $f(e) = \dfrac{1}{e}$.

**Exercice 5.**
1. Avec $u = x^3 + 1 > 0$ sur $]-1\,;+\infty[$ et $u' = 3x^2$ : $F(x) = \ln(x^3 + 1)$.
2. Avec $u = \ln x > 0$ sur $]1\,;+\infty[$ et $u' = \dfrac{1}{x}$, on a $g = \dfrac{u'}{u}$ : $G(x) = \ln(\ln x)$.
