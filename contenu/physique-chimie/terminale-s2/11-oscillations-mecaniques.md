---
titre: Oscillations mécaniques libres
slug: ts2-pc-oscillations-mecaniques-cours
genre: fiche_cours
acces: gratuit
statut: publiee
mode: generee_ia_relue
niveau: terminale
serie: s1, s2
matiere: physique-chimie
chapitre: oscillations-mecaniques
duree_minutes: 45
validateur: Omar Nguer
valide_le: 2026-12-26
sources: Programme officiel de sciences physiques, Terminales S1 et S2 (2008)
---

# Oscillations mécaniques libres

Une masse accrochée à un ressort, une balançoire, la suspension d'une voiture : tous ces systèmes oscillent autour d'une position d'équilibre. On les étudie avec les lois de Newton ou avec l'énergie, et on retrouve **exactement les mêmes équations** que pour les circuits électriques.

**À la fin du chapitre, tu dois savoir :**

- établir l'équation différentielle du pendule élastique, par la dynamique et par l'énergie ;
- écrire sa solution et calculer sa période propre ;
- utiliser la conservation de l'énergie mécanique ;
- décrire les oscillations amorties ;
- faire le parallèle entre oscillateurs mécanique et électrique.

---

## 1. Pendule élastique horizontal

Un solide de masse $m$, attaché à un ressort de raideur $k$ et de masse négligeable, glisse **sans frottement** sur un plan horizontal. L'origine $O$ est la position d'équilibre, où le ressort n'est pas déformé.

![Pendule élastique horizontal écarté de x de sa position d'équilibre, avec la force de rappel](/images/cours/p11-ressort.svg)

**Équation différentielle.** Dans le référentiel terrestre supposé galiléen, le solide subit $\vec{P}$, $\vec{R}_N$ et la **tension du ressort** $\vec{T} = -kx\,\vec{i}$, qui le rappelle vers $O$. En projection sur $(Ox)$ : $-kx = m\ddot{x}$, donc :
$$
\ddot{x} + \frac{k}{m}\,x = 0
$$

---

## 2. Solution et période propre

C'est l'équation d'un **oscillateur harmonique**, dont la solution est sinusoïdale :
$$
x = X_m\cos(\omega_0t + \varphi) \qquad \omega_0 = \sqrt{\frac{k}{m}} \qquad T_0 = 2\pi\sqrt{\frac{m}{k}}
$$

- $T_0$ ne dépend **pas de l'amplitude** : les oscillations sont **isochrones**.
- $T_0$ augmente avec la masse et diminue avec la raideur.
- $X_m$ et $\varphi$ se déterminent avec les conditions initiales.

> **Exemple.** $m = 200$ g, $k = 20\ \text{N}\cdot\text{m}^{-1}$. On écarte le solide de $5{,}0$ cm et on le lâche sans vitesse. $\omega_0 = \sqrt{\dfrac{20}{0{,}20}} = 10\ \text{rad}\cdot\text{s}^{-1}$ et $T_0 \approx 0{,}63$ s. À $t = 0$, $x = X_m$ et $v = 0$, donc $\varphi = 0$ : $x = 5{,}0\cos(10t)$, en cm.

---

## 3. Conservation de l'énergie mécanique

L'énergie potentielle élastique du ressort est $E_P = \dfrac{1}{2}kx^2$. L'énergie mécanique est :
$$
E = \frac{1}{2}mv^2 + \frac{1}{2}kx^2
$$
Sans frottement, elle est **constante** : $E = \dfrac{1}{2}kX_m^2 = \dfrac{1}{2}mV_m^2$.

![Énergies cinétique, potentielle et mécanique en fonction de la position](/images/cours/p11-energie.svg)

**Méthode énergétique.** On peut retrouver l'équation différentielle en dérivant $E$ : $\dfrac{dE}{dt} = mv\dot{v} + kx\dot{x} = v(m\ddot{x} + kx) = 0$ à chaque instant, donc $m\ddot{x} + kx = 0$.

> **Exemple (suite).** $E = \dfrac{1}{2} \times 20 \times 0{,}050^2 = 2{,}5 \cdot 10^{-2}$ J et $V_m = \omega_0X_m = 0{,}50\ \text{m}\cdot\text{s}^{-1}$.

---

## 4. Pendule élastique vertical

Le solide est suspendu au ressort. À l'équilibre, le ressort est allongé de $\Delta\ell_0$ tel que :
$$
mg = k\,\Delta\ell_0
$$
On prend l'origine **à la position d'équilibre**, l'axe vers le bas. À l'abscisse $x$, l'allongement est $\Delta\ell_0 + x$ :
$$
mg - k(\Delta\ell_0 + x) = m\ddot{x} \qquad\Longrightarrow\qquad \ddot{x} + \frac{k}{m}x = 0
$$
C'est la même équation, donc la **même période** : le poids déplace la position d'équilibre, mais ne change pas les oscillations. Le résultat est identique sur un plan incliné sans frottement.

---

## 5. Autres oscillateurs

Pour des **petites oscillations** (amplitude inférieure à $10°$ environ), $\sin\theta \approx \theta$, et on obtient :

| Oscillateur | Équation | Période propre |
|---|---|---|
| Pendule simple de longueur $\ell$ | $\ddot{\theta} + \dfrac{g}{\ell}\theta = 0$ | $2\pi\sqrt{\dfrac{\ell}{g}}$ |
| Pendule pesant, $OG = a$ | $\ddot{\theta} + \dfrac{mga}{J_\Delta}\theta = 0$ | $2\pi\sqrt{\dfrac{J_\Delta}{mga}}$ |
| Pendule de torsion, constante $C$ | $\ddot{\theta} + \dfrac{C}{J_\Delta}\theta = 0$ | $2\pi\sqrt{\dfrac{J_\Delta}{C}}$ |

Pour le pendule de torsion, la formule est valable même pour de grandes amplitudes.

---

## 6. Oscillations amorties

En réalité, des frottements dissipent l'énergie. Avec un frottement fluide $\vec{f} = -b\vec{v}$ :
$$
m\ddot{x} + b\dot{x} + kx = 0
$$
(sa résolution est hors programme). L'énergie mécanique diminue : $\dfrac{dE}{dt} = -bv^2$.

- **Amortissement faible** : régime **pseudo-périodique**, l'amplitude décroît, avec une pseudo-période proche de $T_0$.
- **Amortissement fort** : régime **apériodique**, retour à l'équilibre sans oscillation.
- Entre les deux, le régime **critique** donne le retour le plus rapide sans oscillation. C'est ce qu'on recherche avec les **amortisseurs** d'une voiture.

---

## 7. Analogies électrique-mécanique

| Mécanique | Électrique |
|---|---|
| Élongation $x$ | Charge $q$ |
| Vitesse $v = \dot{x}$ | Intensité $i = \dot{q}$ |
| Masse $m$ | Inductance $L$ |
| Raideur $k$ | $\dfrac{1}{C}$ |
| Coefficient de frottement $b$ | Résistance $R$ |
| $m\ddot{x} + b\dot{x} + kx = 0$ | $L\ddot{q} + R\dot{q} + \dfrac{q}{C} = 0$ |
| $T_0 = 2\pi\sqrt{\dfrac{m}{k}}$ | $T_0 = 2\pi\sqrt{LC}$ |
| $\dfrac{1}{2}mv^2$ et $\dfrac{1}{2}kx^2$ | $\dfrac{1}{2}Li^2$ et $\dfrac{1}{2}\dfrac{q^2}{C}$ |

Si une excitation périodique entretient un oscillateur mécanique, l'amplitude devient très grande quand sa fréquence est proche de la fréquence propre : c'est la **résonance**, comme dans un circuit $RLC$.

---

## À retenir

- $\ddot{x} + \dfrac{k}{m}x = 0$, $T_0 = 2\pi\sqrt{\dfrac{m}{k}}$, indépendante de l'amplitude.
- $E = \dfrac{1}{2}mv^2 + \dfrac{1}{2}kx^2 = \dfrac{1}{2}kX_m^2$, constante sans frottement.
- Ressort vertical : même période, équilibre décalé de $\Delta\ell_0 = \dfrac{mg}{k}$.
- Frottements : amplitude décroissante, énergie dissipée.
- Analogies : $x \leftrightarrow q$, $m \leftrightarrow L$, $k \leftrightarrow \dfrac{1}{C}$, $b \leftrightarrow R$.

---

## Exercices d'application

On prend $g = 10\ \text{m}\cdot\text{s}^{-2}$.

**Exercice 1.** Un solide de $100$ g suspendu à un ressort l'allonge de $4{,}0$ cm à l'équilibre. Calculer $k$, puis la période propre des oscillations verticales.

**Indices.**

- À l'équilibre, la tension du ressort compense le poids : $k\,\Delta\ell_0 = mg$. Mets l'allongement en mètres et la masse en kg.
- La période propre est $T_0 = 2\pi\sqrt{\dfrac{m}{k}}$.

**Exercice 2.** Un pendule élastique horizontal ($m = 250$ g, $k = 25\ \text{N}\cdot\text{m}^{-1}$) passe par sa position d'équilibre à $t = 0$, avec une vitesse de $0{,}40\ \text{m}\cdot\text{s}^{-1}$ dans le sens positif.
1. Calculer $\omega_0$ et l'amplitude.
2. Écrire la loi horaire $x(t)$.
3. Pour quelles positions l'énergie cinétique est-elle égale à l'énergie potentielle ?

**Indices.**

- 1) $\omega_0 = \sqrt{\dfrac{k}{m}}$. La vitesse est maximale au passage par l'équilibre, et $V_m = \omega_0X_m$.
- 2) Écris $x = X_m\cos(\omega_0t + \varphi)$, puis traduis $x(0) = 0$ et $v(0) > 0$.
- 3) Si $E_C = E_P$, alors $E_P$ est la moitié de l'énergie totale $\dfrac{1}{2}kX_m^2$.

**Exercice 3.** Établir l'équation différentielle d'un pendule simple de longueur $\ell$, pour de petites oscillations, par la méthode énergétique.

**Indices.**

- Écris l'énergie mécanique : $E_C = \dfrac{1}{2}m(\ell\dot{\theta})^2$ et $E_P = mg\ell(1 - \cos\theta)$. Sans frottement, leur somme est constante.
- Dérive l'énergie par rapport au temps et écris que cette dérivée est nulle. Simplifie par $\dot{\theta}$, puis utilise $\sin\theta \approx \theta$.

### Corrigés

**Exercice 1.** $k = \dfrac{mg}{\Delta\ell_0} = \dfrac{0{,}10 \times 10}{0{,}040} = 25\ \text{N}\cdot\text{m}^{-1}$ et $T_0 = 2\pi\sqrt{\dfrac{0{,}10}{25}} \approx 0{,}40$ s.

**Exercice 2.**
1. $\omega_0 = \sqrt{\dfrac{25}{0{,}25}} = 10\ \text{rad}\cdot\text{s}^{-1}$. La vitesse est maximale à l'équilibre : $X_m = \dfrac{V_m}{\omega_0} = 4{,}0$ cm.
2. $x(0) = 0$ donne $\cos\varphi = 0$, et $v(0) > 0$ donne $\sin\varphi < 0$, donc $\varphi = -\dfrac{\pi}{2}$ : $x = 4{,}0\cos\left(10t - \dfrac{\pi}{2}\right) = 4{,}0\sin(10t)$, en cm.
3. $E_P = \dfrac{E}{2}$ donne $\dfrac{1}{2}kx^2 = \dfrac{1}{4}kX_m^2$, donc $x = \pm\dfrac{X_m}{\sqrt{2}} \approx \pm 2{,}8$ cm.

**Exercice 3.** $E = \dfrac{1}{2}m\ell^2\dot{\theta}^2 + mg\ell(1 - \cos\theta)$ est constante. En dérivant : $m\ell^2\dot{\theta}\ddot{\theta} + mg\ell\dot{\theta}\sin\theta = 0$, donc $\ddot{\theta} + \dfrac{g}{\ell}\sin\theta = 0$. Pour de petits angles, $\sin\theta \approx \theta$, d'où $\ddot{\theta} + \dfrac{g}{\ell}\theta = 0$.
