---
titre: Induction magnétique et dipôle (R, L)
slug: ts2-pc-induction-dipole-rl-cours
genre: fiche_cours
acces: gratuit
statut: publiee
mode: generee_ia_relue
niveau: terminale
serie: s1, s2
matiere: physique-chimie
chapitre: induction-dipole-rl
duree_minutes: 50
validateur: Omar Nguer
valide_le: 2026-12-26
sources: Programme officiel de sciences physiques, Terminales S1 et S2 (2008)
---

# Induction magnétique et dipôle (R, L)

En 1831, Faraday découvre qu'on peut produire un courant sans pile, en approchant un aimant d'une bobine. Cette **induction** est à la base de presque toute l'électricité que nous utilisons. Elle explique aussi pourquoi une bobine s'oppose aux variations du courant qui la traverse.

**À la fin du chapitre, tu dois savoir :**

- interpréter l'induction par la variation du flux et appliquer la loi de Lenz ;
- calculer une f.é.m. d'induction et une f.é.m. d'auto-induction ;
- donner la tension aux bornes d'une bobine et son énergie ;
- établir les lois d'établissement et de rupture du courant dans un dipôle $(R, L)$.

---

## 1. Induction : expérience et flux magnétique

**Expérience.** Une bobine est reliée à un microampèremètre, sans générateur. Quand on **approche** un aimant, un courant apparaît. Quand on l'**éloigne**, le courant change de sens. Quand l'aimant est **immobile**, il n'y a pas de courant. Plus le mouvement est rapide, plus le courant est intense.

L'aimant est l'**inducteur**, la bobine l'**induit**. La cause du phénomène est la **variation du flux magnétique**.

**Flux magnétique** à travers une bobine de $N$ spires de surface $S$, dans un champ uniforme :
$$
\Phi = N\,B\,S\cos\theta \qquad \text{en webers (Wb)}
$$
où $\theta$ est l'angle entre $\vec{B}$ et le vecteur normal $\vec{n}$, orienté d'après le sens positif choisi sur le circuit.

---

## 2. Force électromotrice d'induction et loi de Lenz

**Loi de Faraday.** La f.é.m. induite est l'opposé de la dérivée du flux :
$$
e = -\frac{d\Phi}{dt} \qquad \text{et, en moyenne,} \qquad e_m = -\frac{\Delta\Phi}{\Delta t}
$$
Si le circuit est fermé et de résistance totale $R$ : $i = \dfrac{e}{R}$.

**Loi de Lenz.** Le courant induit a un sens tel que, par ses effets, il **s'oppose à la cause** qui lui donne naissance. C'est le sens du signe « $-$ ». Par exemple, si on approche un pôle nord, la face de la bobine en regard devient une face nord : elle repousse l'aimant.

> **Exemple.** Une bobine de $200$ spires de $20\ \text{cm}^2$ est perpendiculaire à un champ qui passe de $50$ mT à $0$ en $0{,}10$ s. Au départ, $\Phi = 200 \times 0{,}050 \times 2{,}0 \cdot 10^{-3} = 2{,}0 \cdot 10^{-2}$ Wb. Donc $e_m = \dfrac{2{,}0 \cdot 10^{-2}}{0{,}10} = 0{,}20$ V.

---

## 3. Auto-induction et inductance

Une bobine parcourue par un courant $i$ crée son propre champ, donc un **flux propre**, proportionnel à $i$ :
$$
\Phi_p = L\,i
$$
$L$ est l'**inductance** de la bobine, en **henrys** (H). Pour un solénoïde de longueur $\ell$ : $L = \dfrac{\mu_0N^2S}{\ell}$.

Si $i$ varie, le flux propre varie, et une f.é.m. d'**auto-induction** apparaît :
$$
e = -L\,\frac{di}{dt}
$$
D'après la loi de Lenz, la bobine **s'oppose aux variations du courant** : elle retarde son établissement et prolonge son passage à la rupture.

**Mise en évidence.** Deux lampes identiques sont en parallèle, l'une en série avec une bobine, l'autre avec un conducteur ohmique de même résistance. À la fermeture de l'interrupteur, la lampe en série avec la bobine s'allume **en retard**.

---

## 4. Tension aux bornes d'une bobine et énergie emmagasinée

Une bobine d'inductance $L$ et de résistance $r$, en convention récepteur, a pour tension $u = ri - e$, soit :
$$
u = r\,i + L\,\frac{di}{dt}
$$
- En courant continu établi, $\dfrac{di}{dt} = 0$ : la bobine se comporte comme une simple résistance $r$.
- Si $r$ est négligeable, $u = L\dfrac{di}{dt}$.

**Énergie magnétique emmagasinée :**
$$
E_m = \frac{1}{2}L\,i^2
$$
L'énergie ne peut pas varier instantanément : **le courant dans une bobine est une fonction continue du temps**.

---

## 5. Établissement du courant dans un dipôle (R, L)

Un générateur de f.é.m. $E$ alimente une bobine en série avec un conducteur ohmique. On note $R$ la résistance **totale** du circuit. À $t = 0$, on ferme l'interrupteur.

**Équation différentielle** (additivité des tensions) :
$$
L\,\frac{di}{dt} + R\,i = E
$$

**Solution,** avec $i(0) = 0$ :
$$
i = I_0\left(1 - e^{-t/\tau}\right) \qquad I_0 = \frac{E}{R} \qquad \tau = \frac{L}{R}
$$

![Établissement puis rupture du courant dans un dipôle R L en fonction du temps](/images/cours/p8-rl.svg)

**Constante de temps $\tau$** (en secondes) :
- à $t = \tau$, $i = 0{,}63\,I_0$ ;
- à $t = 5\tau$, $i > 0{,}99\,I_0$ : le régime **permanent** est pratiquement atteint ;
- la tangente à l'origine coupe l'asymptote $i = I_0$ à $t = \tau$.

> **Exemple.** $E = 12$ V, $L = 0{,}50$ H, $R = 25\ \Omega$. $I_0 = 0{,}48$ A, $\tau = 20$ ms. Le courant est établi après environ $100$ ms, et l'énergie emmagasinée vaut $\dfrac{1}{2} \times 0{,}50 \times 0{,}48^2 \approx 58$ mJ.

---

## 6. Rupture du courant et surtension

On remplace le générateur par un court-circuit, la bobine restant reliée à une résistance totale $R$. Alors $L\dfrac{di}{dt} + Ri = 0$ avec $i(0) = I_0$ :
$$
i = I_0\,e^{-t/\tau}
$$
À $t = \tau$, il reste $37\,\%$ de $I_0$. L'énergie de la bobine est dissipée par effet Joule.

**Surtension.** Si on **ouvre** brutalement le circuit, $i$ chute très vite et $\left|L\dfrac{di}{dt}\right|$ devient très grand : une étincelle peut jaillir à l'interrupteur. On protège les circuits avec une diode ou une résistance en parallèle sur la bobine. À l'inverse, on exploite cette surtension dans l'allumage des moteurs à essence et l'amorçage des tubes fluorescents.

---

## À retenir

- $\Phi = NBS\cos\theta$, $e = -\dfrac{d\Phi}{dt}$. Loi de Lenz : le courant induit s'oppose à sa cause.
- Auto-induction : $\Phi_p = Li$, $e = -L\dfrac{di}{dt}$.
- Bobine : $u = ri + L\dfrac{di}{dt}$ et $E_m = \dfrac{1}{2}Li^2$. Le courant y est continu.
- Établissement : $i = \dfrac{E}{R}\left(1 - e^{-t/\tau}\right)$. Rupture : $i = I_0e^{-t/\tau}$. Dans les deux cas, $\tau = \dfrac{L}{R}$.
- $R$ désigne la résistance **totale** du circuit, bobine comprise.

---

## Exercices d'application

**Exercice 1.** Un solénoïde de $50$ cm comporte $1\,000$ spires de $20\ \text{cm}^2$. Calculer son inductance, puis la f.é.m. d'auto-induction quand le courant augmente régulièrement de $0$ à $2{,}0$ A en $10$ ms.

**Indices.**

- Inductance d'un solénoïde : $L = \dfrac{\mu_0N^2S}{\ell}$. Attention, $20\ \text{cm}^2 = 20 \cdot 10^{-4}\ \text{m}^2$.
- F.é.m. d'auto-induction : $e = -L\dfrac{di}{dt}$. Comme le courant augmente régulièrement, $\dfrac{di}{dt}$ est simplement sa variation divisée par la durée.

**Exercice 2.** Une bobine ($L = 0{,}10$ H, $r = 10\ \Omega$) est en série avec un conducteur ohmique $R_0 = 40\ \Omega$ et un générateur de f.é.m. $6{,}0$ V.
1. Calculer l'intensité en régime permanent et la constante de temps.
2. À quel instant l'intensité atteint-elle la moitié de sa valeur finale ?
3. Calculer la tension aux bornes de la bobine à $t = 0^+$, puis en régime permanent.

**Indices.**

- 1) La résistance totale est $R = R_0 + r$. En régime permanent, l'intensité ne varie plus : la bobine se comporte comme une simple résistance.
- 2) Écris $i(t) = I_0\left(1 - e^{-t/\tau}\right)$ avec $i = \dfrac{I_0}{2}$, puis utilise $\ln$.
- 3) À $t = 0^+$, le courant est encore nul. Que vaut alors la tension aux bornes de $R_0$ ? Utilise la loi des mailles.

**Exercice 3.** On approche le pôle sud d'un aimant d'une bobine fermée. Quelle est la nature de la face de la bobine en regard de l'aimant ? Justifier.

**Indices.**

- Loi de Lenz : le courant induit s'oppose, par ses effets, à la cause qui lui donne naissance. Quelle est ici la cause ?
- Pour s'opposer à l'approche de l'aimant, la bobine doit-elle l'attirer ou le repousser ? Quels pôles se repoussent ?

### Corrigés

**Exercice 1.** $L = \dfrac{4\pi \cdot 10^{-7} \times 1\,000^2 \times 2{,}0 \cdot 10^{-3}}{0{,}50} \approx 5{,}0 \cdot 10^{-3}$ H. $\dfrac{di}{dt} = \dfrac{2{,}0}{0{,}010} = 200\ \text{A}\cdot\text{s}^{-1}$, donc $e = -5{,}0 \cdot 10^{-3} \times 200 = -1{,}0$ V. Le signe $-$ montre que cette f.é.m. s'oppose à l'augmentation du courant.

**Exercice 2.**
1. $R = 50\ \Omega$ : $I_0 = \dfrac{6{,}0}{50} = 0{,}12$ A et $\tau = \dfrac{0{,}10}{50} = 2{,}0$ ms.
2. $1 - e^{-t/\tau} = \dfrac{1}{2}$ donne $t = \tau\ln 2 \approx 1{,}4$ ms.
3. À $t = 0^+$, $i = 0$ : la tension aux bornes de $R_0$ est nulle, donc $u_L = 6{,}0$ V. En régime permanent, $u_L = rI_0 = 1{,}2$ V.

**Exercice 3.** D'après la loi de Lenz, la bobine s'oppose à l'approche de l'aimant : elle le repousse. La face en regard d'un pôle sud est donc une face **sud**.
