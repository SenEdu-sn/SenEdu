---
titre: Interférences lumineuses
slug: ts2-pc-interferences-lumineuses-cours
genre: fiche_cours
acces: gratuit
statut: publiee
mode: generee_ia_relue
niveau: terminale
serie: s1, s2
matiere: physique-chimie
chapitre: interferences-lumineuses
duree_minutes: 40
validateur: Omar Nguer
valide_le: 2026-12-26
sources: Programme officiel de sciences physiques, Terminales S1 et S2 (2008)
---

# Interférences lumineuses

En 1801, Thomas Young obtient de l'**obscurité en ajoutant de la lumière à de la lumière**. Ce résultat étonnant ne s'explique que si la lumière est une **onde**. L'expérience permet aussi de mesurer des longueurs d'onde, de l'ordre du demi-millième de millimètre, avec une simple règle.

**À la fin du chapitre, tu dois savoir :**

- décrire le dispositif des fentes de Young et les conditions d'interférence ;
- établir l'expression de la différence de marche et de l'interfrange ;
- déterminer la position des franges brillantes et sombres ;
- interpréter la figure obtenue en lumière blanche ;
- situer les domaines du spectre de la lumière.

---

## 1. Expérience des fentes de Young

Une source monochromatique éclaire une fente $S$, qui éclaire elle-même deux fentes fines $S_1$ et $S_2$, parallèles et très proches. Chaque fente **diffracte** la lumière : elle se comporte comme une nouvelle source. Les deux faisceaux se recouvrent dans le **champ d'interférence**.

![Dispositif des fentes de Young : sources S1 et S2 distantes de a, écran à la distance D](/images/cours/p12-young.svg)

Sur l'écran, on observe des **franges** rectilignes, parallèles aux fentes, équidistantes, alternativement brillantes et sombres.

**Conditions d'interférence.** Les deux sources doivent être :
- **synchrones** : même fréquence ;
- **cohérentes** : déphasage constant dans le temps.

Deux lampes distinctes n'interfèrent pas : c'est pourquoi $S_1$ et $S_2$ sont éclairées par **la même** source.

---

## 2. Interprétation ondulatoire

La lumière est une onde qui se propage dans le vide à $c = 3{,}0 \cdot 10^8\ \text{m}\cdot\text{s}^{-1}$. Une lumière **monochromatique** a une fréquence $\nu$ et, dans le vide, une longueur d'onde :
$$
\lambda = \frac{c}{\nu}
$$

En un point $M$, les deux ondes ont parcouru des chemins différents. La **différence de marche** est :
$$
\delta = S_2M - S_1M
$$

- **Interférence constructive** (frange brillante) : les ondes arrivent en phase, $\delta = k\lambda$.
- **Interférence destructive** (frange sombre) : elles arrivent en opposition de phase, $\delta = \left(k + \dfrac{1}{2}\right)\lambda$.

$k$ est un entier relatif, l'**ordre d'interférence** de la frange brillante.

---

## 3. Différence de marche et interfrange

On note $a = S_1S_2$, $D$ la distance des fentes à l'écran et $x$ l'abscisse de $M$ à partir du centre $O$ de la figure.

**Calcul de $\delta$.** Avec $S_1$ à l'abscisse $\dfrac{a}{2}$ et $S_2$ à $-\dfrac{a}{2}$ :
$$
S_2M^2 - S_1M^2 = \left(x + \frac{a}{2}\right)^2 - \left(x - \frac{a}{2}\right)^2 = 2ax
$$
Or $S_2M^2 - S_1M^2 = (S_2M - S_1M)(S_2M + S_1M)$, et $S_2M + S_1M \approx 2D$ car $a$ et $x$ sont petits devant $D$. Donc :
$$
\delta = \frac{a\,x}{D}
$$

**Position des franges :**
- brillantes : $x_k = k\,\dfrac{\lambda D}{a}$ ;
- sombres : $x_k' = \left(k + \dfrac{1}{2}\right)\dfrac{\lambda D}{a}$.

**Interfrange.** C'est la distance entre deux franges consécutives de même nature :
$$
i = \frac{\lambda D}{a}
$$
La **frange centrale** ($k = 0$) est brillante.

**Application : mesurer $\lambda$.** On mesure la largeur de plusieurs interfranges pour gagner en précision, puis $\lambda = \dfrac{i\,a}{D}$.

> **Exemple.** $\lambda = 0{,}60$ µm, $a = 1{,}0$ mm, $D = 2{,}0$ m. $i = \dfrac{0{,}60 \cdot 10^{-6} \times 2{,}0}{1{,}0 \cdot 10^{-3}} = 1{,}2$ mm. Au point $x = 3{,}0$ mm, $\dfrac{x}{i} = 2{,}5$ : c'est une frange **sombre**.

---

## 4. Interférences en lumière blanche

La lumière blanche contient toutes les radiations de $0{,}40$ à $0{,}80$ µm. Chacune donne son propre système de franges, avec un interfrange différent.

- **Au centre,** $\delta = 0$ pour toutes les radiations : la frange centrale est **blanche**.
- **Près du centre,** les franges sont **irisées** : chaque frange brillante est violette du côté du centre et rouge du côté extérieur, car $i$ est plus petit pour le violet.
- **Loin du centre,** les couleurs se mélangent : on voit un **blanc d'ordre supérieur**. Il y manque certaines radiations, celles pour lesquelles $\delta = \left(k + \dfrac{1}{2}\right)\lambda$. Au spectroscope, on observe un **spectre cannelé**, avec des raies noires.

> **Exemple.** Avec $a = 1{,}0$ mm et $D = 2{,}0$ m, au point $x = 3{,}0$ mm : $\delta = 1{,}5$ µm. Les radiations éteintes vérifient $\lambda = \dfrac{1{,}5}{k + 0{,}5}$, entre $0{,}40$ et $0{,}80$ µm : on trouve $0{,}60$ µm ($k = 2$) et $0{,}43$ µm ($k = 3$).

---

## 5. Spectre de la lumière et applications

| Domaine | Longueur d'onde dans le vide |
|---|---|
| Ultraviolet (UV) | de $0{,}01$ à $0{,}40$ µm |
| Visible | de $0{,}40$ µm (violet) à $0{,}80$ µm (rouge) |
| Infrarouge (IR) | de $0{,}80$ µm à $1$ mm |

La lumière visible n'est qu'une petite partie des ondes électromagnétiques, avec les rayons X et γ d'un côté, les ondes radio de l'autre.

**Applications des interférences :** mesure de longueurs d'onde, mesure de très faibles épaisseurs, contrôle de surfaces, hologrammes. Les couleurs d'une bulle de savon ou d'une tache d'huile sont aussi dues à des interférences.

---

## À retenir

- Les interférences prouvent le **caractère ondulatoire** de la lumière. Les sources doivent être synchrones et cohérentes.
- $\delta = \dfrac{ax}{D}$ et $i = \dfrac{\lambda D}{a}$.
- Frange brillante : $\delta = k\lambda$, soit $x = ki$. Frange sombre : $\delta = \left(k + \dfrac{1}{2}\right)\lambda$, soit $x = \left(k + \dfrac{1}{2}\right)i$.
- Lumière blanche : frange centrale blanche, franges irisées, puis blanc d'ordre supérieur.
- Dans les calculs, **toutes les longueurs en mètres**.

---

## Exercices d'application

**Exercice 1.** Avec $a = 0{,}50$ mm et $D = 1{,}5$ m, on mesure $16{,}5$ mm entre la frange centrale et la dixième frange brillante. Calculer l'interfrange, puis la longueur d'onde et la fréquence de la lumière.

**Indices.**

- Combien d'interfranges y a-t-il entre la frange centrale et la dixième frange brillante ?
- $i = \dfrac{\lambda D}{a}$ : isole $\lambda$ et mets toutes les longueurs en mètres. Puis $\nu = \dfrac{c}{\lambda}$.

**Exercice 2.** Avec $a = 1{,}0$ mm et $D = 2{,}0$ m, on éclaire les fentes avec deux radiations, $\lambda_1 = 0{,}60$ µm et $\lambda_2 = 0{,}48$ µm. À quelle distance du centre les franges brillantes des deux systèmes coïncident-elles pour la première fois ?

**Indices.**

- Une frange brillante de la première radiation est en $x = k_1\dfrac{\lambda_1D}{a}$. Écris la même chose pour la deuxième et égale les deux positions.
- Tu obtiens $k_1\lambda_1 = k_2\lambda_2$. Cherche les plus petits entiers non nuls qui conviennent, en simplifiant la fraction $\dfrac{\lambda_2}{\lambda_1}$.

**Exercice 3.** Que devient l'interfrange si on double la distance entre les fentes ? Si on double la distance à l'écran ? Si on remplace une lumière rouge par une lumière bleue ?

**Indices.**

- Pars de la formule $i = \dfrac{\lambda D}{a}$ et change une seule grandeur à la fois.
- Entre le rouge et le bleu, quelle lumière a la plus grande longueur d'onde ?

### Corrigés

**Exercice 1.** Il y a $10$ interfranges : $i = 1{,}65$ mm. $\lambda = \dfrac{ia}{D} = \dfrac{1{,}65 \cdot 10^{-3} \times 0{,}50 \cdot 10^{-3}}{1{,}5} = 5{,}5 \cdot 10^{-7}$ m, soit $0{,}55$ µm (lumière verte). $\nu = \dfrac{c}{\lambda} \approx 5{,}5 \cdot 10^{14}$ Hz.

**Exercice 2.** Coïncidence si $k_1\lambda_1 = k_2\lambda_2$, soit $\dfrac{k_1}{k_2} = \dfrac{0{,}48}{0{,}60} = \dfrac{4}{5}$. La première a lieu pour $k_1 = 4$ et $k_2 = 5$ : $x = 4 \times \dfrac{0{,}60 \cdot 10^{-6} \times 2{,}0}{1{,}0 \cdot 10^{-3}} = 4{,}8$ mm.

**Exercice 3.** $i = \dfrac{\lambda D}{a}$ : il est divisé par $2$ si $a$ double, multiplié par $2$ si $D$ double, et il diminue du rouge au bleu, car $\lambda$ diminue.
