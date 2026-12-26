---
titre: Cinématique du point
slug: ts1-pc-cinematique-point-cours
genre: fiche_cours
acces: gratuit
statut: publiee
mode: generee_ia_relue
niveau: terminale
serie: s1
matiere: physique-chimie
chapitre: cinematique-point
duree_minutes: 50
validateur: Omar Nguer
valide_le: 2026-12-26
sources: Programme officiel de sciences physiques, Terminales S1 et S2 (2008)
---

# Cinématique du point

La cinématique décrit les mouvements **sans chercher leurs causes** : où est le mobile, à quelle vitesse va-t-il, comment cette vitesse change-t-elle ? Les causes (les forces) viendront au chapitre suivant. C'est Galilée qui, au XVIIe siècle, a fondé cette étude en mesurant la chute des corps. Tout ce qui suit (projectiles, satellites, oscillateurs) repose sur les outils de ce chapitre.

**À la fin du chapitre, tu dois savoir :**

- choisir un référentiel et repérer un point (coordonnées cartésiennes, polaires, abscisse curviligne) ;
- obtenir les vecteurs vitesse et accélération par dérivation ;
- utiliser les accélérations tangentielle et normale ;
- appliquer la loi de composition des vitesses ;
- établir et exploiter les lois horaires des mouvements rectilignes et circulaires ;
- étudier un mouvement circulaire sinusoïdal (propre à la S1).

---

## 1. Référentiel et relativité du mouvement

Un **mobile** est un corps en mouvement. Dans ce chapitre, on l'assimile à un **point** $M$.

Le mouvement est **relatif** : un passager assis dans un car est immobile par rapport au car, mais en mouvement par rapport à la route. Il faut donc toujours préciser le **référentiel**, c'est-à-dire le solide de référence par rapport auquel on étudie le mouvement, muni d'une horloge pour mesurer le temps.

| Référentiel | Solide de référence | Utilisé pour |
|---|---|---|
| Terrestre (ou du laboratoire) | le sol, la salle | une voiture, une balle, un pendule |
| Géocentrique | le centre de la Terre et des étoiles lointaines | la Lune, les satellites |
| Héliocentrique | le centre du Soleil et des étoiles lointaines | les planètes |

La **trajectoire** est l'ensemble des positions successives du mobile. Elle dépend, elle aussi, du référentiel.

---

## 2. Repérer un point

![Point M repéré par ses coordonnées cartésiennes x et y, et par ses coordonnées polaires r et thêta](/images/cours/p1-reperage.svg)

**Coordonnées cartésiennes.** Dans un repère orthonormé $(O\,;\vec{i}, \vec{j}, \vec{k})$, le **vecteur position** est :
$$
\overrightarrow{OM} = x\,\vec{i} + y\,\vec{j} + z\,\vec{k}
$$
Les fonctions $x(t)$, $y(t)$ et $z(t)$ sont les **lois horaires** (ou équations horaires) du mouvement. En éliminant $t$ entre elles, on obtient l'**équation de la trajectoire**.

**Coordonnées polaires.** Dans un plan, on peut repérer $M$ par la distance $r = OM$ et l'angle $\theta = \left(\vec{i}, \overrightarrow{OM}\right)$, avec :
$$
x = r\cos\theta \qquad\qquad y = r\sin\theta
$$

**Abscisse curviligne.** Si la trajectoire est connue, on l'oriente et on choisit un point origine $A$. L'abscisse curviligne $s$ est la mesure algébrique de l'arc $\overset{\frown}{AM}$. Sur un cercle de rayon $R$, avec $\theta$ en radians :
$$
s = R\,\theta
$$

---

## 3. Vecteur vitesse

La **vitesse moyenne** entre deux instants est la distance parcourue divisée par la durée. La **vitesse instantanée** s'obtient en prenant une durée infiniment petite.

**Définition.** Le vecteur vitesse est la dérivée du vecteur position par rapport au temps :
$$
\vec{v} = \frac{d\overrightarrow{OM}}{dt} = \dot{x}\,\vec{i} + \dot{y}\,\vec{j} + \dot{z}\,\vec{k}
$$
La notation $\dot{x}$ signifie $\dfrac{dx}{dt}$, la dérivée de $x$ par rapport au temps.

**Caractéristiques de $\vec{v}$ :**
- il est **tangent à la trajectoire** ;
- il a le **sens du mouvement** ;
- sa valeur est $v = \sqrt{\dot{x}^2 + \dot{y}^2 + \dot{z}^2} = \left|\dfrac{ds}{dt}\right|$, en $\text{m}\cdot\text{s}^{-1}$.

Pour convertir : $1\ \text{m}\cdot\text{s}^{-1} = 3{,}6\ \text{km}\cdot\text{h}^{-1}$.

---

## 4. Vecteur accélération

L'accélération mesure la variation du vecteur vitesse.

**Accélération moyenne** entre $t_1$ et $t_2$ : $\vec{a}_m = \dfrac{\vec{v}_2 - \vec{v}_1}{t_2 - t_1}$.

**Accélération instantanée :**
$$
\vec{a} = \frac{d\vec{v}}{dt} = \ddot{x}\,\vec{i} + \ddot{y}\,\vec{j} + \ddot{z}\,\vec{k} \qquad \text{en } \text{m}\cdot\text{s}^{-2}
$$

**Accélérations tangentielle et normale.** En un point où la trajectoire a pour rayon de courbure $R$, on décompose $\vec{a} = \vec{a}_t + \vec{a}_n$ :
$$
a_t = \frac{dv}{dt} \qquad\qquad a_n = \frac{v^2}{R} \qquad\qquad a = \sqrt{a_t^2 + a_n^2}
$$

![Vecteur vitesse tangent à la trajectoire et vecteur accélération décomposé en une composante tangentielle et une composante normale dirigée vers le centre de courbure](/images/cours/p1-acceleration.svg)

- $a_t$ traduit la variation de la **valeur** de la vitesse ;
- $a_n$ traduit le changement de **direction**. $\vec{a}_n$ est toujours dirigée vers l'intérieur de la courbe.

**Attention :** un mobile qui tourne à vitesse constante a une accélération, puisque la direction de $\vec{v}$ change.

**Mouvement accéléré ou retardé.** On regarde le signe du produit scalaire $\vec{v}\cdot\vec{a}$ :
- $\vec{v}\cdot\vec{a} > 0$ : mouvement **accéléré** ;
- $\vec{v}\cdot\vec{a} < 0$ : mouvement **retardé** ;
- $\vec{v}\cdot\vec{a} = 0$ à chaque instant : mouvement **uniforme**.

> **Exemple.** Un mobile a pour lois horaires $x = 2t$ et $y = t^2$ (en mètres, $t \geq 0$ en secondes).
> - **Trajectoire :** $t = \dfrac{x}{2}$, donc $y = \dfrac{x^2}{4}$ avec $x \geq 0$ : c'est une portion de parabole.
> - **Vitesse :** $\vec{v} = 2\,\vec{i} + 2t\,\vec{j}$. À $t = 1$ s, $v = \sqrt{4 + 4} = 2\sqrt{2} \approx 2{,}83\ \text{m}\cdot\text{s}^{-1}$.
> - **Accélération :** $\vec{a} = 2\,\vec{j}$, donc $a = 2\ \text{m}\cdot\text{s}^{-2}$, constante.
> - **Composantes à $t = 1$ s :** $v = 2\sqrt{1 + t^2}$, donc $a_t = \dfrac{dv}{dt} = \dfrac{2t}{\sqrt{1 + t^2}} = \sqrt{2} \approx 1{,}41\ \text{m}\cdot\text{s}^{-2}$. Puis $a_n = \sqrt{a^2 - a_t^2} = \sqrt{4 - 2} = \sqrt{2} \approx 1{,}41\ \text{m}\cdot\text{s}^{-2}$.
> - **Rayon de courbure :** $R = \dfrac{v^2}{a_n} = \dfrac{8}{\sqrt{2}} \approx 5{,}7$ m.

---

## 5. Composition des vitesses

Un mobile $M$ se déplace par rapport à un référentiel $\mathcal{R}'$ (un bateau, un train), lui-même en **translation** par rapport à un référentiel $\mathcal{R}$ (le sol). Alors :
$$
\vec{v}_{M/\mathcal{R}} = \vec{v}_{M/\mathcal{R}'} + \vec{v}_{\mathcal{R}'/\mathcal{R}}
$$
On dit aussi : vitesse absolue = vitesse relative + vitesse d'entraînement. C'est une relation **vectorielle** : on ne peut additionner les valeurs que si les vecteurs ont même direction et même sens.

> **Exemple 1 (la pirogue).** Une pirogue traverse un bras de fleuve de largeur $100$ m. Elle avance perpendiculairement à la rive à $2{,}0\ \text{m}\cdot\text{s}^{-1}$ par rapport à l'eau, et le courant est de $1{,}5\ \text{m}\cdot\text{s}^{-1}$.
> - Par rapport à la rive : $v = \sqrt{2{,}0^2 + 1{,}5^2} = 2{,}5\ \text{m}\cdot\text{s}^{-1}$.
> - Durée de la traversée : $\dfrac{100}{2{,}0} = 50$ s. Pendant ce temps, elle dérive de $1{,}5 \times 50 = 75$ m vers l'aval.
>
> **Exemple 2 (la fusée).** Une fusée monte à $1\,000\ \text{m}\cdot\text{s}^{-1}$ par rapport au sol. Elle éjecte ses gaz vers le bas à $2\,500\ \text{m}\cdot\text{s}^{-1}$ par rapport à elle. Sur un axe orienté vers le haut, la vitesse des gaz par rapport au sol est $-2\,500 + 1\,000 = -1\,500\ \text{m}\cdot\text{s}^{-1}$ : ils descendent à $1\,500\ \text{m}\cdot\text{s}^{-1}$.

---

## 6. Mouvements rectilignes uniforme et uniformément varié

La trajectoire est une droite, qu'on prend comme axe $(Ox)$. On note $x_0$ et $v_0$ la position et la vitesse à $t = 0$ : ce sont les **conditions initiales**.

| | Rectiligne uniforme (MRU) | Rectiligne uniformément varié (MRUV) |
|---|---|---|
| Accélération | $a = 0$ | $a$ constante, non nulle |
| Vitesse | $v = v_0$ constante | $v = at + v_0$ |
| Position | $x = v_0 t + x_0$ | $x = \dfrac{1}{2}at^2 + v_0 t + x_0$ |

*D'où viennent ces formules ?* La vitesse est une **primitive** de l'accélération, et la position est une primitive de la vitesse. À chaque fois, la constante est fixée par les conditions initiales.

**Relation indépendante du temps (MRUV)**, entre deux positions $x_1$ et $x_2$ :
$$
v_2^2 - v_1^2 = 2a\,(x_2 - x_1)
$$

Ici $v$ et $a$ sont des valeurs **algébriques** : leur signe dépend de l'orientation de l'axe. Le mouvement est accéléré si $a$ et $v$ sont de même signe, retardé s'ils sont de signes contraires.

> **Exemple.** Une voiture démarre et atteint $90\ \text{km}\cdot\text{h}^{-1}$ en $10$ s, avec une accélération constante. Elle freine ensuite avec $a = -5{,}0\ \text{m}\cdot\text{s}^{-2}$ jusqu'à l'arrêt.
> - $90\ \text{km}\cdot\text{h}^{-1} = 25\ \text{m}\cdot\text{s}^{-1}$, donc $a = \dfrac{25}{10} = 2{,}5\ \text{m}\cdot\text{s}^{-2}$.
> - Distance de démarrage : $\dfrac{1}{2} \times 2{,}5 \times 10^2 = 125$ m.
> - Distance de freinage : $0^2 - 25^2 = 2 \times (-5{,}0) \times d$, donc $d = \dfrac{625}{10} = 62{,}5$ m.

---

## 7. Mouvement rectiligne sinusoïdal

Le mobile oscille sur un segment, de part et d'autre du centre $O$. Sa loi horaire est :
$$
x = X_m\cos(\omega t + \varphi)
$$

- $X_m$ est l'**amplitude** (en m). Le segment parcouru a pour longueur $2X_m$.
- $\omega$ est la **pulsation** (en $\text{rad}\cdot\text{s}^{-1}$), avec $T = \dfrac{2\pi}{\omega}$ la **période** (en s) et $f = \dfrac{1}{T}$ la **fréquence** (en Hz).
- $\omega t + \varphi$ est la **phase**, et $\varphi$ la **phase à l'origine** (en rad).

En dérivant deux fois :
$$
v = -\omega X_m\sin(\omega t + \varphi) \qquad\qquad a = -\omega^2 X_m\cos(\omega t + \varphi) = -\omega^2 x
$$

La relation $a = -\omega^2 x$, qui s'écrit aussi $\ddot{x} + \omega^2 x = 0$, **caractérise** le mouvement sinusoïdal.

![Courbes de x, v et a en fonction du temps sur deux périodes, pour une phase à l'origine nulle](/images/cours/p1-sinusoidal.svg)

- Au centre ($x = 0$) : la vitesse est maximale, $v_{max} = \omega X_m$, et l'accélération est nulle.
- Aux extrémités ($x = \pm X_m$) : la vitesse est nulle et l'accélération est maximale, $a_{max} = \omega^2 X_m$.

**Trouver $\varphi$.** On utilise les conditions initiales : $x(0)$ donne $\cos\varphi$, et le signe de $v(0)$ donne le signe de $\sin\varphi$, car $v(0) = -\omega X_m\sin\varphi$.

> **Exemple.** Un mobile oscille avec $X_m = 4{,}0$ cm et $T = 2{,}0$ s. À $t = 0$, il passe en $x = 2{,}0$ cm dans le sens positif.
> - $\omega = \dfrac{2\pi}{2{,}0} = \pi\ \text{rad}\cdot\text{s}^{-1}$.
> - $\cos\varphi = \dfrac{2{,}0}{4{,}0} = \dfrac{1}{2}$, donc $\varphi = \dfrac{\pi}{3}$ ou $-\dfrac{\pi}{3}$. Comme $v(0) > 0$, on a $\sin\varphi < 0$, donc $\varphi = -\dfrac{\pi}{3}$.
> - Loi horaire : $x = 4{,}0\cos\left(\pi t - \dfrac{\pi}{3}\right)$, avec $x$ en cm et $t$ en s.

---

## 8. Mouvement circulaire uniforme

Le mobile décrit un cercle de rayon $R$ à vitesse de valeur constante. On repère sa position par l'angle $\theta$.

**Vitesse angulaire :** $\omega = \dfrac{d\theta}{dt}$, en $\text{rad}\cdot\text{s}^{-1}$. Comme $s = R\theta$ :
$$
v = R\,\omega
$$

**Lois horaires :** $\theta = \omega t + \theta_0$ et $s = vt + s_0$.

**Période et fréquence :** $T = \dfrac{2\pi}{\omega} = \dfrac{2\pi R}{v}$ et $f = \dfrac{1}{T}$. Pour une fréquence de rotation $N$ en tours par minute : $\omega = \dfrac{2\pi N}{60}$.

**Accélération.** Comme $v$ est constante, $a_t = 0$. L'accélération est uniquement normale : elle est **centripète**, c'est-à-dire dirigée vers le centre du cercle, avec :
$$
a = \frac{v^2}{R} = R\,\omega^2
$$

> **Exemple.** Une grande roue de rayon $10$ m fait un tour en $40$ s.
> - $\omega = \dfrac{2\pi}{40} \approx 0{,}157\ \text{rad}\cdot\text{s}^{-1}$ et $v = R\omega \approx 1{,}57\ \text{m}\cdot\text{s}^{-1}$.
> - $a = R\omega^2 \approx 0{,}25\ \text{m}\cdot\text{s}^{-2}$, dirigée vers le centre de la roue.

---

## 9. Mouvement circulaire uniformément varié

Ici, l'**accélération angulaire** $\ddot{\theta} = \dfrac{d\omega}{dt}$ (en $\text{rad}\cdot\text{s}^{-2}$) est constante. Les formules sont celles du MRUV, en remplaçant $x$ par $\theta$, $v$ par $\omega$ et $a$ par $\ddot{\theta}$ :
$$
\omega = \ddot{\theta}\,t + \omega_0 \qquad \theta = \frac{1}{2}\ddot{\theta}\,t^2 + \omega_0 t + \theta_0 \qquad \omega_2^2 - \omega_1^2 = 2\ddot{\theta}\,(\theta_2 - \theta_1)
$$

L'accélération a deux composantes : $a_t = R\,\ddot{\theta}$, constante, et $a_n = R\,\omega^2$, qui varie avec la vitesse.

Pour passer d'un angle à un nombre de tours : $n = \dfrac{\theta}{2\pi}$.

> **Exemple.** Un ventilateur, initialement arrêté, atteint $300$ tours par minute en $5{,}0$ s, avec une accélération angulaire constante.
> - $\omega = \dfrac{2\pi \times 300}{60} = 10\pi \approx 31{,}4\ \text{rad}\cdot\text{s}^{-1}$.
> - $\ddot{\theta} = \dfrac{10\pi}{5{,}0} = 2\pi \approx 6{,}28\ \text{rad}\cdot\text{s}^{-2}$.
> - $\theta = \dfrac{1}{2} \times 2\pi \times 5{,}0^2 = 25\pi$ rad, soit $n = \dfrac{25\pi}{2\pi} = 12{,}5$ tours.

---

## 10. Mouvement circulaire sinusoïdal

C'est le mouvement d'un balancier d'horloge ou d'une balançoire : le mobile va et vient sur un **arc de cercle** de rayon $R$. Sa position angulaire est une fonction sinusoïdale du temps :
$$
\theta = \theta_m\cos(\omega_0 t + \varphi)
$$
- $\theta_m$ est l'**amplitude angulaire**, en radians ;
- $\omega_0$ est la **pulsation**, en $\text{rad}\cdot\text{s}^{-1}$, avec $T_0 = \dfrac{2\pi}{\omega_0}$ ;
- $\varphi$ est la phase à l'origine.

**Ne confonds pas** la pulsation $\omega_0$, qui est constante, avec la **vitesse angulaire** $\dot{\theta}$, qui change à chaque instant.

**Vitesse et accélération angulaires.** On dérive par rapport au temps :
$$
\dot{\theta} = -\omega_0\theta_m\sin(\omega_0 t + \varphi) \qquad\qquad \ddot{\theta} = -\omega_0^2\theta_m\cos(\omega_0 t + \varphi) = -\omega_0^2\,\theta
$$
La relation $\ddot{\theta} + \omega_0^2\,\theta = 0$ **caractérise** ce mouvement.

**Avec l'abscisse curviligne.** Comme $s = R\theta$ : $v = R\,\dot{\theta}$, $a_t = R\,\ddot{\theta}$ et $a_n = R\,\dot{\theta}^2$.

| Position | Vitesse | $a_t$ | $a_n$ |
|---|---|---|---|
| Milieu de l'arc ($\theta = 0$) | maximale : $R\omega_0\theta_m$ | $0$ | maximale : $R\omega_0^2\theta_m^2$ |
| Extrémités ($\theta = \pm\theta_m$) | nulle | maximale en valeur : $R\omega_0^2\theta_m$ | $0$ |

> **Exemple.** Un point d'un balancier est à $1{,}0$ m de l'axe. Il oscille avec une amplitude de $0{,}20$ rad et une période de $2{,}0$ s.
> - $\omega_0 = \dfrac{2\pi}{2{,}0} = \pi \approx 3{,}14\ \text{rad}\cdot\text{s}^{-1}$.
> - Vitesse maximale : $v = R\omega_0\theta_m = 1{,}0 \times \pi \times 0{,}20 \approx 0{,}63\ \text{m}\cdot\text{s}^{-1}$.
> - Au milieu, l'accélération est normale : $a_n = \dfrac{v^2}{R} \approx 0{,}39\ \text{m}\cdot\text{s}^{-2}$. Aux extrémités, elle est tangentielle : $a_t = R\omega_0^2\theta_m \approx 2{,}0\ \text{m}\cdot\text{s}^{-2}$.

---

## À retenir

- Un mouvement se décrit toujours **dans un référentiel** donné.
- $\vec{v} = \dfrac{d\overrightarrow{OM}}{dt}$, tangent à la trajectoire. $\vec{a} = \dfrac{d\vec{v}}{dt}$.
- $a_t = \dfrac{dv}{dt}$ (la valeur change), $a_n = \dfrac{v^2}{R}$ (la direction change).
- $\vec{v}\cdot\vec{a} > 0$ : accéléré ; $\vec{v}\cdot\vec{a} < 0$ : retardé.
- MRUV : $v = at + v_0$, $x = \dfrac{1}{2}at^2 + v_0 t + x_0$, $v_2^2 - v_1^2 = 2a(x_2 - x_1)$.
- Sinusoïdal : $x = X_m\cos(\omega t + \varphi)$, $a = -\omega^2 x$, $v_{max} = \omega X_m$, $T = \dfrac{2\pi}{\omega}$.
- Circulaire uniforme : $v = R\omega$ et $a = \dfrac{v^2}{R} = R\omega^2$, dirigée vers le centre.
- Circulaire uniformément varié : mêmes formules que le MRUV, avec les grandeurs angulaires.
- Circulaire sinusoïdal : $\theta = \theta_m\cos(\omega_0 t + \varphi)$, $\ddot{\theta} = -\omega_0^2\theta$, $v = R\dot{\theta}$, $a_t = R\ddot{\theta}$, $a_n = R\dot{\theta}^2$.

---

## Exercices d'application

**Exercice 1.** Un mobile se déplace sur un axe $(Ox)$ selon la loi $x = 2t^2 - 8t + 6$ ($x$ en m, $t \geq 0$ en s).
1. Déterminer sa vitesse et son accélération. Quelle est la nature du mouvement ?
2. À quel instant et à quelle position le mobile fait-il demi-tour ?
3. Préciser les phases où le mouvement est retardé, puis accéléré.
4. Quelle distance parcourt-il entre $t = 0$ et $t = 3$ s ?

**Indices.**

- 1) La vitesse est la dérivée de $x$ par rapport au temps, et l'accélération est la dérivée de la vitesse.
- 2) Au moment du demi-tour, la vitesse s'annule. 3) Compare les signes de $v$ et de $a$ : même signe, le mouvement est accéléré ; signes contraires, il est retardé.
- 4) Le mobile revient sur ses pas : calcule séparément la distance avant le demi-tour et la distance après, puis additionne.

**Exercice 2.** Un taxi roulant à la vitesse constante de $15\ \text{m}\cdot\text{s}^{-1}$ dépasse une moto à l'arrêt. À cet instant, la moto démarre dans le même sens, avec une accélération constante de $3{,}0\ \text{m}\cdot\text{s}^{-2}$. Où et quand la moto rattrape-t-elle le taxi ? Quelle est alors sa vitesse ?

**Indices.**

- Prends comme origine le lieu et l'instant du dépassement, puis écris une loi horaire pour chaque véhicule : l'un a une vitesse constante, l'autre une accélération constante.
- La moto rattrape le taxi quand les deux abscisses sont égales. Écarte la solution $t = 0$, puis calcule $v = at$.

**Exercice 3.** Un mobile décrit un segment de $8{,}0$ cm d'un mouvement sinusoïdal. Il effectue $5$ oscillations en $10$ s. À $t = 0$, il passe par le centre du segment dans le sens positif.
1. Déterminer l'amplitude, la période et la pulsation, puis la loi horaire.
2. Calculer la vitesse maximale et l'accélération maximale.
3. À quel instant passe-t-il pour la première fois en $x = +2{,}0$ cm ?

**Indices.**

- 1) L'amplitude est la moitié du segment. La période est la durée d'une seule oscillation, et $\omega = \dfrac{2\pi}{T}$. Pour la phase, utilise $x(0) = 0$ et $v(0) > 0$.
- 2) $v_{max} = \omega X_m$ et $a_{max} = \omega^2X_m$. 3) Remplace $x$ par $2{,}0$ dans la loi horaire et prends la plus petite solution positive.

**Exercice 4.** Un disque tourne à $45$ tours par minute.
1. Calculer la vitesse et l'accélération d'un point situé à $15$ cm de l'axe.
2. On coupe le moteur : le disque s'arrête après $3$ tours, d'un mouvement uniformément retardé. Calculer l'accélération angulaire et la durée du freinage.

**Indices.**

- 1) Convertis d'abord en rad/s : un tour vaut $2\pi$ rad et une minute $60$ s. Ensuite, $v = R\omega$ et $a = R\omega^2$.
- 2) Convertis $3$ tours en radians. Utilise $\omega_f^2 - \omega_i^2 = 2\ddot{\theta}\,\Delta\theta$, puis $\omega = \ddot{\theta}\,t + \omega_i$ avec une vitesse finale nulle.

**Exercice 5.** Un mobile a pour lois horaires $x = 3t$ et $y = -5t^2 + 4t$ (en m, $t \geq 0$ en s).
1. Donner l'équation de la trajectoire.
2. Calculer $v$, $a$, $a_t$ et $a_n$ à $t = 0$, puis le rayon de courbure.
3. Mêmes questions au point le plus haut de la trajectoire.

**Indices.**

- 1) Exprime $t$ en fonction de $x$, puis remplace dans $y$.
- 2) Dérive $x$ et $y$ pour avoir $\vec{v}$, puis $\vec{a}$. La composante $a_t$ est la projection de $\vec{a}$ sur la direction de $\vec{v}$, puis $a^2 = a_t^2 + a_n^2$ et $a_n = \dfrac{v^2}{R}$.
- 3) Au point le plus haut, la composante verticale de la vitesse est nulle. Quelle est alors la direction de $\vec{v}$ ? Et celle de $\vec{a}$ ?

**Exercice 6.** Une petite bille accrochée à un fil de $50$ cm décrit un arc de cercle d'un mouvement circulaire sinusoïdal, d'amplitude $0{,}10$ rad. Elle effectue $20$ oscillations en $28{,}4$ s. À $t = 0$, elle est à l'extrémité de l'arc où $\theta = +\theta_m$.
1. Calculer la période et la pulsation, puis écrire la loi horaire $\theta(t)$.
2. Calculer la vitesse de la bille à son passage au point le plus bas.
3. Donner la direction, le sens et la valeur de l'accélération au point le plus bas, puis à l'extrémité de l'arc.

**Indices.**

- 1) Attention, $28{,}4$ s est la durée de $20$ oscillations. Pour la phase, remplace $t$ par $0$ dans la loi horaire.
- 2) Au point le plus bas, la vitesse angulaire est maximale : $\dot{\theta}_{max} = \omega_0\theta_m$. 3) Calcule séparément $a_t = R\ddot{\theta}$ et $a_n = R\dot{\theta}^2$ : dans chaque position, l'une des deux est nulle.

### Corrigés

**Exercice 1.**
1. $v = \dot{x} = 4t - 8$ et $a = \ddot{x} = 4\ \text{m}\cdot\text{s}^{-2}$. L'accélération est constante et la trajectoire est une droite : c'est un mouvement rectiligne uniformément varié.
2. Au demi-tour, $v = 0$, donc $t = 2$ s, et $x(2) = 8 - 16 + 6 = -2$ m.
3. Pour $0 \leq t < 2$ s, $v < 0$ et $a > 0$ : mouvement retardé. Pour $t > 2$ s, $v > 0$ et $a > 0$ : mouvement accéléré.
4. $x(0) = 6$ m, $x(2) = -2$ m et $x(3) = 18 - 24 + 6 = 0$ m. La distance est $8 + 2 = 10$ m. Attention : le déplacement $x(3) - x(0) = -6$ m n'est pas la distance parcourue, à cause du demi-tour.

**Exercice 2.** On prend comme origine le point de dépassement et l'instant du dépassement. Taxi : $x_1 = 15t$. Moto : $x_2 = \dfrac{1}{2} \times 3{,}0\,t^2 = 1{,}5t^2$. Au rattrapage, $1{,}5t^2 = 15t$ avec $t \neq 0$, donc $t = 10$ s et $x = 150$ m. La vitesse de la moto est alors $v = 3{,}0 \times 10 = 30\ \text{m}\cdot\text{s}^{-1}$, soit $108\ \text{km}\cdot\text{h}^{-1}$.

**Exercice 3.**
1. $X_m = \dfrac{8{,}0}{2} = 4{,}0$ cm, $T = \dfrac{10}{5} = 2{,}0$ s et $\omega = \dfrac{2\pi}{T} = \pi\ \text{rad}\cdot\text{s}^{-1}$. À $t = 0$ : $x = 0$ donne $\cos\varphi = 0$, et $v > 0$ donne $\sin\varphi < 0$, donc $\varphi = -\dfrac{\pi}{2}$. Ainsi $x = 4{,}0\cos\left(\pi t - \dfrac{\pi}{2}\right) = 4{,}0\sin(\pi t)$, en cm.
2. $v_{max} = \omega X_m = 4{,}0\pi \approx 12{,}6\ \text{cm}\cdot\text{s}^{-1}$ et $a_{max} = \omega^2 X_m = 4{,}0\pi^2 \approx 39{,}5\ \text{cm}\cdot\text{s}^{-2}$.
3. $\sin(\pi t) = \dfrac{1}{2}$, et la plus petite solution positive vérifie $\pi t = \dfrac{\pi}{6}$, donc $t = \dfrac{1}{6} \approx 0{,}17$ s.

**Exercice 4.**
1. $\omega = \dfrac{2\pi \times 45}{60} = 1{,}5\pi \approx 4{,}71\ \text{rad}\cdot\text{s}^{-1}$. Donc $v = R\omega = 0{,}15 \times 4{,}71 \approx 0{,}71\ \text{m}\cdot\text{s}^{-1}$ et $a = R\omega^2 \approx 3{,}3\ \text{m}\cdot\text{s}^{-2}$, dirigée vers l'axe.
2. L'angle parcouru est $\theta = 3 \times 2\pi = 6\pi$ rad. La relation $0 - \omega^2 = 2\ddot{\theta}\,\theta$ donne $\ddot{\theta} = -\dfrac{(1{,}5\pi)^2}{12\pi} \approx -0{,}59\ \text{rad}\cdot\text{s}^{-2}$. La durée vérifie $0 = \ddot{\theta}\,t + \omega$, donc $t = \dfrac{4{,}71}{0{,}589} = 8{,}0$ s.

**Exercice 5.**
1. $t = \dfrac{x}{3}$, donc $y = -\dfrac{5}{9}x^2 + \dfrac{4}{3}x$ : c'est une portion de parabole.
2. $\vec{v} = 3\,\vec{i} + (4 - 10t)\,\vec{j}$ et $\vec{a} = -10\,\vec{j}$. À $t = 0$ : $v = \sqrt{9 + 16} = 5\ \text{m}\cdot\text{s}^{-1}$ et $a = 10\ \text{m}\cdot\text{s}^{-2}$. La composante tangentielle est la projection de $\vec{a}$ sur la direction de $\vec{v}$ : $a_t = \dfrac{\vec{a}\cdot\vec{v}}{v} = \dfrac{-10 \times 4}{5} = -8\ \text{m}\cdot\text{s}^{-2}$ (mouvement retardé). Puis $a_n = \sqrt{10^2 - 8^2} = 6\ \text{m}\cdot\text{s}^{-2}$ et $R = \dfrac{v^2}{a_n} = \dfrac{25}{6} \approx 4{,}2$ m.
3. Au sommet, $\dot{y} = 0$, donc $t = 0{,}4$ s. Alors $v = 3\ \text{m}\cdot\text{s}^{-1}$ et $a = 10\ \text{m}\cdot\text{s}^{-2}$. $\vec{v}$ est horizontal et $\vec{a}$ vertical, donc $a_t = 0$, $a_n = 10\ \text{m}\cdot\text{s}^{-2}$ et $R = \dfrac{9}{10} = 0{,}9$ m.

**Exercice 6.**
1. $T_0 = \dfrac{28{,}4}{20} = 1{,}42$ s et $\omega_0 = \dfrac{2\pi}{1{,}42} \approx 4{,}42\ \text{rad}\cdot\text{s}^{-1}$. À $t = 0$, $\theta = \theta_m$ donne $\cos\varphi = 1$, donc $\varphi = 0$ : $\theta = 0{,}10\cos(4{,}42\,t)$, en radians.
2. $v = R\omega_0\theta_m = 0{,}50 \times 4{,}42 \times 0{,}10 \approx 0{,}22\ \text{m}\cdot\text{s}^{-1}$.
3. Au point le plus bas, $\ddot{\theta} = 0$ : l'accélération est normale, verticale et dirigée vers le haut (vers le centre), de valeur $a_n = \dfrac{v^2}{R} \approx 0{,}098\ \text{m}\cdot\text{s}^{-2}$. À l'extrémité, $\dot{\theta} = 0$ : l'accélération est tangente à l'arc, dirigée vers le milieu de l'arc, de valeur $R\omega_0^2\theta_m \approx 0{,}98\ \text{m}\cdot\text{s}^{-2}$.
