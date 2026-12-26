---
titre: Oscillations électriques libres et forcées
slug: ts2-pc-oscillations-electriques-cours
genre: fiche_cours
acces: gratuit
statut: publiee
mode: generee_ia_relue
niveau: terminale
serie: s1, s2
matiere: physique-chimie
chapitre: oscillations-electriques
duree_minutes: 60
validateur: Omar Nguer
valide_le: 2026-12-26
sources: Programme officiel de sciences physiques, Terminales S1 et S2 (2008)
---

# Oscillations électriques libres et forcées

Un condensateur chargé qu'on relie à une bobine ne se décharge pas simplement : le courant va et vient, l'énergie passe de l'un à l'autre. Ce circuit **oscille**. Si un générateur alternatif l'entretient, il répond plus ou moins bien selon la fréquence : c'est la **résonance**, qui permet à une radio de sélectionner une station.

**À la fin du chapitre, tu dois savoir :**

- établir l'équation différentielle d'un circuit $(L, C)$ et sa solution ;
- montrer la conservation de l'énergie, et décrire l'amortissement ;
- utiliser l'impédance et la construction de Fresnel d'un circuit $RLC$ série ;
- étudier la résonance d'intensité : fréquence, bande passante, facteur de qualité ;
- calculer une puissance moyenne et un facteur de puissance.

---

## 1. Oscillations libres non amorties

Un condensateur de capacité $C$, chargé sous la tension $U_0$, est relié à $t = 0$ à une bobine d'inductance $L$, de résistance négligeable.

**Équation différentielle.** L'additivité des tensions donne $u_L + u_C = 0$, avec $u_C = \dfrac{q}{C}$ et $u_L = L\dfrac{di}{dt} = L\ddot{q}$ :
$$
L\ddot{q} + \frac{q}{C} = 0 \qquad\text{soit}\qquad \ddot{q} + \frac{1}{LC}\,q = 0
$$

**Solution.** C'est l'équation d'un oscillateur sinusoïdal, $\ddot{q} + \omega_0^2q = 0$ :
$$
q = Q_m\cos(\omega_0t + \varphi) \qquad \omega_0 = \frac{1}{\sqrt{LC}} \qquad T_0 = 2\pi\sqrt{LC}
$$
$\omega_0$ est la **pulsation propre** et $T_0$ la **période propre**. Ici, $q(0) = CU_0$ et $i(0) = 0$ donnent $Q_m = CU_0$ et $\varphi = 0$. L'intensité est $i = \dot{q} = -\omega_0Q_m\sin(\omega_0t)$.

> **Exemple.** $L = 0{,}10$ H et $C = 10$ µF : $T_0 = 2\pi\sqrt{10^{-6}} \approx 6{,}3$ ms, soit $f_0 \approx 159$ Hz.

---

## 2. Conservation de l'énergie

L'énergie totale du circuit est la somme de l'énergie du condensateur et de celle de la bobine :
$$
E = \frac{1}{2}\frac{q^2}{C} + \frac{1}{2}L\,i^2
$$
En dérivant : $\dfrac{dE}{dt} = \dfrac{q\dot{q}}{C} + L\,i\,\dfrac{di}{dt} = i\left(\dfrac{q}{C} + L\ddot{q}\right) = 0$. L'énergie est donc **constante** :
$$
E = \frac{1}{2}\frac{Q_m^2}{C} = \frac{1}{2}L\,I_m^2
$$
Elle s'échange sans cesse entre le condensateur et la bobine.

> **Exemple (suite).** Avec $U_0 = 10$ V : $E = \dfrac{1}{2} \times 10^{-5} \times 10^2 = 5{,}0 \cdot 10^{-4}$ J. L'intensité maximale vérifie $\dfrac{1}{2}LI_m^2 = E$, donc $I_m = 0{,}10$ A.

---

## 3. Oscillations amorties

En réalité, le circuit a une résistance $R$. L'équation devient :
$$
L\ddot{q} + R\dot{q} + \frac{q}{C} = 0
$$
(sa résolution est hors programme). L'énergie diminue par effet Joule : $\dfrac{dE}{dt} = -Ri^2$.

| Régime | Condition | Comportement |
|---|---|---|
| Pseudo-périodique | $R$ faible | oscillations dont l'amplitude décroît ; pseudo-période $T \approx T_0$ |
| Critique | $R = R_c = 2\sqrt{\dfrac{L}{C}}$ | retour à zéro le plus rapide, sans oscillation |
| Apériodique | $R > R_c$ | retour lent à zéro, sans oscillation |

**Entretien.** Un dispositif électronique peut restituer à chaque instant l'énergie perdue : les oscillations sont alors entretenues, de période $T_0$.

---

## 4. Circuit RLC série en régime sinusoïdal forcé

Un générateur impose une tension sinusoïdale de fréquence $f$, donc de pulsation $\omega = 2\pi f$. Après un bref régime transitoire, l'intensité est sinusoïdale, à la **fréquence du générateur** :
$$
i = I_m\cos(\omega t) \qquad\qquad u = U_m\cos(\omega t + \varphi)
$$

**Valeurs efficaces** (celles que lisent les appareils) : $I = \dfrac{I_m}{\sqrt{2}}$ et $U = \dfrac{U_m}{\sqrt{2}}$.

**Impédance** $Z = \dfrac{U}{I}$, en ohms :

| Dipôle | Impédance | Phase de $u$ par rapport à $i$ |
|---|---|---|
| Conducteur ohmique | $R$ | en phase |
| Bobine idéale | $L\omega$ | avance de $\dfrac{\pi}{2}$ |
| Condensateur | $\dfrac{1}{C\omega}$ | retard de $\dfrac{\pi}{2}$ |

**Construction de Fresnel.** On représente chaque tension par un vecteur dont la longueur est sa valeur efficace, et l'angle avec l'axe des intensités est sa phase.

![Construction de Fresnel d'un circuit RLC série](/images/cours/p10-fresnel.svg)

Le théorème de Pythagore donne :
$$
Z = \sqrt{R^2 + \left(L\omega - \frac{1}{C\omega}\right)^2} \qquad\quad \tan\varphi = \frac{L\omega - \dfrac{1}{C\omega}}{R}
$$
- $L\omega > \dfrac{1}{C\omega}$ : circuit **inductif**, $\varphi > 0$, $u$ est en avance sur $i$.
- $L\omega < \dfrac{1}{C\omega}$ : circuit **capacitif**, $\varphi < 0$, $u$ est en retard sur $i$.

$R$ est la résistance totale, bobine comprise. **Attention :** on n'additionne pas les tensions efficaces, $U \neq U_R + U_L + U_C$.

> **Exemple.** $R = 100\ \Omega$, $L = 0{,}50$ H, $C = 10$ µF, $U = 24$ V, $f = 50$ Hz. $L\omega \approx 157\ \Omega$ et $\dfrac{1}{C\omega} \approx 318\ \Omega$. Donc $Z = \sqrt{100^2 + (-161)^2} \approx 190\ \Omega$, $I \approx 0{,}13$ A et $\tan\varphi \approx -1{,}61$, soit $\varphi \approx -58°$ : le circuit est capacitif.

---

## 5. Résonance d'intensité

Quand on fait varier $f$ à tension $U$ constante, l'intensité efficace passe par un maximum : c'est la **résonance**. Elle a lieu quand $L\omega = \dfrac{1}{C\omega}$, c'est-à-dire à la fréquence propre :
$$
f_0 = \frac{1}{2\pi\sqrt{LC}}
$$
Alors $Z = R$ (minimale), $I_0 = \dfrac{U}{R}$ (maximale), et $u$ et $i$ sont **en phase**.

![Intensité efficace en fonction de la fréquence : courbe de résonance et bande passante](/images/cours/p10-resonance.svg)

**Bande passante.** C'est l'intervalle $[f_1\,;f_2]$ des fréquences pour lesquelles $I \geq \dfrac{I_0}{\sqrt{2}}$. Sa largeur est :
$$
\Delta f = f_2 - f_1 = \frac{R}{2\pi L}
$$

**Facteur de qualité.**
$$
Q = \frac{f_0}{\Delta f} = \frac{L\omega_0}{R} = \frac{1}{RC\omega_0}
$$
Plus $R$ est petite, plus $Q$ est grand et plus la résonance est **aiguë** : le circuit est sélectif.

**Surtension.** À la résonance, $U_L = U_C = QU$. Si $Q$ est grand, ces tensions dépassent largement celle du générateur : il y a un risque pour les composants, et pour toi.

> **Exemple (suite).** $f_0 = \dfrac{1}{2\pi\sqrt{0{,}50 \times 10^{-5}}} \approx 71$ Hz, $I_0 = 0{,}24$ A, $Q = \dfrac{0{,}50 \times 447}{100} \approx 2{,}2$, $\Delta f \approx 32$ Hz et $U_C \approx 54$ V, pour un générateur de $24$ V.

---

## 6. Puissance en régime sinusoïdal

**Puissance moyenne** (ou active), en watts :
$$
P = U\,I\cos\varphi
$$
$\cos\varphi$ est le **facteur de puissance**, et $S = UI$ la **puissance apparente**, en voltampères (V·A). Dans un circuit $RLC$ série, seule la résistance consomme de l'énergie, donc $P = RI^2$ et $\cos\varphi = \dfrac{R}{Z}$.

**Transport de l'énergie.** Pour une même puissance $P$ sous une tension $U$ donnée, $I = \dfrac{P}{U\cos\varphi}$. Un facteur de puissance faible impose une intensité plus grande, donc plus de pertes par effet Joule dans les lignes. C'est pourquoi les distributeurs imposent aux usines un $\cos\varphi$ élevé.

> **Exemple (suite).** À $50$ Hz : $\cos\varphi = \dfrac{100}{190} \approx 0{,}53$ et $P = 24 \times 0{,}126 \times 0{,}53 \approx 1{,}6$ W.

---

## À retenir

- Circuit $(L, C)$ : $\ddot{q} + \dfrac{q}{LC} = 0$, $T_0 = 2\pi\sqrt{LC}$, énergie constante.
- Amortissement : effet Joule. Résistance critique $R_c = 2\sqrt{\dfrac{L}{C}}$.
- $Z = \sqrt{R^2 + \left(L\omega - \dfrac{1}{C\omega}\right)^2}$ et $\tan\varphi = \dfrac{L\omega - 1/(C\omega)}{R}$.
- Résonance : $LC\omega_0^2 = 1$, $Z = R$, $\varphi = 0$. $\Delta f = \dfrac{R}{2\pi L}$ et $Q = \dfrac{f_0}{\Delta f}$.
- $P = UI\cos\varphi = RI^2$.

---

## Exercices d'application

**Exercice 1.** Un condensateur de $2{,}0$ µF, chargé sous $50$ V, est relié à une bobine idéale de $20$ mH.
1. Calculer la période propre.
2. Calculer l'énergie du circuit et l'intensité maximale.
3. Écrire $q(t)$, sachant que la charge est maximale à $t = 0$.

**Indices.**

- 1) $T_0 = 2\pi\sqrt{LC}$, avec $L$ en henrys et $C$ en farads.
- 2) Au départ, toute l'énergie est dans le condensateur : $\dfrac{1}{2}CU_0^2$. Quand l'intensité est maximale, elle est toute dans la bobine : $\dfrac{1}{2}LI_m^2$.
- 3) La charge est maximale à $t = 0$, donc $q = Q_m\cos(\omega_0t)$, avec $Q_m = CU_0$ et $\omega_0 = \dfrac{2\pi}{T_0}$.

**Exercice 2.** Une bobine est traversée par $0{,}50$ A en courant continu sous $6{,}0$ V, et par $0{,}40$ A (efficace) sous $12$ V efficaces à $50$ Hz. Calculer sa résistance et son inductance.

**Indices.**

- En courant continu, l'inductance ne joue aucun rôle : la bobine se comporte comme une résistance $r$.
- En alternatif, calcule l'impédance $Z = \dfrac{U}{I}$, puis utilise $Z^2 = r^2 + (L\omega)^2$ avec $\omega = 2\pi f$.

**Exercice 3.** Un circuit $RLC$ série comprend $R = 20\ \Omega$, $L = 0{,}10$ H et $C = 1{,}0$ µF. $U = 5{,}0$ V.
1. Calculer la fréquence de résonance et l'intensité à la résonance.
2. Calculer $Q$, la largeur de la bande passante et la tension aux bornes du condensateur à la résonance.

**Indices.**

- 1) À la résonance, $LC\omega_0^2 = 1$ et l'impédance du circuit se réduit à $R$.
- 2) $Q = \dfrac{L\omega_0}{R}$ et $\Delta f = \dfrac{R}{2\pi L}$. À la résonance, la tension aux bornes du condensateur vaut $Q$ fois $U$.

### Corrigés

**Exercice 1.**
1. $T_0 = 2\pi\sqrt{0{,}020 \times 2{,}0 \cdot 10^{-6}} = 2\pi \times 2{,}0 \cdot 10^{-4} \approx 1{,}3$ ms.
2. $E = \dfrac{1}{2} \times 2{,}0 \cdot 10^{-6} \times 50^2 = 2{,}5$ mJ et $I_m = \sqrt{\dfrac{2E}{L}} = 0{,}50$ A.
3. $Q_m = CU_0 = 1{,}0 \cdot 10^{-4}$ C et $\omega_0 = 5{,}0 \cdot 10^3\ \text{rad}\cdot\text{s}^{-1}$ : $q = 1{,}0 \cdot 10^{-4}\cos(5{,}0 \cdot 10^3\,t)$, en coulombs.

**Exercice 2.** En continu, la bobine se comporte comme une résistance : $r = \dfrac{6{,}0}{0{,}50} = 12\ \Omega$. En alternatif, $Z = \dfrac{12}{0{,}40} = 30\ \Omega$ et $Z^2 = r^2 + L^2\omega^2$, donc $L\omega = \sqrt{900 - 144} \approx 27{,}5\ \Omega$ et $L = \dfrac{27{,}5}{100\pi} \approx 88$ mH.

**Exercice 3.**
1. $f_0 = \dfrac{1}{2\pi\sqrt{0{,}10 \times 10^{-6}}} \approx 503$ Hz et $I_0 = \dfrac{5{,}0}{20} = 0{,}25$ A.
2. $\omega_0 \approx 3{,}16 \cdot 10^3\ \text{rad}\cdot\text{s}^{-1}$, $Q = \dfrac{0{,}10 \times 3{,}16 \cdot 10^3}{20} \approx 15{,}8$, $\Delta f = \dfrac{20}{2\pi \times 0{,}10} \approx 32$ Hz et $U_C = QU \approx 79$ V.
