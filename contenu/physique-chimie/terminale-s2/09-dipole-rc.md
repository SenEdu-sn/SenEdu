---
titre: Dipôle (R, C)
slug: ts2-pc-dipole-rc-cours
genre: fiche_cours
acces: gratuit
statut: publiee
mode: generee_ia_relue
niveau: terminale
serie: s1, s2
matiere: physique-chimie
chapitre: dipole-rc
duree_minutes: 40
validateur: Omar Nguer
valide_le: 2026-12-26
sources: Programme officiel de sciences physiques, Terminales S1 et S2 (2008)
---

# Dipôle (R, C)

Un condensateur stocke des charges et peut les restituer très vite : c'est lui qui fournit l'éclair d'un flash. Associé à une résistance, il se charge et se décharge en un temps qu'on peut choisir, ce qui en fait le cœur des minuteries et de nombreux circuits électroniques.

**À la fin du chapitre, tu dois savoir :**

- relier charge, tension et intensité ;
- déterminer une capacité par une charge à intensité constante ;
- établir l'équation différentielle de la charge et de la décharge, et ses solutions ;
- déterminer une constante de temps ;
- calculer l'énergie emmagasinée.

---

## 1. Condensateur : charge, tension et intensité

Un **condensateur** est formé de deux armatures conductrices séparées par un isolant. Quand il est chargé, elles portent des charges opposées $q$ et $-q$.

$$
q = C\,u
$$
$C$ est la **capacité**, en **farads** (F). On utilise surtout le µF ($10^{-6}$ F) et le nF ($10^{-9}$ F).

**Relation charge-intensité.** En convention récepteur, si $q$ est la charge de l'armature vers laquelle arrive le courant $i$ :
$$
i = \frac{dq}{dt} = C\,\frac{du}{dt}
$$
En courant continu établi, $u$ est constante, donc $i = 0$ : le condensateur se comporte comme un **interrupteur ouvert**.

---

## 2. Charge à intensité constante

Avec un générateur de courant, $i = I$ est constante, donc $q = It$ (si le condensateur est déchargé à $t = 0$) et :
$$
u = \frac{I}{C}\,t
$$
La courbe $u = f(t)$ est une droite passant par l'origine, de pente $\dfrac{I}{C}$ : on en déduit $C$.

> **Exemple.** Un condensateur est chargé par un courant constant de $20$ µA. Après $25$ s, $u = 5{,}0$ V. $q = 20 \cdot 10^{-6} \times 25 = 5{,}0 \cdot 10^{-4}$ C, donc $C = \dfrac{5{,}0 \cdot 10^{-4}}{5{,}0} = 1{,}0 \cdot 10^{-4}$ F, soit $100$ µF.

---

## 3. Charge sous tension constante

Un générateur de f.é.m. $E$ charge le condensateur, initialement déchargé, à travers une résistance $R$.

**Équation différentielle.** $u_R + u = E$, avec $u_R = Ri = RC\dfrac{du}{dt}$ :
$$
RC\,\frac{du}{dt} + u = E
$$

**Solution,** avec $u(0) = 0$ et $\tau = RC$ :
$$
u = E\left(1 - e^{-t/\tau}\right) \qquad q = CE\left(1 - e^{-t/\tau}\right) \qquad i = \frac{E}{R}\,e^{-t/\tau}
$$

![Tension aux bornes du condensateur pendant la charge puis la décharge](/images/cours/p9-rc.svg)

La tension augmente **sans discontinuité** : $u(0^+) = 0$. L'intensité, elle, passe brusquement de $0$ à $\dfrac{E}{R}$, puis décroît vers $0$.

---

## 4. Décharge dans une résistance

Le condensateur, chargé sous la tension $E$, est relié à la résistance $R$ seule : $u_R + u = 0$, donc :
$$
RC\,\frac{du}{dt} + u = 0 \qquad\Longrightarrow\qquad u = E\,e^{-t/\tau}
$$
$$
i = C\,\frac{du}{dt} = -\frac{E}{R}\,e^{-t/\tau}
$$
Le signe $-$ indique que le courant de décharge circule en **sens inverse** du courant de charge.

---

## 5. Constante de temps

$\tau = RC$ s'exprime en **secondes** si $R$ est en ohms et $C$ en farads. *Vérification :* $[R] = \dfrac{\text{V}}{\text{A}}$ et $[C] = \dfrac{\text{A}\cdot\text{s}}{\text{V}}$, donc $[RC] = \text{s}$.

| Instant | Charge : $u/E$ | Décharge : $u/E$ |
|---|---|---|
| $t = \tau$ | $63\,\%$ | $37\,\%$ |
| $t = 5\tau$ | $99{,}3\,\%$ | $0{,}7\,\%$ |

**Trois façons de trouver $\tau$ :**
1. par le calcul, $\tau = RC$ ;
2. sur la courbe, en lisant l'instant où $u = 0{,}63E$ (charge) ou $0{,}37E$ (décharge) ;
3. avec la **tangente à l'origine**, qui coupe l'asymptote à $t = \tau$.

Avant $5\tau$ environ, on est en régime **transitoire** ; ensuite, en régime **permanent**.

> **Exemple.** $E = 12$ V, $R = 10\ \text{k}\Omega$, $C = 47$ µF. $\tau = 10^4 \times 47 \cdot 10^{-6} = 0{,}47$ s. La tension atteint $6{,}0$ V à $t = \tau\ln 2 \approx 0{,}33$ s, et la charge est pratiquement terminée après $2{,}4$ s.

---

## 6. Énergie emmagasinée et applications

$$
E_e = \frac{1}{2}C\,u^2 = \frac{q^2}{2C} = \frac{1}{2}q\,u
$$
Cette énergie ne peut pas varier instantanément : **la tension aux bornes d'un condensateur est une fonction continue du temps**.

> **Exemple (le flash).** Un condensateur de $150$ µF est chargé sous $300$ V. $E_e = \dfrac{1}{2} \times 150 \cdot 10^{-6} \times 300^2 = 6{,}75$ J. S'il se décharge en $1{,}0$ ms, la puissance moyenne est de $6{,}75$ kW, bien plus que ce que fournirait directement une pile.

**Autres applications :** minuteries, lissage d'une tension redressée, filtrage, défibrillateurs.

---

## À retenir

- $q = Cu$ et $i = \dfrac{dq}{dt} = C\dfrac{du}{dt}$. La tension aux bornes d'un condensateur est continue.
- Charge : $RC\dfrac{du}{dt} + u = E$, $u = E\left(1 - e^{-t/\tau}\right)$.
- Décharge : $u = E\,e^{-t/\tau}$.
- $\tau = RC$, en secondes. Charge ou décharge pratiquement complète après $5\tau$.
- $E_e = \dfrac{1}{2}Cu^2$.

---

## Exercices d'application

**Exercice 1.** Un condensateur de $10$ µF, déchargé, est chargé par un générateur de $20$ V à travers une résistance de $50\ \text{k}\Omega$.
1. Calculer $\tau$, l'intensité initiale et la charge finale.
2. Calculer $u$ à $t = 1{,}0$ s.
3. Calculer l'énergie emmagasinée en fin de charge.

**Indices.**

- 1) $\tau = RC$, avec $R$ en ohms et $C$ en farads. Au tout début, le condensateur est déchargé : toute la tension est aux bornes de $R$.
- 2) $u = E\left(1 - e^{-t/\tau}\right)$ : calcule d'abord $\dfrac{t}{\tau}$. 3) $E_e = \dfrac{1}{2}CU^2$.

**Exercice 2.** Un condensateur chargé sous $10$ V se décharge dans $R = 100\ \text{k}\Omega$. La tension vaut $3{,}7$ V après $2{,}2$ s. En déduire $C$. À quel instant la tension vaudra-t-elle $1{,}0$ V ?

**Indices.**

- Pendant la décharge, $u = U_0e^{-t/\tau}$. À $t = \tau$, il reste $37\,\%$ de la tension initiale : compare avec l'énoncé.
- Tu en déduis $\tau$, puis $C = \dfrac{\tau}{R}$. Pour la dernière question, écris $e^{-t/\tau} = 0{,}10$ et utilise $\ln$.

**Exercice 3.** Vérifier que $u = E\left(1 - e^{-t/RC}\right)$ est solution de $RC\dfrac{du}{dt} + u = E$ et qu'elle respecte la condition initiale $u(0) = 0$.

**Indices.**

- Pour vérifier une solution, on ne résout rien : on calcule $\dfrac{du}{dt}$ et on remplace dans le membre de gauche.
- La dérivée de $e^{-t/RC}$ est $-\dfrac{1}{RC}e^{-t/RC}$. Les exponentielles doivent s'éliminer.

### Corrigés

**Exercice 1.**
1. $\tau = 50 \cdot 10^3 \times 10 \cdot 10^{-6} = 0{,}50$ s, $i(0^+) = \dfrac{20}{50 \cdot 10^3} = 0{,}40$ mA et $Q = CE = 2{,}0 \cdot 10^{-4}$ C.
2. $u = 20\left(1 - e^{-2}\right) \approx 17{,}3$ V.
3. $E_e = \dfrac{1}{2} \times 10 \cdot 10^{-6} \times 20^2 = 2{,}0$ mJ.

**Exercice 2.** $3{,}7$ V représente $37\,\%$ de $10$ V, donc $\tau = 2{,}2$ s et $C = \dfrac{\tau}{R} = 22$ µF. Pour $u = 1{,}0$ V : $e^{-t/\tau} = 0{,}10$, donc $t = \tau\ln 10 \approx 5{,}1$ s.

**Exercice 3.** $\dfrac{du}{dt} = \dfrac{E}{RC}e^{-t/RC}$, donc $RC\dfrac{du}{dt} + u = Ee^{-t/RC} + E - Ee^{-t/RC} = E$. De plus, $u(0) = E(1 - 1) = 0$.
