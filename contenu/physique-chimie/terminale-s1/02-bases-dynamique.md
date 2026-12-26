---
titre: Bases de la dynamique
slug: ts1-pc-bases-dynamique-cours
genre: fiche_cours
acces: gratuit
statut: publiee
mode: generee_ia_relue
niveau: terminale
serie: s1
matiere: physique-chimie
chapitre: bases-dynamique
duree_minutes: 60
validateur: Omar Nguer
valide_le: 2026-12-26
sources: Programme officiel de sciences physiques, Terminales S1 et S2 (2008)
---

# Bases de la dynamique

La dynamique relie le mouvement à ses **causes**, les forces. Elle repose sur trois lois énoncées par Newton en 1687. Avec elles, on peut prévoir le mouvement d'une balle, d'une voiture ou d'un satellite.

**À la fin du chapitre, tu dois savoir :**

- déterminer la position d'un centre d'inertie ;
- choisir un référentiel galiléen et énoncer les trois lois de Newton ;
- appliquer le théorème du centre d'inertie et le théorème de l'énergie cinétique ;
- calculer un moment d'inertie avec le théorème d'Huygens ;
- appliquer le théorème de l'accélération angulaire (propre à la S1) ;
- utiliser la conservation de la quantité de mouvement lors d'un choc.

---

## 1. Centre d'inertie

Quand un solide se déplace, un seul de ses points a un mouvement particulièrement simple : son **centre d'inertie** $G$. Pour un solide homogène qui possède un centre de symétrie, $G$ est ce centre.

**Relation barycentrique.** Pour un système de points $A_i$ de masses $m_i$, et pour un point $O$ quelconque :
$$
\overrightarrow{OG} = \frac{m_1\overrightarrow{OA_1} + m_2\overrightarrow{OA_2} + \dots}{m_1 + m_2 + \dots}
$$
Pour un assemblage de solides, on remplace chaque solide par son propre centre d'inertie, affecté de sa masse.

> **Exemple.** Deux boules de $2{,}0$ kg et $3{,}0$ kg sont fixées aux extrémités $A$ et $B$ d'une tige de masse négligeable, avec $AB = 50$ cm. Alors $AG = \dfrac{3{,}0 \times 50}{2{,}0 + 3{,}0} = 30$ cm : $G$ est plus près de la boule la plus lourde.

---

## 2. Quantité de mouvement

La **quantité de mouvement** d'un point de masse $m$ et de vitesse $\vec{v}$ est $\vec{p} = m\vec{v}$, en $\text{kg}\cdot\text{m}\cdot\text{s}^{-1}$.

Pour un système de masse totale $M$, c'est la somme des quantités de mouvement de ses points, et elle vaut :
$$
\vec{P} = M\,\vec{v}_G
$$

---

## 3. Principe de l'inertie et référentiels galiléens

**Première loi de Newton (principe de l'inertie).** Dans un référentiel galiléen, si la somme des forces extérieures appliquées à un système est nulle, son centre d'inertie est immobile ou animé d'un mouvement rectiligne uniforme.

Un système soumis à des forces qui se compensent est dit **pseudo-isolé** ; il est **isolé** s'il ne subit aucune force.

**Référentiel galiléen.** C'est un référentiel dans lequel le principe de l'inertie est vérifié.
- Le référentiel héliocentrique est galiléen avec une très bonne approximation.
- Le référentiel géocentrique convient pour l'étude des satellites.
- Le référentiel terrestre convient pour les expériences courtes, au laboratoire.
- Tout référentiel en translation rectiligne uniforme par rapport à un référentiel galiléen est lui-même galiléen. Un véhicule qui freine ou qui tourne ne l'est pas.

---

## 4. Relation fondamentale et théorème du centre d'inertie

**Relation fondamentale de la dynamique.** Dans un référentiel galiléen :
$$
\sum\vec{F}_{ext} = \frac{d\vec{P}}{dt}
$$

**Théorème du centre d'inertie (deuxième loi de Newton).** Si la masse $m$ du système est constante :
$$
\sum\vec{F}_{ext} = m\,\vec{a}_G
$$
Les forces **intérieures** au système n'interviennent pas.

**Troisième loi de Newton (interactions).** Si un corps $A$ exerce une force sur un corps $B$, alors $B$ exerce sur $A$ une force opposée : $\vec{F}_{A/B} = -\vec{F}_{B/A}$.

**Méthode, à suivre dans chaque exercice :**
1. délimiter le **système** ;
2. choisir le **référentiel**, supposé galiléen ;
3. faire le **bilan des forces extérieures** et un schéma ;
4. écrire $\sum\vec{F}_{ext} = m\vec{a}_G$ ;
5. **projeter** sur des axes bien choisis ;
6. conclure et vérifier l'unité.

> **Exemple.** Une caisse de $10$ kg est tirée sur un sol horizontal par une force horizontale de $40$ N. Les frottements valent $10$ N.
> - Système : la caisse. Référentiel terrestre, supposé galiléen.
> - Forces : poids $\vec{P}$, réaction normale $\vec{R}_N$, traction $\vec{F}$, frottement $\vec{f}$.
> - $\vec{P} + \vec{R}_N + \vec{F} + \vec{f} = m\vec{a}_G$. En projection sur l'axe du mouvement : $F - f = ma$.
> - $a = \dfrac{40 - 10}{10} = 3{,}0\ \text{m}\cdot\text{s}^{-2}$.

---

## 5. Moment d'inertie et théorème d'Huygens

Le **moment d'inertie** $J_\Delta$ d'un solide par rapport à un axe $\Delta$ mesure sa résistance à la mise en rotation. Pour un ensemble de points à la distance $r_i$ de l'axe : $J_\Delta = \sum m_i r_i^2$, en $\text{kg}\cdot\text{m}^2$.

| Solide homogène de masse $M$ | Axe passant par $G$ | $J_G$ |
|---|---|---|
| Cerceau de rayon $R$ | axe du cerceau | $MR^2$ |
| Cylindre plein ou disque de rayon $R$ | axe de révolution | $\dfrac{1}{2}MR^2$ |
| Boule pleine de rayon $R$ | un diamètre | $\dfrac{2}{5}MR^2$ |
| Tige de longueur $L$ | perpendiculaire à la tige | $\dfrac{1}{12}ML^2$ |

**Théorème d'Huygens.** Pour un axe $\Delta$ parallèle à l'axe $\Delta_G$ qui passe par $G$, à la distance $d$ :
$$
J_\Delta = J_{\Delta_G} + M\,d^2
$$

> **Exemple.** Pour une tige tournant autour d'une de ses extrémités, $d = \dfrac{L}{2}$ : $J = \dfrac{1}{12}ML^2 + \dfrac{1}{4}ML^2 = \dfrac{1}{3}ML^2$.

---

## 6. Théorème de l'accélération angulaire

**Moment d'une force.** Soit un solide mobile autour d'un axe fixe $\Delta$, que l'on oriente. Pour une force $\vec{F}$ située dans un plan perpendiculaire à $\Delta$, à la distance $d$ de l'axe (le « bras de levier ») :
$$
\mathcal{M}_\Delta(\vec{F}) = \pm F \times d
$$
On met le signe $+$ si la force fait tourner dans le sens positif choisi, et le signe $-$ sinon. L'unité est le $\text{N}\cdot\text{m}$. Une force dont la droite d'action **coupe l'axe** ou lui est **parallèle** a un moment nul.

**Théorème.** Dans un référentiel galiléen, pour un solide en rotation autour d'un axe fixe $\Delta$ :
$$
\sum\mathcal{M}_\Delta(\vec{F}_{ext}) = J_\Delta\,\ddot{\theta}
$$

C'est l'équivalent de $\sum\vec{F}_{ext} = m\vec{a}_G$ pour la rotation :

| Translation | Rotation autour d'un axe fixe |
|---|---|
| force $\vec{F}$ | moment $\mathcal{M}_\Delta(\vec{F})$ |
| masse $m$ | moment d'inertie $J_\Delta$ |
| accélération $a$ | accélération angulaire $\ddot{\theta}$ |

Si la somme des moments est nulle, $\ddot{\theta} = 0$ : le solide est immobile ou tourne à vitesse constante. Si elle est constante, la rotation est uniformément variée.

**Méthode pour une poulie et un solide accroché à un fil :**
1. appliquer le théorème du centre d'inertie au solide ;
2. appliquer le théorème de l'accélération angulaire à la poulie ;
3. écrire que le fil ne glisse pas et ne s'étire pas : $a = R\,\ddot{\theta}$. S'il a une masse négligeable, la tension est la même à ses deux bouts.

> **Exemple.** Un solide de masse $m = 1{,}0$ kg est accroché à un fil enroulé sur une poulie, assimilée à un disque de masse $M = 2{,}0$ kg et de rayon $R = 10$ cm. On le lâche ($g = 10\ \text{m}\cdot\text{s}^{-2}$).
> - Solide, sur un axe vertical vers le bas : $mg - T = ma$.
> - Poulie : le poids et la réaction de l'axe ont un moment nul. Il reste $T R = J_\Delta\,\ddot{\theta} = \dfrac{1}{2}MR^2 \times \dfrac{a}{R}$, donc $T = \dfrac{1}{2}Ma$.
> - On additionne : $mg = \left(m + \dfrac{M}{2}\right)a$, donc $a = \dfrac{1{,}0 \times 10}{1{,}0 + 1{,}0} = 5{,}0\ \text{m}\cdot\text{s}^{-2}$ et $T = 5{,}0$ N.
>
> À cause de l'inertie de la poulie, le solide tombe moins vite qu'en chute libre.

---

## 7. Théorème de l'énergie cinétique

**Énergie cinétique :**
- solide en translation : $E_C = \dfrac{1}{2}mv^2$ ;
- solide en rotation autour d'un axe fixe : $E_C = \dfrac{1}{2}J_\Delta\omega^2$ ;
- solide qui roule : $E_C = \dfrac{1}{2}mv_G^2 + \dfrac{1}{2}J_G\omega^2$.

**Théorème.** Dans un référentiel galiléen, la variation de l'énergie cinétique d'un solide entre deux instants est égale à la somme des travaux des forces extérieures :
$$
E_{C_2} - E_{C_1} = \sum W(\vec{F}_{ext})
$$

Il est très pratique quand on cherche une **vitesse** sans avoir besoin du temps. Rappels : $W(\vec{P}) = \pm mgh$ (positif en descente), et une force perpendiculaire au déplacement ne travaille pas.

> **Exemple.** Un solide de $0{,}50$ kg, lâché sans vitesse, glisse de $2{,}0$ m sur un plan incliné de $30°$. Les frottements valent $1{,}0$ N et $g = 10\ \text{m}\cdot\text{s}^{-2}$.
> - $W(\vec{P}) = mgd\sin 30° = 0{,}50 \times 10 \times 2{,}0 \times 0{,}5 = 5{,}0$ J ; $W(\vec{f}) = -1{,}0 \times 2{,}0 = -2{,}0$ J ; $W(\vec{R}_N) = 0$.
> - $\dfrac{1}{2}mv^2 = 3{,}0$ J, donc $v = \sqrt{\dfrac{2 \times 3{,}0}{0{,}50}} \approx 3{,}5\ \text{m}\cdot\text{s}^{-1}$.

---

## 8. Conservation de la quantité de mouvement et chocs

Si un système est isolé ou pseudo-isolé, $\dfrac{d\vec{P}}{dt} = \vec{0}$ : sa **quantité de mouvement se conserve**. Lors d'un choc, très bref, on l'applique entre l'instant juste avant et l'instant juste après :
$$
m_1\vec{v}_1 + m_2\vec{v}_2 = m_1\vec{v}_1' + m_2\vec{v}_2'
$$

- **Choc élastique :** l'énergie cinétique totale se conserve aussi.
- **Choc inélastique :** une partie de l'énergie cinétique est perdue (chaleur, déformation). Si les deux solides restent accrochés, le choc est **parfaitement mou**.

> **Exemple.** Un chariot de $2{,}0$ kg lancé à $3{,}0\ \text{m}\cdot\text{s}^{-1}$ heurte un chariot de $1{,}0$ kg immobile.
> - **S'ils restent accrochés :** $2{,}0 \times 3{,}0 = 3{,}0 \times V$, donc $V = 2{,}0\ \text{m}\cdot\text{s}^{-1}$. L'énergie cinétique passe de $9{,}0$ J à $6{,}0$ J : $3{,}0$ J sont perdus.
> - **Si le choc est élastique :** les deux conservations donnent $v_1' = \dfrac{m_1 - m_2}{m_1 + m_2}v_1 = 1{,}0\ \text{m}\cdot\text{s}^{-1}$ et $v_2' = \dfrac{2m_1}{m_1 + m_2}v_1 = 4{,}0\ \text{m}\cdot\text{s}^{-1}$. On vérifie : $\dfrac{1}{2} \times 2{,}0 \times 1{,}0^2 + \dfrac{1}{2} \times 1{,}0 \times 4{,}0^2 = 9{,}0$ J.

---

## À retenir

- Les lois de Newton s'appliquent dans un référentiel **galiléen**.
- $\sum\vec{F}_{ext} = \vec{0}$ : $\vec{v}_G$ est constant. Sinon, $\sum\vec{F}_{ext} = m\vec{a}_G$.
- Huygens : $J_\Delta = J_{\Delta_G} + Md^2$.
- Rotation autour d'un axe fixe : $\sum\mathcal{M}_\Delta(\vec{F}_{ext}) = J_\Delta\,\ddot{\theta}$, avec $\mathcal{M} = \pm F d$. Fil sans glissement : $a = R\,\ddot{\theta}$.
- Énergie cinétique : $\Delta E_C = \sum W(\vec{F}_{ext})$.
- Lors d'un choc, la quantité de mouvement se conserve ; l'énergie cinétique ne se conserve que si le choc est élastique.

---

## Exercices d'application

On prend $g = 10\ \text{m}\cdot\text{s}^{-2}$.

**Exercice 1.** Un ascenseur de masse totale $600$ kg démarre vers le haut avec une accélération de $1{,}5\ \text{m}\cdot\text{s}^{-2}$. Calculer la tension du câble. Que vaut-elle quand l'ascenseur monte à vitesse constante ?

**Indices.**

- Fais le bilan des forces sur l'ascenseur : il y en a deux, verticales et de sens contraires.
- Projette $\sum\vec{F} = m\vec{a}$ sur un axe vertical orienté vers le haut. À vitesse constante, que vaut $a$ ?

**Exercice 2.** Une voiture de $1\,000$ kg roule à $20\ \text{m}\cdot\text{s}^{-1}$ et freine jusqu'à l'arrêt sur $40$ m. Calculer la force de freinage, supposée constante, avec le théorème de l'énergie cinétique.

**Indices.**

- Théorème de l'énergie cinétique : $\Delta E_C = \sum W(\vec{F})$. Quelles forces travaillent quand la route est horizontale ?
- La vitesse finale est nulle, et le travail d'une force constante opposée au mouvement est $-f\,d$.

**Exercice 3.** Un cylindre plein homogène roule sans glisser sur un plan incliné. Il part sans vitesse et descend d'une hauteur $h = 1{,}5$ m. Établir l'expression de sa vitesse en bas, puis la calculer. On rappelle que $v_G = R\omega$ et que la réaction du plan ne travaille pas.

**Indices.**

- Le cylindre avance et tourne à la fois : $E_C = \dfrac{1}{2}mv^2 + \dfrac{1}{2}J\omega^2$, avec $J = \dfrac{1}{2}mR^2$ pour un cylindre plein.
- Remplace $\omega$ par $\dfrac{v}{R}$, puis applique le théorème de l'énergie cinétique. Seul le poids travaille : $W = mgh$.

**Exercice 4.** Une balle de $10$ g se plante à $300\ \text{m}\cdot\text{s}^{-1}$ dans un bloc de bois de $1{,}99$ kg immobile, posé sur un sol lisse. Calculer la vitesse de l'ensemble, puis l'énergie cinétique perdue.

**Indices.**

- Pendant le choc, la quantité de mouvement de l'ensemble {balle + bloc} se conserve.
- Attention aux unités : la masse de la balle en kg. Pour l'énergie perdue, compare $E_C$ juste avant et juste après le choc.

**Exercice 5.** Un fil de masse négligeable passe sur une poulie, assimilée à un disque de masse $M = 0{,}40$ kg et de rayon $R = 10$ cm, mobile sans frottement autour de son axe. À ses extrémités sont accrochés deux solides de masses $m_1 = 1{,}0$ kg et $m_2 = 0{,}80$ kg. On lâche l'ensemble sans vitesse.
1. Calculer l'accélération des solides et l'accélération angulaire de la poulie.
2. Calculer les tensions du fil de chaque côté. Pourquoi sont-elles différentes ?

**Indices.**

- 1) Écris une équation pour chaque solide et une pour la poulie, en prenant comme sens positif celui du mouvement : $m_1$ descend et $m_2$ monte. La tension n'est pas la même des deux côtés.
- 1) Le fil ne glisse pas : $a = R\ddot{\theta}$. Additionne les trois équations après avoir divisé celle de la poulie par $R$. 2) Reviens à l'équation de chaque solide.

**Exercice 6.** Un disque de moment d'inertie $J_\Delta = 2{,}0 \cdot 10^{-2}\ \text{kg}\cdot\text{m}^2$ tourne à $300$ tours par minute. On coupe le moteur : il ralentit sous l'effet d'un couple de frottement constant, de moment $0{,}050\ \text{N}\cdot\text{m}$.
1. Calculer son accélération angulaire.
2. Calculer la durée du freinage et le nombre de tours effectués avant l'arrêt.

**Indices.**

- 1) Le couple de frottement s'oppose à la rotation : quel est le signe de son moment ? 2) Convertis la vitesse en $\text{rad}\cdot\text{s}^{-1}$.
- 2) Le mouvement est circulaire uniformément varié : utilise $\omega = \ddot{\theta}\,t + \omega_0$, puis $\omega^2 - \omega_0^2 = 2\ddot{\theta}\,\Delta\theta$.

### Corrigés

**Exercice 1.** Système : l'ascenseur, soumis à $\vec{P}$ et $\vec{T}$. Sur un axe vertical vers le haut : $T - mg = ma$, donc $T = m(g + a) = 600 \times 11{,}5 = 6\,900$ N. À vitesse constante, $a = 0$ et $T = mg = 6\,000$ N.

**Exercice 2.** Seule la force de freinage travaille (le poids et la réaction normale sont perpendiculaires au déplacement) : $0 - \dfrac{1}{2}mv^2 = -f\,d$, donc $f = \dfrac{1\,000 \times 20^2}{2 \times 40} = 5\,000$ N.

**Exercice 3.** $E_C = \dfrac{1}{2}mv^2 + \dfrac{1}{2} \times \dfrac{1}{2}mR^2 \times \dfrac{v^2}{R^2} = \dfrac{3}{4}mv^2$. Le théorème donne $\dfrac{3}{4}mv^2 = mgh$, donc $v = \sqrt{\dfrac{4gh}{3}} = \sqrt{20} \approx 4{,}5\ \text{m}\cdot\text{s}^{-1}$.

**Exercice 4.** $0{,}010 \times 300 = 2{,}00 \times V$, donc $V = 1{,}5\ \text{m}\cdot\text{s}^{-1}$. Avant le choc, $E_C = \dfrac{1}{2} \times 0{,}010 \times 300^2 = 450$ J ; après, $\dfrac{1}{2} \times 2{,}00 \times 1{,}5^2 = 2{,}25$ J. L'énergie perdue est d'environ $448$ J.

**Exercice 5.**
1. Solide 1 : $m_1g - T_1 = m_1a$. Solide 2 : $T_2 - m_2g = m_2a$. Poulie : $(T_1 - T_2)R = \dfrac{1}{2}MR^2 \times \dfrac{a}{R}$, soit $T_1 - T_2 = \dfrac{1}{2}Ma$. On additionne : $(m_1 - m_2)g = \left(m_1 + m_2 + \dfrac{M}{2}\right)a$, donc $a = \dfrac{0{,}20 \times 10}{1{,}8 + 0{,}20} = 1{,}0\ \text{m}\cdot\text{s}^{-2}$ et $\ddot{\theta} = \dfrac{a}{R} = 10\ \text{rad}\cdot\text{s}^{-2}$.
2. $T_1 = m_1(g - a) = 9{,}0$ N et $T_2 = m_2(g + a) = 8{,}8$ N. Il faut $T_1 > T_2$ pour que le moment total ne soit pas nul et que la poulie se mette à tourner.

**Exercice 6.**
1. $J_\Delta\,\ddot{\theta} = -0{,}050$, donc $\ddot{\theta} = -\dfrac{0{,}050}{2{,}0 \cdot 10^{-2}} = -2{,}5\ \text{rad}\cdot\text{s}^{-2}$.
2. $\omega_0 = \dfrac{2\pi \times 300}{60} \approx 31{,}4\ \text{rad}\cdot\text{s}^{-1}$. Durée : $t = \dfrac{31{,}4}{2{,}5} \approx 12{,}6$ s. Angle : $\Delta\theta = \dfrac{31{,}4^2}{2 \times 2{,}5} \approx 197$ rad, soit environ $31$ tours.
