---
titre: Gravitation universelle
slug: ts2-pc-gravitation-universelle-cours
genre: fiche_cours
acces: gratuit
statut: publiee
mode: generee_ia_relue
niveau: terminale
serie: s1, s2
matiere: physique-chimie
chapitre: gravitation-universelle
duree_minutes: 45
validateur: Omar Nguer
valide_le: 2026-12-26
sources: Programme officiel de sciences physiques, Terminales S1 et S2 (2008)
---

# Gravitation universelle

La même force fait tomber une mangue et retient la Lune autour de la Terre : c'est l'idée géniale de Newton. Ce chapitre donne la loi de cette force et l'applique aux satellites, qui servent aujourd'hui aux télécommunications, à la météo et au GPS.

**À la fin du chapitre, tu dois savoir :**

- énoncer la loi de gravitation, y compris sous forme vectorielle ;
- distinguer champ de gravitation et champ de pesanteur ;
- établir la vitesse et la période d'un satellite en orbite circulaire ;
- utiliser la troisième loi de Kepler pour trouver la masse d'un astre ;
- calculer l'énergie d'un satellite et la vitesse de libération.

Données : $G = 6{,}67 \cdot 10^{-11}$ SI ; masse de la Terre $M_T = 5{,}98 \cdot 10^{24}$ kg ; rayon de la Terre $R_T = 6\,380$ km.

---

## 1. Loi de la gravitation universelle

Deux corps ponctuels $A$ et $B$, de masses $m_A$ et $m_B$, distants de $r$, s'attirent avec des forces opposées, portées par la droite $(AB)$, de valeur :
$$
F = G\,\frac{m_A m_B}{r^2} \qquad\qquad \vec{F}_{A/B} = -G\,\frac{m_A m_B}{r^2}\,\vec{u}_{AB}
$$
où $\vec{u}_{AB}$ est le vecteur unitaire dirigé de $A$ vers $B$. Le signe $-$ traduit l'**attraction**. La loi reste valable pour des astres à répartition sphérique de masse, $r$ étant alors la distance entre leurs **centres**.

**Comparaison avec la loi de Coulomb.** Les deux lois ont la même forme, en $\dfrac{1}{r^2}$. Mais la gravitation est toujours attractive, et elle est négligeable à l'échelle des particules : dans l'atome d'hydrogène, la force électrostatique entre le proton et l'électron est environ $10^{39}$ fois plus grande.

---

## 2. Champ de gravitation et champ de pesanteur

Un corps de masse $M$ crée autour de lui un **champ de gravitation**. À la distance $r$ de son centre :
$$
\mathcal{G}(r) = \frac{GM}{r^2} \qquad\qquad \vec{F} = m\,\vec{\mathcal{G}}
$$
Il est dirigé vers le centre et s'exprime en $\text{m}\cdot\text{s}^{-2}$ (ou $\text{N}\cdot\text{kg}^{-1}$).

**Variation avec l'altitude.** Au sol, $\mathcal{G}_0 = \dfrac{GM_T}{R_T^2}$. À l'altitude $h$, avec $r = R_T + h$ :
$$
\mathcal{G}(h) = \mathcal{G}_0\,\frac{R_T^2}{(R_T + h)^2}
$$

**Différence avec la pesanteur.** Le champ de pesanteur $\vec{g}$ tient compte, en plus, de la **rotation de la Terre** sur elle-même. L'écart est inférieur à $0{,}4\,\%$ : on confond donc souvent les deux, et on note $g_0 \approx 9{,}8\ \text{m}\cdot\text{s}^{-2}$.

> **Exemple.** Au sol : $\mathcal{G}_0 = \dfrac{6{,}67 \cdot 10^{-11} \times 5{,}98 \cdot 10^{24}}{(6{,}38 \cdot 10^6)^2} \approx 9{,}80\ \text{m}\cdot\text{s}^{-2}$. À $400$ km d'altitude : $9{,}80 \times \left(\dfrac{6\,380}{6\,780}\right)^2 \approx 8{,}68\ \text{m}\cdot\text{s}^{-2}$. La pesanteur n'a donc pas disparu : un astronaute flotte parce qu'il **tombe** en même temps que sa station.

---

## 3. Satellite en orbite circulaire

On étudie un satellite de masse $m$ dans le référentiel **géocentrique**, supposé galiléen. Il décrit un cercle de rayon $r = R_T + h$, de centre le centre de la Terre.

**Le mouvement est uniforme.** La seule force est la force de gravitation, dirigée vers le centre. L'accélération est donc purement normale : $a_t = \dfrac{dv}{dt} = 0$, et $v$ est constante.

**Vitesse.** Sur la normale : $G\dfrac{mM_T}{r^2} = m\dfrac{v^2}{r}$, donc :
$$
v = \sqrt{\frac{GM_T}{r}} = R_T\sqrt{\frac{g_0}{r}}
$$

**Période.** $T = \dfrac{2\pi r}{v}$, donc :
$$
T = 2\pi\sqrt{\frac{r^3}{GM_T}}
$$
$v$ et $T$ ne dépendent **pas de la masse** du satellite. Plus il est haut, plus il est lent et plus sa période est longue.

> **Exemple (station spatiale, $h = 400$ km).** $r = 6{,}78 \cdot 10^6$ m, donc $v = \sqrt{\dfrac{3{,}99 \cdot 10^{14}}{6{,}78 \cdot 10^6}} \approx 7{,}67 \cdot 10^3\ \text{m}\cdot\text{s}^{-1}$ et $T = \dfrac{2\pi r}{v} \approx 5{,}55 \cdot 10^3$ s, soit environ $93$ min.

---

## 4. Troisième loi de Kepler

En élevant la période au carré :
$$
\frac{T^2}{r^3} = \frac{4\pi^2}{GM}
$$
Ce rapport est **le même pour tous les satellites d'un même astre** de masse $M$. La courbe $T^2 = f(r^3)$ est donc une droite passant par l'origine, de pente $\dfrac{4\pi^2}{GM}$.

**Application : peser un astre.** En mesurant $r$ et $T$ pour un de ses satellites :
$$
M = \frac{4\pi^2 r^3}{G\,T^2}
$$

> **Exemple.** Io, satellite de Jupiter, a une orbite de rayon $4{,}22 \cdot 10^8$ m et une période de $1{,}53 \cdot 10^5$ s. Donc $M_J = \dfrac{4\pi^2 \times (4{,}22 \cdot 10^8)^3}{6{,}67 \cdot 10^{-11} \times (1{,}53 \cdot 10^5)^2} \approx 1{,}90 \cdot 10^{27}$ kg, environ $320$ fois la masse de la Terre.

---

## 5. Satellite géostationnaire

Un satellite **géostationnaire** reste immobile par rapport au sol. Pour cela :
- son orbite est dans le **plan de l'équateur** ;
- il tourne **dans le même sens que la Terre**, d'ouest en est ;
- sa période est celle de rotation de la Terre : $T = 86\,164$ s (un jour sidéral).

La troisième loi de Kepler donne :
$$
r = \left(\frac{GM_T T^2}{4\pi^2}\right)^{1/3} \approx 4{,}22 \cdot 10^7\ \text{m}, \qquad h = r - R_T \approx 3{,}58 \cdot 10^7\ \text{m}
$$
soit environ $36\,000$ km d'altitude. Ces satellites servent à la télévision, au téléphone et à la météo.

---

## 6. Énergie d'un satellite et vitesse de libération

**Énergie potentielle de gravitation** (en choisissant $E_P = 0$ à l'infini) :
$$
E_P = -\frac{GM_T\,m}{r}
$$

**Énergie mécanique en orbite circulaire.** Comme $E_C = \dfrac{1}{2}mv^2 = \dfrac{GM_T\,m}{2r}$ :
$$
E = E_C + E_P = -\frac{GM_T\,m}{2r}
$$
On a donc $E = -E_C = \dfrac{E_P}{2}$. Cette énergie est négative : le satellite est **lié** à la Terre.

**Vitesse de libération.** C'est la vitesse minimale à donner à un corps, au sol, pour qu'il s'éloigne indéfiniment. À la limite, il arrive à l'infini avec une vitesse nulle, donc $E = 0$ : $\dfrac{1}{2}mv_L^2 - \dfrac{GM_T\,m}{R_T} = 0$, d'où :
$$
v_L = \sqrt{\frac{2GM_T}{R_T}} = \sqrt{2g_0R_T} \approx 11{,}2\ \text{km}\cdot\text{s}^{-1}
$$

---

## À retenir

- $F = G\dfrac{m_A m_B}{r^2}$ et $\mathcal{G} = \dfrac{GM}{r^2}$, avec $r = R_T + h$ (**jamais $h$ seul**).
- Orbite circulaire : $v = \sqrt{\dfrac{GM_T}{r}}$ et $T = 2\pi\sqrt{\dfrac{r^3}{GM_T}}$.
- Kepler : $\dfrac{T^2}{r^3} = \dfrac{4\pi^2}{GM}$.
- Géostationnaire : plan équatorial, même sens que la Terre, $T = 86\,164$ s, $h \approx 36\,000$ km.
- $E_P = -\dfrac{GM_T m}{r}$ et $E = -\dfrac{GM_T m}{2r}$.

---

## Exercices d'application

**Exercice 1.** À quelle altitude le champ de gravitation terrestre est-il quatre fois plus petit qu'au sol ?

**Indices.**

- Écris le champ au sol et le champ à l'altitude $h$ : $\mathcal{G} = \dfrac{GM_T}{r^2}$, avec $r = R_T + h$.
- Fais le rapport des deux champs, puis prends la racine carrée des deux membres.

**Exercice 2.** Un satellite d'observation est en orbite circulaire à $h = 820$ km.
1. Calculer sa vitesse et sa période.
2. Combien de tours fait-il en un jour ($86\,400$ s) ?

**Indices.**

- 1) Le rayon de l'orbite se compte depuis le centre de la Terre : $r = R_T + h$, en mètres. Puis $v = \sqrt{\dfrac{GM_T}{r}}$.
- La période est la durée d'un tour : distance $2\pi r$ divisée par la vitesse. 2) Divise la durée d'un jour par la période.

**Exercice 3.** La Lune tourne autour de la Terre en $27{,}3$ jours, sur une orbite supposée circulaire. En déduire la distance Terre-Lune.

**Indices.**

- Utilise la troisième loi de Kepler : $\dfrac{T^2}{r^3} = \dfrac{4\pi^2}{GM_T}$.
- Convertis la période en secondes, puis isole $r^3$. Il reste une racine cubique à calculer.

**Exercice 4.** Un satellite de $1\,000$ kg est en orbite à $r_1 = 7\,000$ km. On veut l'amener à $r_2 = 8\,000$ km.
1. Quelle énergie faut-il lui fournir ?
2. Sa vitesse finale est-elle plus grande ou plus petite ? Commenter.

**Indices.**

- 1) L'énergie mécanique d'un satellite en orbite circulaire est $E = -\dfrac{GM_Tm}{2r}$. L'énergie à fournir est la différence $E_2 - E_1$.
- 2) Dans $v = \sqrt{\dfrac{GM_T}{r}}$, que devient $v$ quand $r$ augmente ?

### Corrigés

**Exercice 1.** $\dfrac{R_T^2}{(R_T + h)^2} = \dfrac{1}{4}$ donne $R_T + h = 2R_T$, donc $h = R_T = 6\,380$ km.

**Exercice 2.**
1. $r = 7{,}20 \cdot 10^6$ m. $v = \sqrt{\dfrac{3{,}99 \cdot 10^{14}}{7{,}20 \cdot 10^6}} \approx 7{,}44 \cdot 10^3\ \text{m}\cdot\text{s}^{-1}$ et $T = \dfrac{2\pi r}{v} \approx 6{,}08 \cdot 10^3$ s, soit environ $1$ h $41$ min.
2. $\dfrac{86\,400}{6\,080} \approx 14{,}2$ tours.

**Exercice 3.** $T = 27{,}3 \times 86\,400 = 2{,}36 \cdot 10^6$ s, et $r = \left(\dfrac{GM_T T^2}{4\pi^2}\right)^{1/3} \approx 3{,}83 \cdot 10^8$ m, soit $383\,000$ km.

**Exercice 4.**
1. $\Delta E = -\dfrac{GM_T m}{2r_2} + \dfrac{GM_T m}{2r_1} = \dfrac{3{,}99 \cdot 10^{17}}{2}\left(\dfrac{1}{7{,}0 \cdot 10^6} - \dfrac{1}{8{,}0 \cdot 10^6}\right) \approx 3{,}6 \cdot 10^9$ J.
2. $v = \sqrt{\dfrac{GM_T}{r}}$ diminue quand $r$ augmente : le satellite va moins vite. L'énergie fournie augmente l'énergie potentielle de plus que ce que perd l'énergie cinétique.
