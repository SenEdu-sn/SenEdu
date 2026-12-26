---
titre: Applications des bases de la dynamique
slug: ts2-pc-applications-dynamique-cours
genre: fiche_cours
acces: gratuit
statut: publiee
mode: generee_ia_relue
niveau: terminale
serie: s1, s2
matiere: physique-chimie
chapitre: applications-dynamique
duree_minutes: 60
validateur: Omar Nguer
valide_le: 2026-12-26
sources: Programme officiel de sciences physiques, Terminales S1 et S2 (2008)
---

# Applications des bases de la dynamique

On applique ici les lois de Newton à des mouvements concrets : un ballon lancé, une bille qui tombe dans l'huile, une voiture dans un virage, un électron entre deux plaques. La démarche est **toujours la même** : système, référentiel, bilan des forces, théorème, projection, interprétation.

**À la fin du chapitre, tu dois savoir :**

- établir les équations horaires et la trajectoire d'un projectile ;
- étudier un mouvement sur un plan incliné ou dans un fluide ;
- étudier un mouvement circulaire (pendule conique, virage, piste) ;
- étudier une particule chargée dans un champ électrostatique uniforme et calculer sa déviation.

---

## 1. Mouvement d'un projectile dans le champ de pesanteur

Un projectile est lancé de $O$ avec une vitesse $\vec{v}_0$ faisant un angle $\alpha$ avec l'horizontale. On néglige l'action de l'air.

![Trajectoire parabolique d'un projectile lancé de O avec la vitesse v0, flèche H et portée](/images/cours/p3-projectile.svg)

**Accélération.** Dans le référentiel terrestre supposé galiléen, la seule force est le poids : $m\vec{g} = m\vec{a}$, donc $\vec{a} = \vec{g}$. L'accélération **ne dépend pas de la masse**.

**Équations horaires.** Avec $(Ox)$ horizontal et $(Oy)$ vertical vers le haut, on intègre deux fois en tenant compte des conditions initiales :

| | Axe $(Ox)$ | Axe $(Oy)$ |
|---|---|---|
| Accélération | $a_x = 0$ | $a_y = -g$ |
| Vitesse | $v_x = v_0\cos\alpha$ | $v_y = -gt + v_0\sin\alpha$ |
| Position | $x = (v_0\cos\alpha)\,t$ | $y = -\dfrac{1}{2}gt^2 + (v_0\sin\alpha)\,t$ |

**Trajectoire.** On remplace $t = \dfrac{x}{v_0\cos\alpha}$ dans $y$ :
$$
y = -\frac{g}{2v_0^2\cos^2\alpha}\,x^2 + x\tan\alpha
$$
C'est une **parabole**, contenue dans le plan vertical de $\vec{v}_0$.

**Flèche et portée.** Au sommet, $v_y = 0$. Au point d'impact sur l'horizontale de $O$, $y = 0$ :
$$
H = \frac{v_0^2\sin^2\alpha}{2g} \qquad\qquad x_P = \frac{v_0^2\sin 2\alpha}{g}
$$
La portée est maximale pour $\alpha = 45°$.

**Cas de la chute libre** sans vitesse initiale, avec un axe vers le bas : $v = gt$, $z = \dfrac{1}{2}gt^2$ et $v^2 = 2gz$. En mesurant $z$ et $t$, on détermine $g$.

> **Exemple.** $v_0 = 20\ \text{m}\cdot\text{s}^{-1}$, $\alpha = 30°$, $g = 10\ \text{m}\cdot\text{s}^{-2}$. La flèche vaut $H = \dfrac{400 \times 0{,}25}{20} = 5{,}0$ m et la portée $x_P = \dfrac{400 \times \sin 60°}{10} \approx 35$ m, atteinte à $t = \dfrac{2v_0\sin\alpha}{g} = 2{,}0$ s.

---

## 2. Mouvement sur un plan incliné

Un solide de masse $m$ glisse vers le bas sur un plan incliné d'un angle $\alpha$. On projette $\vec{P} + \vec{R}_N + \vec{f} = m\vec{a}$ :
- perpendiculairement au plan : $R_N = mg\cos\alpha$ ;
- le long du plan, vers le bas : $mg\sin\alpha - f = ma$.

$$
a = g\sin\alpha - \frac{f}{m} \qquad \text{et, sans frottement,} \qquad a = g\sin\alpha
$$
Le mouvement est rectiligne uniformément varié. L'accélération est plus petite que $g$ : c'est une « chute ralentie », que Galilée utilisait déjà.

---

## 3. Chute verticale dans un fluide

Une bille tombe dans un fluide (huile, air). Elle subit son poids, la **poussée d'Archimède** $\Pi = \rho_{\text{fluide}}Vg$ vers le haut, et un frottement fluide opposé à la vitesse, par exemple $\vec{f} = -k\vec{v}$. Sur un axe vers le bas :
$$
m\frac{dv}{dt} = mg - \Pi - kv
$$

- Au début, $v$ est faible : la bille accélère.
- Quand $v$ augmente, le frottement augmente et l'accélération diminue.
- Quand les forces se compensent, l'accélération est nulle : la bille a atteint sa **vitesse limite** :
$$
v_\ell = \frac{mg - \Pi}{k}
$$
On distingue ainsi le **régime transitoire** et le **régime permanent**, où le mouvement est rectiligne uniforme.

---

## 4. Mouvements circulaires : pendule conique, virage, piste

Pour un mouvement circulaire, on projette sur la direction **normale**, orientée vers le centre, où $a_n = \dfrac{v^2}{R} = R\omega^2$.

**Pendule conique.** Une petite boule attachée à un fil de longueur $\ell$ décrit un cercle horizontal à vitesse angulaire $\omega$ constante. Le fil fait un angle $\theta$ avec la verticale, et le rayon vaut $r = \ell\sin\theta$.
- Horizontalement : $T\sin\theta = m\omega^2\ell\sin\theta$, donc $T = m\ell\omega^2$.
- Verticalement : $T\cos\theta = mg$.

$$
\cos\theta = \frac{g}{\ell\omega^2}
$$
Comme $\cos\theta < 1$, le pendule ne s'écarte de la verticale que si $\omega > \sqrt{\dfrac{g}{\ell}}$.

**Virage relevé.** Une voiture prend un virage de rayon $R$ à la vitesse $v$, sans frottement latéral. La réaction $\vec{R}_N$ est perpendiculaire à la route inclinée d'un angle $\alpha$ : $R_N\sin\alpha = \dfrac{mv^2}{R}$ et $R_N\cos\alpha = mg$, donc :
$$
\tan\alpha = \frac{v^2}{Rg}
$$

**Piste ou pendule dans un plan vertical.** On combine deux outils : le théorème de l'énergie cinétique donne $v$, puis la projection sur la normale donne la force cherchée. Pour un pendule de longueur $\ell$ lâché sans vitesse à l'angle $\theta_0$ :
$$
v^2 = 2g\ell(\cos\theta - \cos\theta_0) \qquad\qquad T = mg(3\cos\theta - 2\cos\theta_0)
$$

> **Exemple.** Pour un pendule conique avec $\ell = 40$ cm, $\omega = 6{,}0\ \text{rad}\cdot\text{s}^{-1}$ et $g = 10\ \text{m}\cdot\text{s}^{-2}$ : $\cos\theta = \dfrac{10}{0{,}40 \times 36} \approx 0{,}694$, donc $\theta \approx 46°$.

---

## 5. Particule chargée dans un champ électrostatique uniforme

Une particule de charge $q$ et de masse $m$ subit la force $\vec{F} = q\vec{E}$. Son poids est négligeable, donc $\vec{a} = \dfrac{q\vec{E}}{m}$, **constante**. Entre deux plaques parallèles distantes de $d$, sous une tension $U$ : $E = \dfrac{U}{d}$, et $\vec{E}$ est dirigé vers la plaque de plus bas potentiel.

**Si $\vec{v}_0$ est parallèle à $\vec{E}$ (ou nulle) :** le mouvement est rectiligne uniformément varié. Une particule partant du repos et accélérée par une tension $U_0$ acquiert la vitesse :
$$
\frac{1}{2}mv_0^2 = |q|\,U_0 \qquad\Longrightarrow\qquad v_0 = \sqrt{\frac{2|q|U_0}{m}}
$$

**Si $\vec{v}_0$ est perpendiculaire à $\vec{E}$ :** avec $(Ox)$ dans le sens de $\vec{v}_0$ et $(Oy)$ dans le sens de la force, $x = v_0t$ et $y = \dfrac{1}{2}\dfrac{|q|E}{m}t^2$. La trajectoire est une **parabole** :
$$
y = \frac{|q|E}{2mv_0^2}\,x^2
$$

---

## 6. Déflexion électrique et oscilloscope

![Faisceau d'électrons dévié entre deux plaques horizontales puis frappant un écran](/images/cours/p3-deflexion.svg)

Les plaques ont une longueur $\ell$. À la sortie ($x = \ell$) :
$$
y_S = \frac{|q|E\ell^2}{2mv_0^2} \qquad\qquad \tan\theta = \frac{|q|E\ell}{mv_0^2}
$$
La particule sort **sans toucher les plaques** si $y_S < \dfrac{d}{2}$. Ensuite, elle n'est plus soumise à aucune force : son mouvement est rectiligne uniforme.

**Déviation sur l'écran.** La tangente à la sortie passe par le milieu $I$ des plaques. Si $D$ est la distance de $I$ à l'écran :
$$
Y = D\tan\theta = \frac{|q|\ell D}{mdv_0^2}\,U
$$
$Y$ est **proportionnelle à la tension** $U$. C'est le principe de l'oscilloscope : on lit une tension en mesurant une déviation.

> **Exemple.** Des électrons accélérés sous $U_0 = 1\,000$ V entrent entre des plaques de longueur $\ell = 5{,}0$ cm, distantes de $d = 2{,}0$ cm, sous $U = 100$ V. L'écran est à $D = 20$ cm.
> - Comme $mv_0^2 = 2|q|U_0$ : $y_S = \dfrac{U\ell^2}{4dU_0} = \dfrac{100 \times (0{,}050)^2}{4 \times 0{,}020 \times 1\,000} \approx 3{,}1$ mm, inférieur à $\dfrac{d}{2} = 10$ mm : les électrons sortent.
> - $Y = \dfrac{U\ell D}{2dU_0} = \dfrac{100 \times 0{,}050 \times 0{,}20}{2 \times 0{,}020 \times 1\,000} = 2{,}5$ cm.

---

## À retenir

- Projectile : $\vec{a} = \vec{g}$, mouvement uniforme sur $(Ox)$, uniformément varié sur $(Oy)$, trajectoire parabolique.
- Plan incliné sans frottement : $a = g\sin\alpha$.
- Chute dans un fluide : régime transitoire, puis vitesse limite.
- Mouvement circulaire : on projette sur la normale, avec $a_n = \dfrac{v^2}{R}$.
- Champ $\vec{E}$ uniforme : $\vec{a} = \dfrac{q\vec{E}}{m}$. Déviation sur l'écran proportionnelle à $U$.

---

## Exercices d'application

On prend $g = 10\ \text{m}\cdot\text{s}^{-2}$, $e = 1{,}6 \cdot 10^{-19}$ C et $m_e = 9{,}1 \cdot 10^{-31}$ kg.

**Exercice 1.** Une balle est lancée **horizontalement** à $15\ \text{m}\cdot\text{s}^{-1}$ du haut d'un immeuble de $20$ m.
1. Établir l'équation de sa trajectoire.
2. À quelle distance du pied de l'immeuble touche-t-elle le sol ? Avec quelle vitesse ?

**Indices.**

- Étudie séparément les deux axes : horizontalement, aucune force, donc la vitesse est constante ; verticalement, c'est une chute libre sans vitesse initiale.
- 1) Écris $x(t)$ et $y(t)$ avec l'axe $(Oy)$ vers le bas, puis élimine $t$.
- 2) Au sol, $y = 20$ m. La vitesse se calcule avec ses deux composantes : $v = \sqrt{v_x^2 + v_y^2}$.

**Exercice 2.** Un solide de $2{,}0$ kg, lâché sans vitesse, glisse sur un plan incliné de $30°$. Il parcourt $4{,}0$ m en $2{,}0$ s. Calculer son accélération, puis la force de frottement.

**Indices.**

- L'accélération se trouve sans parler des forces : le solide part du repos, donc $d = \dfrac{1}{2}at^2$.
- Projette ensuite la deuxième loi de Newton sur la ligne de plus grande pente : $mg\sin\alpha - f = ma$.

**Exercice 3.** Quel doit être l'angle de relèvement d'un virage de rayon $100$ m pour qu'une voiture le prenne à $72\ \text{km}\cdot\text{h}^{-1}$ sans frottement latéral ?

**Indices.**

- La voiture ne subit que son poids et la réaction, perpendiculaire à la route. L'accélération est horizontale, dirigée vers le centre du virage, et vaut $\dfrac{v^2}{R}$.
- Projette sur l'horizontale et sur la verticale, puis fais le quotient : tu obtiens $\tan\alpha$. Pense à convertir la vitesse en m/s.

**Exercice 4.** Un pendule simple ($\ell = 1{,}0$ m, $m = 100$ g) est lâché sans vitesse à $60°$ de la verticale. Calculer sa vitesse et la tension du fil au passage par la verticale.

**Indices.**

- Pour la vitesse, utilise le théorème de l'énergie cinétique. La hauteur de chute est $\ell(1 - \cos 60°)$.
- Pour la tension, projette la deuxième loi de Newton sur la direction du fil, au point le plus bas : l'accélération normale vaut $\dfrac{v^2}{\ell}$.

**Exercice 5.** Calculer la vitesse d'un électron accéléré, à partir du repos, par une tension de $1\,000$ V.

**Indices.**

- L'énergie cinétique gagnée par l'électron est égale au travail de la force électrique : $eU$.
- Écris $\dfrac{1}{2}m_ev^2 = eU$ et isole $v$.

### Corrigés

**Exercice 1.**
1. Origine en haut de l'immeuble, $(Oy)$ vers le bas : $x = 15t$ et $y = 5t^2$, donc $y = \dfrac{5}{225}x^2 = \dfrac{x^2}{45}$.
2. Au sol, $y = 20$ m : $x = \sqrt{45 \times 20} = 30$ m, à $t = 2{,}0$ s. Alors $v_x = 15$ et $v_y = 10 \times 2{,}0 = 20\ \text{m}\cdot\text{s}^{-1}$, donc $v = \sqrt{15^2 + 20^2} = 25\ \text{m}\cdot\text{s}^{-1}$.

**Exercice 2.** $d = \dfrac{1}{2}at^2$ donne $a = \dfrac{2 \times 4{,}0}{2{,}0^2} = 2{,}0\ \text{m}\cdot\text{s}^{-2}$. Puis $f = m(g\sin\alpha - a) = 2{,}0 \times (5{,}0 - 2{,}0) = 6{,}0$ N.

**Exercice 3.** $v = 20\ \text{m}\cdot\text{s}^{-1}$ : $\tan\alpha = \dfrac{400}{100 \times 10} = 0{,}40$, donc $\alpha \approx 22°$.

**Exercice 4.** $v^2 = 2g\ell(1 - \cos 60°) = 10$, donc $v \approx 3{,}2\ \text{m}\cdot\text{s}^{-1}$. $T = mg + \dfrac{mv^2}{\ell} = 1{,}0 + 1{,}0 = 2{,}0$ N, le double du poids.

**Exercice 5.** $v_0 = \sqrt{\dfrac{2 \times 1{,}6 \cdot 10^{-19} \times 1\,000}{9{,}1 \cdot 10^{-31}}} \approx 1{,}9 \cdot 10^7\ \text{m}\cdot\text{s}^{-1}$.
