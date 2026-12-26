---
titre: Transformations élémentaires de l'espace
slug: ts1-maths-transformations-espace-cours
genre: fiche_cours
acces: gratuit
statut: publiee
mode: generee_ia_relue
niveau: terminale
serie: s1
matiere: maths
chapitre: transformations-espace
duree_minutes: 45
validateur: Omar Nguer
valide_le: 2026-12-26
sources: Programme officiel de mathématiques, Terminales S1 et S3 (2006), publié par l'Office du Bac
---

# Transformations élémentaires de l'espace

Les transformations du plan se prolongent à l'espace : translations, homothéties, symétries, rotations. La grande nouveauté est la **réflexion par rapport à un plan**, qui sert de brique de base : en composant deux réflexions, on obtient toutes les translations et toutes les rotations.

**À la fin du chapitre, tu dois savoir :**

- construire l'image d'un point par une translation, une homothétie, une réflexion, une rotation ou un demi-tour ;
- utiliser leurs propriétés pour démontrer un alignement, un parallélisme ou une orthogonalité ;
- déterminer l'expression analytique d'une transformation simple ;
- composer deux réflexions ;
- décomposer une translation ou une rotation en deux réflexions.

---

## 1. Translations et homothéties

**Translation** de vecteur $\vec{u}$ : $\overrightarrow{MM'} = \vec{u}$. Elle n'a aucun point invariant si $\vec{u} \neq \vec{0}$.

**Homothétie** de centre $\Omega$ et de rapport $k \neq 0$ : $\overrightarrow{\Omega M'} = k\,\overrightarrow{\Omega M}$. Son seul point invariant est $\Omega$ (si $k \neq 1$).

| | Translation | Homothétie de rapport $k$ |
|---|---|---|
| Vecteurs | $\overrightarrow{M'N'} = \overrightarrow{MN}$ | $\overrightarrow{M'N'} = k\,\overrightarrow{MN}$ |
| Image d'une droite, d'un plan | une droite, un plan **parallèle** | une droite, un plan **parallèle** |
| Longueurs | conservées | multipliées par $\lvert k \rvert$ |
| Aires, volumes | conservés | multipliés par $k^2$, par $\lvert k \rvert^3$ |

Avec les coordonnées, l'homothétie de centre $\Omega(a\,;b\,;c)$ et de rapport $k$ s'écrit $x' - a = k(x - a)$, $y' - b = k(y - b)$, $z' - c = k(z - c)$.

> **Exemple.** $SABCD$ est une pyramide de volume $54$. Un plan parallèle à la base coupe $[SA]$ au tiers à partir de $S$. La petite pyramide est l'image de la grande par l'homothétie de centre $S$ et de rapport $\dfrac{1}{3}$ : son volume est $54 \times \dfrac{1}{27} = 2$.

---

## 2. Réflexion par rapport à un plan

**Définition.** La **réflexion de plan $P$**, notée $s_P$, associe à $M$ le point $M'$ tel que $P$ soit le **plan médiateur** de $[MM']$. Autrement dit, si $H$ est le projeté orthogonal de $M$ sur $P$, alors $H$ est le milieu de $[MM']$.

**Propriétés.**
- Les points invariants sont les points de $P$.
- $s_P \circ s_P$ est l'identité : $s_P$ est sa propre réciproque.
- C'est une isométrie : elle conserve les distances, les angles géométriques, les volumes. En revanche, elle **change l'orientation**, comme un miroir.
- Une droite perpendiculaire à $P$ est globalement invariante ; une droite contenue dans $P$ est invariante point par point.

**Expression analytique.** Si $P$ a pour équation $ax + by + cz + d = 0$ dans un repère orthonormé, on écrit $\overrightarrow{MM'} = \lambda\vec{n}$ avec $\vec{n}(a\,;b\,;c)$, puis on détermine $\lambda$ en disant que le milieu de $[MM']$ est dans $P$.

> **Exemple.** Réflexion de plan $P$ : $z = 0$. Le projeté de $M(x\,;y\,;z)$ est $H(x\,;y\,;0)$, donc $M'(x\,;y\,;-z)$.

---

## 3. Rotation autour d'un axe

**Définition.** Soit $\Delta$ une droite **orientée** par un vecteur $\vec{u}$ et $\theta$ un réel. La **rotation d'axe $\Delta$ et d'angle $\theta$** laisse fixes les points de $\Delta$. Pour un point $M$ qui n'est pas sur $\Delta$, on considère le plan $Q$ perpendiculaire à $\Delta$ passant par $M$, qui coupe $\Delta$ en $H$. L'image $M'$ est l'image de $M$ par la **rotation plane** de centre $H$ et d'angle $\theta$ dans le plan $Q$, orienté par $\vec{u}$.

**Conséquence.** Chaque plan perpendiculaire à l'axe est globalement invariant, et la rotation y agit comme une rotation du plan. La hauteur ne change pas : seul le point tourne.

**Propriétés.** C'est une isométrie qui conserve l'orientation. Si on change le sens de $\vec{u}$, l'angle $\theta$ devient $-\theta$.

**Cas de l'axe $(O\,;\vec{k})$ :**
$$
x' = x\cos\theta - y\sin\theta \qquad y' = x\sin\theta + y\cos\theta \qquad z' = z
$$

> **Exemple.** L'image de $M(2\,;0\,;5)$ par la rotation d'axe $(O\,;\vec{k})$ et d'angle $\dfrac{\pi}{2}$ est $M'(0\,;2\,;5)$.

---

## 4. Demi-tour

**Définition.** Le **demi-tour d'axe $\Delta$**, ou symétrie orthogonale d'axe $\Delta$, est la rotation d'axe $\Delta$ et d'angle $\pi$. Si $H$ est le projeté orthogonal de $M$ sur $\Delta$, alors $H$ est le milieu de $[MM']$.

Un demi-tour ne dépend pas de l'orientation de l'axe, et c'est sa propre réciproque.

**À ne pas confondre :** le demi-tour d'axe $\Delta$ (on passe par une **droite**), la réflexion de plan $P$ (on passe par un **plan**) et la symétrie centrale de centre $\Omega$ (on passe par un **point**), qui est l'homothétie de rapport $-1$.

> **Exemple.** Demi-tour d'axe $(O\,;\vec{k})$ : $M(x\,;y\,;z) \mapsto M'(-x\,;-y\,;z)$. Symétrie de centre $O$ : $M'(-x\,;-y\,;-z)$.

---

## 5. Composée de deux réflexions

**Plans parallèles.** Si $P_1 \parallel P_2$, alors $s_{P_2} \circ s_{P_1}$ est la **translation** de vecteur $2\overrightarrow{HK}$, où $H$ est un point de $P_1$ et $K$ son projeté orthogonal sur $P_2$.

**Plans sécants.** Si $P_1$ et $P_2$ se coupent selon une droite $\Delta$, alors $s_{P_2} \circ s_{P_1}$ est la **rotation d'axe $\Delta$**, dont l'angle est le **double** de l'angle qui mène de $P_1$ à $P_2$.

**Plans perpendiculaires.** L'angle vaut $2 \times \dfrac{\pi}{2} = \pi$ : la composée est le **demi-tour** d'axe $\Delta$. Dans ce cas, les deux réflexions commutent.

![Composée de deux réflexions de plans sécants, vue dans un plan perpendiculaire à l'axe](/images/cours/s1-reflexions-espace.svg)

*Pourquoi est-ce comme dans le plan ?* Dans un plan $Q$ perpendiculaire à $\Delta$, les réflexions de l'espace agissent comme des réflexions planes d'axes $P_1 \cap Q$ et $P_2 \cap Q$. On retrouve le résultat du chapitre « Applications affines et isométries du plan ».

> **Exemple.** $s_1$ est la réflexion de plan $z = 1$ et $s_2$ celle de plan $z = 4$. Alors $s_2 \circ s_1$ est la translation de vecteur $2 \times 3\,\vec{k} = 6\vec{k}$. Vérification : $z \mapsto 2 - z \mapsto 8 - (2 - z) = z + 6$.

---

## 6. Décomposer une translation ou une rotation

On lit les résultats précédents dans l'autre sens.

**Translation de vecteur $\vec{u} \neq \vec{0}$ :** $t = s_{P_2} \circ s_{P_1}$, où $P_1$ est un plan **quelconque** perpendiculaire à $\vec{u}$, et $P_2$ l'image de $P_1$ par la translation de vecteur $\dfrac{1}{2}\vec{u}$.

**Rotation d'axe $\Delta$ et d'angle $\theta$ :** $r = s_{P_2} \circ s_{P_1}$, où $P_1$ est un plan **quelconque** contenant $\Delta$, et $P_2$ l'image de $P_1$ par la rotation d'axe $\Delta$ et d'angle $\dfrac{\theta}{2}$.

On a donc une liberté : l'un des deux plans peut être choisi. **Pour composer deux rotations d'axes sécants**, on choisit comme plan commun celui qui contient les deux axes : il s'élimine.

> **Exemple.** Soient $d_1$ et $d_2$ les demi-tours d'axes $(O\,;\vec{i})$ et $(O\,;\vec{j})$. Le plan commun est $z = 0$. $d_1 = s_{(z=0)} \circ s_{(y=0)}$ et $d_2 = s_{(x=0)} \circ s_{(z=0)}$, donc $d_2 \circ d_1 = s_{(x=0)} \circ s_{(y=0)}$ : c'est le demi-tour d'axe $(O\,;\vec{k})$.

---

## À retenir

- Homothétie de rapport $k$ : longueurs $\times |k|$, aires $\times k^2$, volumes $\times |k|^3$. Droites et plans restent parallèles.
- Réflexion : le plan $P$ est le plan médiateur de $[MM']$.
- Rotation d'axe $\Delta$ : on travaille dans le plan perpendiculaire à l'axe passant par $M$. Demi-tour : angle $\pi$.
- Deux réflexions, plans parallèles : translation de vecteur $2\overrightarrow{HK}$. Plans sécants : rotation d'angle double. Plans perpendiculaires : demi-tour.
- Pour décomposer, on choisit librement un des deux plans.

---

## Exercices d'application

L'espace est muni d'un repère orthonormé direct $(O\,;\vec{i}, \vec{j}, \vec{k})$.

**Exercice 1.** Soit $P$ le plan d'équation $x + y + z - 3 = 0$ et $s$ la réflexion de plan $P$.
1. Déterminer l'expression analytique de $s$.
2. Calculer les coordonnées de l'image de $O$, et vérifier que le milieu est bien dans $P$.

**Indices.**

- 1) Écris $\overrightarrow{MM'} = \lambda\vec{n}$ avec $\vec{n}(1\,;1\,;1)$. Les coordonnées de $M'$ s'expriment alors avec $\lambda$.
- 1) Le milieu de $[MM']$ est dans $P$ : cela donne une équation d'inconnue $\lambda$. 2) Remplace $x$, $y$ et $z$ par $0$.

**Exercice 2.** $ABCDEFGH$ est un cube ($EFGH$ est la face opposée à $ABCD$, avec $E$ au-dessus de $A$). Déterminer la nature et les éléments caractéristiques de :
1. $s_{(EFG)} \circ s_{(ABC)}$ ;
2. $s_{(ADE)} \circ s_{(ABE)}$ ;
3. $s_{(ACG)} \circ s_{(ABE)}$.

**Indices.**

- Pour chaque question, demande-toi si les deux plans sont parallèles ou sécants. S'ils sont sécants, trouve leur droite commune.
- 3) Quel est l'angle entre $(ABE)$ et $(ACG)$ ? Regarde la face $ABCD$ : c'est l'angle entre $(AB)$ et $(AC)$.

**Exercice 3.** On note $r$ la rotation d'axe $(O\,;\vec{k})$ et d'angle $\dfrac{\pi}{3}$.
1. Donner l'expression analytique de $r$ et l'image de $A(2\,;0\,;1)$.
2. Décomposer $r$ en deux réflexions, la première étant la réflexion de plan $y = 0$. Donner une équation du deuxième plan.

**Indices.**

- 1) Utilise les formules du cours avec $\cos\dfrac{\pi}{3} = \dfrac{1}{2}$ et $\sin\dfrac{\pi}{3} = \dfrac{\sqrt{3}}{2}$.
- 2) Le deuxième plan contient l'axe et fait un angle de $\dfrac{\pi}{6}$ avec le premier. Regarde sa trace dans le plan $z = 0$ : quelle droite est-ce ?

**Exercice 4.** Soient $A(0\,;0\,;3)$ et $B(8\,;0\,;1)$, et $P$ le plan d'équation $z = 0$. On cherche le point $M$ de $P$ pour lequel $AM + MB$ est minimal.
1. Soit $A'$ l'image de $A$ par la réflexion de plan $P$. Montrer que $AM + MB = A'M + MB$ pour tout point $M$ de $P$.
2. En déduire la position de $M$ et la valeur minimale.

**Indices.**

- 1) Que peut-on dire des distances et des points de $P$ pour une réflexion ? 2) Quel est le plus court chemin entre $A'$ et $B$ ?
- 2) Cherche le point d'intersection de la droite $(A'B)$ et du plan $z = 0$ à l'aide d'une représentation paramétrique.

**Exercice 5.** $ABCD$ est un tétraèdre. $I$, $J$, $K$ sont les centres de gravité des triangles $ABC$, $ACD$ et $ADB$. Montrer que le plan $(IJK)$ est parallèle au plan $(BCD)$, et comparer l'aire du triangle $IJK$ à celle de $BCD$.

**Indices.**

- Note $B'$, $C'$, $D'$ les milieux de $[CD]$, $[DB]$ et $[BC]$. Sur quel segment se trouve $I$, et à quelle position ?
- Trouve l'homothétie de centre $A$ qui transforme $D'$ en $I$, $B'$ en $J$ et $C'$ en $K$. Compare ensuite les triangles $B'C'D'$ et $BCD$.

### Corrigés

**Exercice 1.**
1. $x' = x + \lambda$, $y' = y + \lambda$, $z' = z + \lambda$. Le milieu $\left(x + \dfrac{\lambda}{2}\,;y + \dfrac{\lambda}{2}\,;z + \dfrac{\lambda}{2}\right)$ est dans $P$ : $x + y + z + \dfrac{3\lambda}{2} - 3 = 0$, donc $\lambda = \dfrac{2(3 - x - y - z)}{3}$. On obtient $x' = \dfrac{x - 2y - 2z + 6}{3}$, $y' = \dfrac{-2x + y - 2z + 6}{3}$, $z' = \dfrac{-2x - 2y + z + 6}{3}$.
2. L'image de $O$ est $O'(2\,;2\,;2)$. Le milieu de $[OO']$ est $(1\,;1\,;1)$, et $1 + 1 + 1 - 3 = 0$.

**Exercice 2.**
1. Les plans sont parallèles : c'est la translation de vecteur $2\overrightarrow{AE}$.
2. Les plans sont perpendiculaires et se coupent selon $(AE)$ : c'est le demi-tour d'axe $(AE)$.
3. Les plans se coupent selon $(AE)$ et font un angle de $\dfrac{\pi}{4}$, de $(AB)$ vers $(AC)$ : c'est la rotation d'axe $(AE)$ et d'angle $\dfrac{\pi}{2}$, dans le sens qui amène $B$ sur $D$.

**Exercice 3.**
1. $x' = \dfrac{1}{2}x - \dfrac{\sqrt{3}}{2}y$, $y' = \dfrac{\sqrt{3}}{2}x + \dfrac{1}{2}y$, $z' = z$. L'image de $A$ est $A'(1\,;\sqrt{3}\,;1)$.
2. $r = s_{P_2} \circ s_{P_1}$, avec $P_1$ : $y = 0$ et $P_2$ l'image de $P_1$ par la rotation d'axe $(O\,;\vec{k})$ et d'angle $\dfrac{\pi}{6}$. Sa trace dans le plan $z = 0$ est la droite de coefficient directeur $\tan\dfrac{\pi}{6} = \dfrac{\sqrt{3}}{3}$ : $P_2$ a pour équation $y = \dfrac{\sqrt{3}}{3}x$.

**Exercice 4.**
1. $M \in P$ est invariant et une réflexion conserve les distances : $A'M = AM$.
2. $A'M + MB \geq A'B$, avec égalité quand $M$ est sur $[A'B]$. $A'(0\,;0\,;-3)$ : $(A'B)$ a pour représentation $x = 8t$, $y = 0$, $z = -3 + 4t$. $z = 0$ donne $t = \dfrac{3}{4}$, donc $M(6\,;0\,;0)$. La valeur minimale est $A'B = \sqrt{64 + 16} = 4\sqrt{5}$.

**Exercice 5.** $D'$ est le milieu de $[BC]$, donc $\overrightarrow{AI} = \dfrac{2}{3}\overrightarrow{AD'}$. De même $\overrightarrow{AJ} = \dfrac{2}{3}\overrightarrow{AB'}$ et $\overrightarrow{AK} = \dfrac{2}{3}\overrightarrow{AC'}$. L'homothétie $h$ de centre $A$ et de rapport $\dfrac{2}{3}$ transforme $D'$, $B'$, $C'$ en $I$, $J$, $K$. Elle transforme donc le plan $(B'C'D') = (BCD)$ en $(IJK)$, qui lui est parallèle. L'aire de $IJK$ est $\left(\dfrac{2}{3}\right)^2 = \dfrac{4}{9}$ de celle de $B'C'D'$. Or $B'C'D'$ est le triangle des milieux de $BCD$ : son aire est $\dfrac{1}{4}$ de celle de $BCD$. L'aire de $IJK$ est donc $\dfrac{4}{9} \times \dfrac{1}{4} = \dfrac{1}{9}$ de celle de $BCD$.
