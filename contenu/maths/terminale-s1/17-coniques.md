---
titre: Coniques
slug: ts1-maths-coniques-cours
genre: fiche_cours
acces: gratuit
statut: publiee
mode: generee_ia_relue
niveau: terminale
serie: s1
matiere: maths
chapitre: coniques
duree_minutes: 60
validateur: Omar Nguer
valide_le: 2026-12-26
sources: Programme officiel de mathématiques, Terminales S1 et S3 (2006), publié par l'Office du Bac
---

# Coniques

Coupe un cône avec un plan : selon l'inclinaison, tu obtiens une ellipse, une parabole ou une hyperbole. Ces courbes sont partout : trajectoires des planètes et des satellites, jets d'eau, antennes paraboliques, phares de voiture. En S1, on les définit par une propriété de distances et on apprend à passer de cette définition à une équation, et inversement.

**À la fin du chapitre, tu dois savoir :**

- définir une conique par un foyer, une directrice et une excentricité ;
- reconnaître une conique à partir de son équation et donner ses éléments ;
- utiliser la définition bifocale de l'ellipse et de l'hyperbole ;
- écrire l'équation d'une hyperbole rapportée à ses asymptotes ;
- utiliser une représentation paramétrique ;
- déterminer la tangente en un point.

---

## 1. Définition par foyer et directrice

Soient $F$ un point, $D$ une droite qui ne passe pas par $F$ et $e$ un réel strictement positif. La **conique** de foyer $F$, de directrice $D$ et d'**excentricité** $e$ est l'ensemble des points $M$ du plan tels que :
$$
\frac{MF}{MH} = e
$$
où $H$ est le projeté orthogonal de $M$ sur $D$.

- Si $e < 1$, c'est une **ellipse**.
- Si $e = 1$, c'est une **parabole**.
- Si $e > 1$, c'est une **hyperbole**.

La perpendiculaire à $D$ passant par $F$ est un **axe de symétrie**, appelé **axe focal**. Les points de la conique situés sur cet axe sont des **sommets**.

> **Exemple.** Foyer $F(1\,;0)$, directrice $D$ : $x = 4$, excentricité $e = \dfrac{1}{2}$. $MF^2 = \dfrac{1}{4}MH^2$ s'écrit $(x - 1)^2 + y^2 = \dfrac{1}{4}(x - 4)^2$. En développant : $\dfrac{3}{4}x^2 + y^2 = 3$, soit $\dfrac{x^2}{4} + \dfrac{y^2}{3} = 1$. C'est une ellipse.

---

## 2. Parabole

**Équation réduite.** On choisit pour origine le sommet $S$, milieu de $[FK]$, où $K$ est le projeté de $F$ sur $D$, et l'axe des abscisses dirigé par $\overrightarrow{KF}$. On note $p = KF$, le **paramètre** :
$$
y^2 = 2px
$$
- Foyer $F\left(\dfrac{p}{2}\,;0\right)$, directrice $D$ : $x = -\dfrac{p}{2}$, sommet $O$, axe focal $(Ox)$.
- Une parabole n'a **pas de centre** de symétrie.

La courbe d'équation $x^2 = 2py$ est une parabole d'axe $(Oy)$ : on échange les rôles de $x$ et $y$. Ainsi, $y = x^2$ s'écrit $x^2 = 2 \times \dfrac{1}{2}y$, donc $p = \dfrac{1}{2}$ et le foyer est $\left(0\,;\dfrac{1}{4}\right)$.

![Parabole, son foyer et sa directrice : MF = MH](/images/cours/s1-parabole.svg)

> **Exemple.** $y^2 = 8x$ : $2p = 8$, donc $p = 4$. Foyer $F(2\,;0)$, directrice $x = -2$. Le point $M(2\,;4)$ est sur la parabole : $MF = 4$ et $MH = 2 + 2 = 4$.

---

## 3. Ellipse

**Équation réduite.** Avec pour origine le **centre** de l'ellipse et pour axe des abscisses l'axe focal :
$$
\frac{x^2}{a^2} + \frac{y^2}{b^2} = 1, \qquad a > b > 0
$$

On pose $c = \sqrt{a^2 - b^2}$. Alors :
- foyers $F(c\,;0)$ et $F'(-c\,;0)$ ; excentricité $e = \dfrac{c}{a} < 1$ ;
- directrices associées $D$ : $x = \dfrac{a^2}{c}$ et $D'$ : $x = -\dfrac{a^2}{c}$ ;
- sommets $A(a\,;0)$, $A'(-a\,;0)$, $B(0\,;b)$, $B'(0\,;-b)$. Le **grand axe** a pour longueur $2a$, le **petit axe** $2b$.

Si $b > a$, l'axe focal est l'axe des ordonnées : on échange les rôles de $a$ et $b$, et $c = \sqrt{b^2 - a^2}$.

![Ellipse : foyers, sommets et demi-axes](/images/cours/s1-ellipse.svg)

**Lien avec le cercle.** L'ellipse est l'image du cercle de centre $O$ et de rayon $a$ par l'**affinité orthogonale** $x' = x$, $y' = \dfrac{b}{a}y$ : c'est un cercle « aplati ». Son aire est $\pi ab$.

> **Exemple.** $\dfrac{x^2}{25} + \dfrac{y^2}{9} = 1$ : $a = 5$, $b = 3$, $c = \sqrt{25 - 9} = 4$. Foyers $(4\,;0)$ et $(-4\,;0)$, $e = \dfrac{4}{5}$, directrices $x = \pm\dfrac{25}{4}$.

---

## 4. Hyperbole

**Équation réduite.** Avec pour origine le centre et pour axe des abscisses l'axe focal :
$$
\frac{x^2}{a^2} - \frac{y^2}{b^2} = 1, \qquad a > 0,\ b > 0
$$

On pose $c = \sqrt{a^2 + b^2}$. Alors :
- foyers $F(c\,;0)$ et $F'(-c\,;0)$ ; excentricité $e = \dfrac{c}{a} > 1$ ;
- directrices $x = \dfrac{a^2}{c}$ et $x = -\dfrac{a^2}{c}$ ;
- **deux sommets seulement** : $A(a\,;0)$ et $A'(-a\,;0)$ ;
- **asymptotes** d'équations $y = \dfrac{b}{a}x$ et $y = -\dfrac{b}{a}x$.

Attention au signe : pour l'ellipse, $c^2 = a^2 - b^2$ ; pour l'hyperbole, $c^2 = a^2 + b^2$.

L'équation $\dfrac{x^2}{a^2} - \dfrac{y^2}{b^2} = -1$ est aussi celle d'une hyperbole, dont l'axe focal est l'axe des ordonnées.

![Hyperbole, ses foyers et ses asymptotes](/images/cours/s1-hyperbole.svg)

**Hyperbole rapportée à ses asymptotes.** Dans un repère d'origine le centre et dont les axes sont les asymptotes, l'équation s'écrit $XY = k$, avec $k \neq 0$ constant. Quand $a = b$, les asymptotes sont perpendiculaires : l'hyperbole est dite **équilatère**. C'est le cas de la courbe $y = \dfrac{1}{x}$.

> **Exemple.** $x^2 - y^2 = 2$ : $a = b = \sqrt{2}$, donc $c = 2$ et $e = \sqrt{2}$. En posant $X = \dfrac{x - y}{\sqrt{2}}$ et $Y = \dfrac{x + y}{\sqrt{2}}$ (rotation du repère de $-\dfrac{\pi}{4}$), l'équation devient $2XY = 2$, soit $XY = 1$.

---

## 5. Définition bifocale

**Ellipse.** Soient $F$ et $F'$ deux points et $a$ un réel tels que $FF' = 2c$ et $a > c > 0$. L'ensemble des points $M$ tels que :
$$
MF + MF' = 2a
$$
est l'ellipse de foyers $F$ et $F'$ et de grand axe $2a$.

**Hyperbole.** Si $0 < a < c$, l'ensemble des points $M$ tels que $|MF - MF'| = 2a$ est l'hyperbole de foyers $F$ et $F'$ dont les sommets sont distants de $2a$.

**Tracer une ellipse : la méthode du jardinier.** Une corde de longueur $2a$ attachée à deux piquets $F$ et $F'$, un bâton qui tend la corde : en tournant, il trace une ellipse.

> **Exemple.** Ensemble des points $M$ d'affixe $z$ tels que $|z - 3| + |z + 3| = 10$ : $F(3)$, $F'(-3)$, donc $c = 3$, $a = 5$ et $b = \sqrt{25 - 9} = 4$. C'est l'ellipse d'équation $\dfrac{x^2}{25} + \dfrac{y^2}{16} = 1$.

---

## 6. Reconnaître une conique

On considère l'équation $\alpha x^2 + \beta y^2 + \gamma x + \delta y + \varepsilon = 0$ dans un repère orthonormé, avec $\alpha$ et $\beta$ non tous les deux nuls.

**Méthode :** on met les termes en $x$ et en $y$ sous **forme canonique**, puis on change d'origine en posant $X = x - x_0$ et $Y = y - y_0$.

| Coefficients | Conique (sauf cas dégénérés) |
|---|---|
| $\alpha\beta > 0$ | ellipse (cercle si $\alpha = \beta$) |
| $\alpha\beta < 0$ | hyperbole |
| $\alpha = 0$ ou $\beta = 0$ | parabole |

**Cas dégénérés :** on peut aussi trouver l'ensemble vide, un point, ou des droites. Il faut donc aller jusqu'au bout du calcul.

> **Exemple.** $x^2 - 4y^2 - 2x - 3 = 0$ s'écrit $(x - 1)^2 - 1 - 4y^2 - 3 = 0$, soit $\dfrac{(x - 1)^2}{4} - y^2 = 1$. C'est une hyperbole de centre $\Omega(1\,;0)$, avec $a = 2$, $b = 1$, $c = \sqrt{5}$ et des asymptotes d'équations $y = \pm\dfrac{1}{2}(x - 1)$.

---

## 7. Représentations paramétriques et tangentes

| Conique | Représentation paramétrique | Tangente en $M_0(x_0\,;y_0)$ |
|---|---|---|
| Ellipse $\dfrac{x^2}{a^2} + \dfrac{y^2}{b^2} = 1$ | $x = a\cos t$, $y = b\sin t$ | $\dfrac{x_0x}{a^2} + \dfrac{y_0y}{b^2} = 1$ |
| Hyperbole $\dfrac{x^2}{a^2} - \dfrac{y^2}{b^2} = 1$ | $x = \dfrac{a}{\cos t}$, $y = b\tan t$ | $\dfrac{x_0x}{a^2} - \dfrac{y_0y}{b^2} = 1$ |
| Parabole $y^2 = 2px$ | $x = \dfrac{t^2}{2p}$, $y = t$ | $y_0y = p(x + x_0)$ |

**Pour retenir les tangentes :** dans l'équation de la conique, on « dédouble » : $x^2$ devient $x_0x$, $y^2$ devient $y_0y$ et $2x$ devient $x + x_0$.

> **Exemple.** Tangente à l'ellipse $\dfrac{x^2}{8} + \dfrac{y^2}{2} = 1$ au point $M_0(2\,;1)$ (on vérifie : $\dfrac{4}{8} + \dfrac{1}{2} = 1$). L'équation est $\dfrac{2x}{8} + \dfrac{y}{2} = 1$, soit $x + 2y = 4$.

---

## À retenir

- $\dfrac{MF}{MH} = e$ : ellipse si $e < 1$, parabole si $e = 1$, hyperbole si $e > 1$.
- Parabole $y^2 = 2px$ : foyer $\left(\dfrac{p}{2}\,;0\right)$, directrice $x = -\dfrac{p}{2}$.
- Ellipse : $c^2 = a^2 - b^2$. Hyperbole : $c^2 = a^2 + b^2$, asymptotes $y = \pm\dfrac{b}{a}x$. Dans les deux cas, $e = \dfrac{c}{a}$ et directrices $x = \pm\dfrac{a^2}{c}$.
- Bifocale : $MF + MF' = 2a$ (ellipse), $|MF - MF'| = 2a$ (hyperbole).
- Équation générale : forme canonique, puis changement d'origine.
- Tangente : on dédouble l'équation.

---

## Exercices d'application

Dans tous les exercices, le plan est muni d'un repère orthonormé.

**Exercice 1.** Déterminer la nature de la conique d'équation $4x^2 + 9y^2 - 8x + 36y + 4 = 0$. Préciser son centre, ses sommets, ses foyers et son excentricité.

**Indices.**

- Regroupe les termes en $x$ et les termes en $y$, puis écris $4(x - \dots)^2 + 9(y + \dots)^2 = \dots$
- Divise par le nombre de droite pour obtenir $1$. Dans le nouveau repère centré en $\Omega$, lis $a$ et $b$, puis calcule $c$. N'oublie pas de revenir au repère de départ.

**Exercice 2.** Déterminer la nature de la conique d'équation $y^2 - 4x - 2y + 9 = 0$. Préciser son sommet, son foyer et sa directrice.

**Indices.**

- Il n'y a pas de terme en $x^2$ : de quelle conique s'agit-il ? Mets les termes en $y$ sous forme canonique.
- Écris l'équation sous la forme $Y^2 = 2pX$, trouve $p$, puis reviens au repère de départ.

**Exercice 3.** Soit $(\mathcal{H})$ l'hyperbole d'équation $\dfrac{x^2}{16} - \dfrac{y^2}{9} = 1$.
1. Déterminer ses foyers, son excentricité et ses asymptotes.
2. Vérifier que le point $M_0\left(5\,;\dfrac{9}{4}\right)$ est sur $(\mathcal{H})$, et donner une équation de la tangente en $M_0$.

**Indices.**

- 1) Lis $a$ et $b$ sur l'équation. Pour une hyperbole, $c^2 = a^2 + b^2$.
- 2) Dédouble l'équation : $x^2$ devient $x_0x$ et $y^2$ devient $y_0y$.

**Exercice 4.** Le plan est aussi muni du repère complexe associé. Déterminer l'ensemble $(E)$ des points $M$ d'affixe $z$ tels que $|z - 4| + |z + 4| = 10$, puis donner son équation réduite. Quels sont les points de $(E)$ dont l'affixe est un imaginaire pur ?

**Indices.**

- Interprète les deux modules comme des distances à deux points fixes.
- Une somme de distances constante : quelle est la conique, et que valent $a$, $c$ et $b$ ?

**Exercice 5.** Soit $(\mathcal{H})$ la courbe d'équation $y = \dfrac{2}{x}$, et $M$ le point de $(\mathcal{H})$ d'abscisse $m > 0$.
1. Quelle est la nature de $(\mathcal{H})$ ? Quelles sont ses asymptotes ?
2. La tangente en $M$ coupe les axes en $P$ et $Q$. Montrer que $M$ est le milieu de $[PQ]$.
3. Montrer que l'aire du triangle $OPQ$ ne dépend pas de $M$.

**Indices.**

- 1) L'équation s'écrit $xy = 2$ : relis la partie sur l'hyperbole rapportée à ses asymptotes.
- 2) Écris l'équation de la tangente avec la dérivée, puis cherche ses points d'intersection avec les axes. 3) Le triangle est rectangle en $O$.

### Corrigés

**Exercice 1.** $4(x - 1)^2 - 4 + 9(y + 2)^2 - 36 + 4 = 0$, soit $4(x - 1)^2 + 9(y + 2)^2 = 36$, donc $\dfrac{(x - 1)^2}{9} + \dfrac{(y + 2)^2}{4} = 1$. C'est une ellipse de centre $\Omega(1\,;-2)$, avec $a = 3$, $b = 2$ et $c = \sqrt{5}$. Sommets : $(4\,;-2)$, $(-2\,;-2)$, $(1\,;0)$ et $(1\,;-4)$. Foyers : $(1 + \sqrt{5}\,;-2)$ et $(1 - \sqrt{5}\,;-2)$. Excentricité : $e = \dfrac{\sqrt{5}}{3}$.

**Exercice 2.** $(y - 1)^2 - 1 - 4x + 9 = 0$, soit $(y - 1)^2 = 4(x - 2)$. C'est une parabole de sommet $S(2\,;1)$ et de paramètre $p = 2$. Foyer : $\left(2 + \dfrac{p}{2}\,;1\right) = (3\,;1)$. Directrice : $x = 2 - 1 = 1$.

**Exercice 3.**
1. $a = 4$, $b = 3$, $c = \sqrt{16 + 9} = 5$. Foyers $(5\,;0)$ et $(-5\,;0)$, $e = \dfrac{5}{4}$, asymptotes $y = \dfrac{3}{4}x$ et $y = -\dfrac{3}{4}x$.
2. $\dfrac{25}{16} - \dfrac{81}{16 \times 9} = \dfrac{25}{16} - \dfrac{9}{16} = 1$ : $M_0$ est sur $(\mathcal{H})$. La tangente a pour équation $\dfrac{5x}{16} - \dfrac{y}{4} = 1$, soit $5x - 4y = 16$.

**Exercice 4.** Avec $F(4)$ et $F'(-4)$, la condition s'écrit $MF + MF' = 10$. $c = 4$ et $a = 5$, avec $a > c$ : c'est l'ellipse de foyers $F$ et $F'$, avec $b = \sqrt{25 - 16} = 3$. Équation réduite : $\dfrac{x^2}{25} + \dfrac{y^2}{9} = 1$. Un imaginaire pur correspond à $x = 0$, donc $y = \pm 3$ : ce sont les points d'affixes $3i$ et $-3i$.

**Exercice 5.**
1. $xy = 2$ : c'est une hyperbole équilatère de centre $O$, dont les asymptotes sont les axes du repère.
2. $f(x) = \dfrac{2}{x}$ et $f'(m) = -\dfrac{2}{m^2}$. Tangente : $y = -\dfrac{2}{m^2}(x - m) + \dfrac{2}{m} = -\dfrac{2}{m^2}x + \dfrac{4}{m}$. Elle coupe les axes en $P(2m\,;0)$ et $Q\left(0\,;\dfrac{4}{m}\right)$. Le milieu de $[PQ]$ est $\left(m\,;\dfrac{2}{m}\right) = M$.
3. L'aire vaut $\dfrac{1}{2} \times 2m \times \dfrac{4}{m} = 4$ : elle est constante.
