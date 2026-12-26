---
titre: Loi de Laplace
slug: ts2-pc-loi-laplace-cours
genre: fiche_cours
acces: gratuit
statut: publiee
mode: generee_ia_relue
niveau: terminale
serie: s1, s2
matiere: physique-chimie
chapitre: loi-laplace
duree_minutes: 40
validateur: Omar Nguer
valide_le: 2026-12-26
sources: Programme officiel de sciences physiques, Terminales S1 et S2 (2008)
---

# Loi de Laplace

Un courant, c'est un ensemble de charges en mouvement. Dans un champ magnétique, chacune subit la force de Lorentz, et le conducteur tout entier subit la **force de Laplace**. C'est elle qui fait tourner les moteurs électriques et vibrer la membrane d'un haut-parleur.

**À la fin du chapitre, tu dois savoir :**

- donner les caractéristiques de la force de Laplace et la représenter ;
- étudier l'équilibre ou le mouvement d'un conducteur dans un champ ;
- décrire l'interaction de deux courants parallèles ;
- calculer le moment du couple qui s'exerce sur un cadre ;
- expliquer le moteur, le haut-parleur et la balance de Cotton.

---

## 1. Loi de Laplace

Une portion rectiligne de conducteur, de longueur $\ell$, parcourue par un courant $I$ et placée dans un champ $\vec{B}$ uniforme, subit la force :
$$
\vec{F} = I\,\vec{\ell} \wedge \vec{B}
$$
où $\vec{\ell}$ est orienté **dans le sens du courant**.

**Caractéristiques :**
- **point d'application** : le milieu de la portion plongée dans le champ ;
- **direction** : perpendiculaire au conducteur et à $\vec{B}$ ;
- **sens** : règle des trois doigts de la main droite (pouce : courant, index : $\vec{B}$, majeur : $\vec{F}$) ;
- **valeur** : $F = B\,I\,\ell\,|\sin\alpha|$, où $\alpha$ est l'angle entre le conducteur et $\vec{B}$.

La force est maximale si le conducteur est perpendiculaire à $\vec{B}$, et nulle s'il lui est parallèle. Elle change de sens si on inverse le courant **ou** le champ.

*D'où vient-elle ?* Dans la portion, $n$ porteurs de charge $q$ avancent à la vitesse $\vec{v}$. La somme des forces de Lorentz est $nq\,\vec{v} \wedge \vec{B}$. Or $I = \dfrac{nq}{\Delta t}$ et $\vec{v} = \dfrac{\vec{\ell}}{\Delta t}$, donc $nq\vec{v} = I\vec{\ell}$.

> **Exemple (rails de Laplace).** Une tige de longueur utile $10$ cm, posée sur deux rails, est parcourue par $5{,}0$ A dans un champ de $0{,}20$ T perpendiculaire au plan des rails. $F = 0{,}20 \times 5{,}0 \times 0{,}10 = 0{,}10$ N, parallèle aux rails : la tige se met en mouvement.

---

## 2. Équilibre d'une tige dans un champ magnétique

Une tige conductrice horizontale, suspendue à deux fils conducteurs verticaux, est placée dans un champ $\vec{B}$ **vertical**. Quand le courant passe, la force de Laplace $\vec{F}$ est horizontale, et les fils s'écartent d'un angle $\theta$.

À l'équilibre : $\vec{P} + \vec{F} + \vec{T} = \vec{0}$. $\vec{F}$ et $\vec{P}$ sont perpendiculaires, donc :
$$
\tan\theta = \frac{F}{P} = \frac{B\,I\,\ell}{m\,g}
$$

> **Exemple.** $m = 10$ g, $\ell = 10$ cm, $B = 0{,}20$ T, $g = 10\ \text{m}\cdot\text{s}^{-2}$. Pour $I = 5{,}0$ A : $\tan\theta = \dfrac{0{,}10}{0{,}10} = 1$, donc $\theta = 45°$.

---

## 3. Action mutuelle de deux courants parallèles

Deux fils longs et parallèles, distants de $d$, sont parcourus par $I_1$ et $I_2$. Le premier crée au niveau du second un champ $B_1 = \dfrac{\mu_0 I_1}{2\pi d}$, donc chaque longueur $\ell$ du second subit la force :
$$
F = \frac{\mu_0\,I_1 I_2}{2\pi d}\,\ell
$$

- Courants de **même sens** : les fils **s'attirent**.
- Courants de **sens contraires** : les fils **se repoussent**.

**L'ampère.** Cette loi a longtemps servi à définir l'ampère : l'intensité qui, dans deux fils parallèles distants de $1$ m dans le vide, produit une force de $2 \cdot 10^{-7}$ N par mètre de fil. C'est la définition que cite le programme. Depuis 2019, l'ampère est défini officiellement à partir de la charge élémentaire $e$.

---

## 4. Cadre dans un champ magnétique : moment du couple

Un cadre rectangulaire de $N$ spires, de surface $S$, est mobile autour d'un axe perpendiculaire à $\vec{B}$. Il est parcouru par un courant $I$.

Les forces exercées sur les deux côtés parallèles à l'axe sont opposées, mais n'ont pas la même droite d'action : elles forment un **couple**, qui fait tourner le cadre. Son moment a pour valeur :
$$
\mathcal{M} = N\,B\,I\,S\,|\sin\theta|
$$
où $\theta$ est l'angle entre $\vec{B}$ et la **normale** au cadre.

- $\mathcal{M}$ est maximal si $\vec{B}$ est dans le plan du cadre ($\theta = 90°$).
- $\mathcal{M}$ est nul si le cadre est perpendiculaire à $\vec{B}$ ($\theta = 0°$) : le flux à travers le cadre est alors maximal, et l'équilibre est stable.

---

## 5. Applications

**Moteur à courant continu.** Un ensemble de cadres (le rotor) tourne dans le champ d'un aimant (le stator). Un **collecteur** inverse le courant dans chaque cadre à chaque demi-tour, pour que le couple garde toujours le même sens.

**Haut-parleur.** Une bobine, solidaire d'une membrane, est placée dans l'entrefer d'un aimant. Le courant variable envoyé par l'amplificateur produit une force variable : la membrane vibre et émet un son.

**Balance de Cotton.** Elle mesure un champ magnétique. Un fléau porte, d'un côté, un conducteur horizontal de longueur $\ell$ plongé dans le champ et, de l'autre, un plateau. On équilibre la force de Laplace avec une masse $m$. Si les deux bras sont égaux :
$$
B\,I\,\ell = m\,g \qquad\Longrightarrow\qquad B = \frac{mg}{I\,\ell}
$$

**Appareils magnétoélectriques.** Dans un galvanomètre, le couple de Laplace fait tourner un cadre jusqu'à ce qu'un ressort spiral l'équilibre : l'angle de rotation est proportionnel à $I$.

---

## À retenir

- $\vec{F} = I\,\vec{\ell} \wedge \vec{B}$ et $F = BI\ell|\sin\alpha|$, appliquée au milieu de la portion plongée dans le champ.
- Courants parallèles de même sens : attraction. De sens contraires : répulsion.
- Cadre : $\mathcal{M} = NBIS|\sin\theta|$, avec $\theta$ entre $\vec{B}$ et la normale.
- Balance de Cotton à bras égaux : $B = \dfrac{mg}{I\ell}$.

---

## Exercices d'application

On prend $g = 10\ \text{m}\cdot\text{s}^{-2}$ et $\mu_0 = 4\pi \cdot 10^{-7}$ SI.

**Exercice 1.** Une tige de $50$ g, de longueur utile $20$ cm, glisse sans frottement sur deux rails horizontaux. $B = 0{,}10$ T (vertical), $I = 10$ A. Calculer la force de Laplace, puis la vitesse de la tige après $50$ cm de parcours, sachant qu'elle part du repos et que $I$ est maintenu constant.

**Indices.**

- Force de Laplace : $F = BI\ell$ quand la tige est perpendiculaire au champ. Mets la longueur en mètres.
- Pour la vitesse, applique le théorème de l'énergie cinétique : quelles forces travaillent sur un trajet horizontal ?

**Exercice 2.** On incline les rails de l'exercice 1 d'un angle $\alpha$, le champ restant vertical. Pour quelle valeur de $\alpha$ la tige est-elle en équilibre ?

**Indices.**

- Dessine la tige vue de côté avec ses trois forces. Le champ est vertical : la force de Laplace est donc horizontale, pas parallèle aux rails.
- À l'équilibre, projette les forces le long des rails : la réaction disparaît et il reste une relation entre $F$, $P$ et $\tan\alpha$.

**Exercice 3.** Une balance de Cotton à bras égaux a un conducteur de $2{,}0$ cm parcouru par $5{,}0$ A. L'équilibre est obtenu avec une masse de $0{,}50$ g. Calculer $B$.

**Indices.**

- La balance a des bras égaux : à l'équilibre, la force de Laplace a la même intensité que le poids de la masse.
- Écris $BI\ell = mg$ et isole $B$, avec la masse en kg et la longueur en m.

**Exercice 4.** Un cadre carré de $5{,}0$ cm de côté comporte $100$ spires parcourues par $0{,}20$ A, dans un champ de $0{,}30$ T. Calculer le moment maximal du couple.

**Indices.**

- Le moment du couple est $\mathcal{M} = NBIS\sin\theta$. Pour quelle valeur de $\sin\theta$ est-il maximal ?
- Calcule la surface du carré en m² : $5{,}0$ cm $= 0{,}050$ m.

### Corrigés

**Exercice 1.** $F = 0{,}10 \times 10 \times 0{,}20 = 0{,}20$ N. Le poids et la réaction, verticaux, ne travaillent pas : $\dfrac{1}{2}mv^2 = Fd = 0{,}10$ J, donc $v = \sqrt{\dfrac{0{,}20}{0{,}050}} = 2{,}0\ \text{m}\cdot\text{s}^{-1}$.

**Exercice 2.** La tige subit $\vec{P}$ (vertical), $\vec{F}$ (horizontale, car $\vec{B}$ est vertical) et $\vec{R}$ (perpendiculaire aux rails). En projection le long des rails : $F\cos\alpha = P\sin\alpha$, donc $\tan\alpha = \dfrac{F}{P} = \dfrac{0{,}20}{0{,}50} = 0{,}40$ et $\alpha \approx 22°$. Il faut que $\vec{F}$ soit dirigée vers le haut de la pente.

**Exercice 3.** $B = \dfrac{0{,}50 \cdot 10^{-3} \times 10}{5{,}0 \times 0{,}020} = 5{,}0 \cdot 10^{-2}$ T.

**Exercice 4.** $\mathcal{M} = NBIS = 100 \times 0{,}30 \times 0{,}20 \times (0{,}050)^2 = 1{,}5 \cdot 10^{-2}\ \text{N}\cdot\text{m}$.
