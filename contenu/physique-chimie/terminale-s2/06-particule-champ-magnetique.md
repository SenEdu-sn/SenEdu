---
titre: Particule chargée dans un champ magnétique uniforme
slug: ts2-pc-particule-champ-magnetique-cours
genre: fiche_cours
acces: gratuit
statut: publiee
mode: generee_ia_relue
niveau: terminale
serie: s1, s2
matiere: physique-chimie
chapitre: particule-champ-magnetique
duree_minutes: 45
validateur: Omar Nguer
valide_le: 2026-12-26
sources: Programme officiel de sciences physiques, Terminales S1 et S2 (2008)
---

# Particule chargée dans un champ magnétique uniforme

Un champ magnétique dévie une particule chargée en mouvement, mais ne change pas la valeur de sa vitesse. Cette propriété sert à trier des isotopes, à accélérer des particules dans un cyclotron ou à guider un faisceau d'électrons.

**À la fin du chapitre, tu dois savoir :**

- déterminer les caractéristiques de la force de Lorentz ;
- démontrer que le mouvement est circulaire uniforme quand $\vec{v}_0 \perp \vec{B}$ ;
- calculer le rayon, la période et la déviation ;
- expliquer le spectrographe de masse, le cyclotron et le filtre de vitesse.

Données : $e = 1{,}6 \cdot 10^{-19}$ C ; masse du proton $m_p = 1{,}67 \cdot 10^{-27}$ kg ; unité de masse atomique $1\ \text{u} = 1{,}66 \cdot 10^{-27}$ kg.

---

## 1. Rappel : le produit vectoriel

Le **produit vectoriel** $\vec{w} = \vec{u} \wedge \vec{v}$ est un vecteur :
- **perpendiculaire** à la fois à $\vec{u}$ et à $\vec{v}$ ;
- de sens tel que le trièdre $(\vec{u}, \vec{v}, \vec{w})$ soit **direct** ;
- de valeur $w = u\,v\,|\sin(\vec{u}, \vec{v})|$.

Il est nul si $\vec{u}$ et $\vec{v}$ sont colinéaires.

**Règle des trois doigts de la main droite :** le pouce suivant $\vec{u}$, l'index suivant $\vec{v}$, le majeur donne $\vec{u} \wedge \vec{v}$.

---

## 2. Force de Lorentz

Une particule de charge $q$ et de vitesse $\vec{v}$, dans un champ $\vec{B}$, subit la **force magnétique de Lorentz** :
$$
\vec{F} = q\,\vec{v} \wedge \vec{B} \qquad\qquad F = |q|\,v\,B\,|\sin(\vec{v}, \vec{B})|
$$

- $\vec{F}$ est toujours **perpendiculaire à $\vec{v}$ et à $\vec{B}$**.
- Si $q > 0$, $\vec{F}$ a le sens de $\vec{v} \wedge \vec{B}$ ; si $q < 0$, elle a le sens **contraire**.
- $\vec{F} = \vec{0}$ si la particule est immobile, ou si $\vec{v}$ est parallèle à $\vec{B}$.

**Conséquence.** Comme $\vec{F} \perp \vec{v}$, la force magnétique ne travaille pas : l'énergie cinétique, donc la **valeur de la vitesse, reste constante**. Un champ magnétique dévie, mais n'accélère pas au sens courant du terme.

---

## 3. Nature du mouvement dans un champ uniforme

La particule entre dans un champ $\vec{B}$ uniforme avec $\vec{v}_0$ **perpendiculaire** à $\vec{B}$. Son poids est négligeable.

![Trajectoire circulaire d'une particule positive dans un champ magnétique perpendiculaire à la figure](/images/cours/p6-cercle.svg)

Dans le référentiel du laboratoire supposé galiléen : $q\,\vec{v} \wedge \vec{B} = m\vec{a}$.

1. **Mouvement plan.** $\vec{a}$ est perpendiculaire à $\vec{B}$, et $\vec{v}_0$ aussi : la vitesse n'a jamais de composante suivant $\vec{B}$. Le mouvement se fait dans le plan perpendiculaire à $\vec{B}$.
2. **Mouvement uniforme.** $\vec{a} \perp \vec{v}$, donc $a_t = \dfrac{dv}{dt} = 0$ et $v = v_0$.
3. **Mouvement circulaire.** L'accélération est normale : $\dfrac{|q|v_0B}{m} = \dfrac{v_0^2}{R}$, donc :
$$
R = \frac{m\,v_0}{|q|\,B}
$$
Toutes ces grandeurs sont constantes, donc $R$ l'est aussi : le mouvement est **circulaire uniforme**.

**Période :**
$$
T = \frac{2\pi R}{v_0} = \frac{2\pi m}{|q|\,B}
$$
Elle ne dépend **pas de la vitesse**.

> **Exemple.** Un proton entre à $2{,}0 \cdot 10^6\ \text{m}\cdot\text{s}^{-1}$ dans un champ de $0{,}50$ T. $R = \dfrac{1{,}67 \cdot 10^{-27} \times 2{,}0 \cdot 10^6}{1{,}6 \cdot 10^{-19} \times 0{,}50} \approx 4{,}2$ cm et $T \approx 1{,}3 \cdot 10^{-7}$ s.

---

## 4. Déflexion magnétique

Le champ n'existe que sur une largeur $\ell$. La particule y décrit un **arc de cercle**, puis sort et continue en **ligne droite**. L'angle de déviation $\alpha$ vérifie :
$$
\sin\alpha = \frac{\ell}{R} = \frac{|q|B\ell}{mv_0}
$$

**Si la déviation est faible,** $\sin\alpha \approx \tan\alpha \approx \alpha$. Sur un écran situé à la distance $D$ (grande devant $\ell$) :
$$
Y \approx D\,\frac{|q|B\ell}{mv_0}
$$
La déviation est proportionnelle à $B$, donc à l'intensité dans les bobines. C'était le principe des anciens téléviseurs à tube.

---

## 5. Spectrographe de masse

Il sépare les **isotopes** d'un élément. Trois étapes :
1. **Ionisation** : on obtient des ions de même charge $q$ et de masses différentes.
2. **Accélération** par une tension $U$, à partir du repos : $\dfrac{1}{2}mv^2 = |q|U$.
3. **Déviation** : les ions décrivent un demi-cercle dans un champ $\vec{B}$, puis frappent un détecteur.

En remplaçant $v$ dans $R$ :
$$
R = \frac{1}{B}\sqrt{\frac{2mU}{|q|}}
$$
L'ion le plus lourd a le plus grand rayon. La distance entre deux points d'impact est $d = 2(R_2 - R_1)$.

> **Exemple.** Des ions $^{35}\text{Cl}^-$ et $^{37}\text{Cl}^-$ sont accélérés sous $U = 1\,000$ V, puis déviés par $B = 0{,}20$ T.
> - $R_1 = \dfrac{1}{0{,}20}\sqrt{\dfrac{2 \times 35 \times 1{,}66 \cdot 10^{-27} \times 1\,000}{1{,}6 \cdot 10^{-19}}} \approx 13{,}47$ cm.
> - $R_2 = R_1\sqrt{\dfrac{37}{35}} \approx 13{,}85$ cm.
> - $d = 2(R_2 - R_1) \approx 0{,}76$ cm.

---

## 6. Cyclotron et filtre de vitesse

**Cyclotron.** Deux demi-boîtes creuses (les « dés ») sont placées dans un champ $\vec{B}$ uniforme. Dans chaque dé, l'ion décrit un demi-cercle. Entre les dés, une tension alternative l'**accélère** à chaque passage. Le rayon augmente, mais la durée d'un demi-tour $\dfrac{\pi m}{|q|B}$ reste **la même** : il suffit que la tension change de signe à ce rythme, soit à la fréquence $f = \dfrac{|q|B}{2\pi m}$. Si $R_m$ est le rayon maximal, l'énergie cinétique finale est :
$$
E_C = \frac{q^2B^2R_m^2}{2m}
$$

**Filtre de vitesse.** On superpose un champ $\vec{E}$ et un champ $\vec{B}$ perpendiculaires entre eux et à la vitesse, de façon que les deux forces soient opposées. Seules les particules pour lesquelles elles se compensent passent en ligne droite : $|q|E = |q|vB$, donc :
$$
v = \frac{E}{B}
$$

> **Exemple.** Avec $E = 1{,}0 \cdot 10^4\ \text{V}\cdot\text{m}^{-1}$ et $B = 0{,}050$ T, seules passent les particules de vitesse $2{,}0 \cdot 10^5\ \text{m}\cdot\text{s}^{-1}$, quelles que soient leur charge et leur masse.

---

## À retenir

- $\vec{F} = q\,\vec{v} \wedge \vec{B}$, perpendiculaire à $\vec{v}$ : elle ne travaille pas, et $v$ est constante.
- Si $\vec{v}_0 \perp \vec{B}$ uniforme : mouvement circulaire uniforme, $R = \dfrac{mv_0}{|q|B}$ et $T = \dfrac{2\pi m}{|q|B}$.
- Spectrographe : $R = \dfrac{1}{B}\sqrt{\dfrac{2mU}{|q|}}$.
- Filtre de vitesse : $v = \dfrac{E}{B}$.
- Champ électrique : trajectoire parabolique, vitesse variable. Champ magnétique : trajectoire circulaire, vitesse constante.

---

## Exercices d'application

**Exercice 1.** Un électron ($m_e = 9{,}1 \cdot 10^{-31}$ kg) entre à $1{,}0 \cdot 10^7\ \text{m}\cdot\text{s}^{-1}$, perpendiculairement à un champ de $2{,}0 \cdot 10^{-3}$ T.
1. Calculer la force magnétique, et la comparer au poids.
2. Calculer le rayon de la trajectoire.

**Indices.**

- 1) La vitesse est perpendiculaire au champ, donc $F = |q|vB$. Calcule aussi $P = mg$ pour comparer les puissances de $10$.
- 2) Le mouvement est circulaire uniforme : écris $|q|vB = m\dfrac{v^2}{R}$ et isole $R$.

**Exercice 2.** Dans un spectrographe, des ions $^{6}\text{Li}^+$ et $^{7}\text{Li}^+$ partent du repos et sont accélérés par la même tension. Le rayon de la trajectoire des ions $^{6}\text{Li}^+$ est $20{,}0$ cm. Calculer celui des ions $^{7}\text{Li}^+$, puis la distance entre les points d'impact.

**Indices.**

- Avec la même tension d'accélération, $\dfrac{1}{2}mv^2 = eU$. Remplace $v$ dans $R = \dfrac{mv}{eB}$ : comment $R$ dépend-il de la masse ?
- Fais le rapport $\dfrac{R_7}{R_6}$, sans calculer $U$ ni $B$. Les ions décrivent un demi-cercle : les impacts sont séparés par la différence des **diamètres**.

**Exercice 3.** Un cyclotron accélère des protons. $B = 1{,}5$ T et $R_m = 40$ cm.
1. Calculer la fréquence de la tension.
2. Calculer l'énergie cinétique maximale, en MeV.

**Indices.**

- 1) La fréquence de la tension est égale à la fréquence de rotation du proton : $T = \dfrac{2\pi m}{qB}$ et $f = \dfrac{1}{T}$.
- 2) La vitesse est maximale quand le rayon vaut $R_m$ : $v = \dfrac{qBR_m}{m}$. Calcule $E_C$ en joules, puis convertis ($1$ MeV $= 1{,}6 \cdot 10^{-13}$ J).

### Corrigés

**Exercice 1.**
1. $F = evB = 1{,}6 \cdot 10^{-19} \times 1{,}0 \cdot 10^7 \times 2{,}0 \cdot 10^{-3} = 3{,}2 \cdot 10^{-15}$ N. Le poids vaut environ $9 \cdot 10^{-30}$ N : il est bien négligeable.
2. $R = \dfrac{m_ev}{eB} = \dfrac{9{,}1 \cdot 10^{-24}}{3{,}2 \cdot 10^{-22}} \approx 2{,}8 \cdot 10^{-2}$ m, soit $2{,}8$ cm.

**Exercice 2.** $R$ est proportionnel à $\sqrt{m}$ : $R_7 = 20{,}0 \times \sqrt{\dfrac{7}{6}} \approx 21{,}6$ cm. La distance est $2 \times 1{,}6 = 3{,}2$ cm.

**Exercice 3.**
1. $f = \dfrac{eB}{2\pi m_p} = \dfrac{1{,}6 \cdot 10^{-19} \times 1{,}5}{2\pi \times 1{,}67 \cdot 10^{-27}} \approx 2{,}3 \cdot 10^7$ Hz.
2. $E_C = \dfrac{(1{,}6 \cdot 10^{-19} \times 1{,}5 \times 0{,}40)^2}{2 \times 1{,}67 \cdot 10^{-27}} \approx 2{,}76 \cdot 10^{-12}$ J, soit environ $17$ MeV.
