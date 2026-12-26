---
titre: Géométrie dans l'espace
slug: 3e-maths-geometrie-espace-cours
genre: fiche_cours
acces: gratuit
statut: publiee
mode: generee_ia_relue
niveau: 3e
serie:
matiere: maths
chapitre: geometrie-espace
duree_minutes: 45
validateur: Omar Nguer
valide_le: 2026-12-26
sources: Programmes de mathématiques du premier cycle, Sénégal (2006), fascicule ADEM Dakar
---

# Géométrie dans l'espace

Le toit d'une case est souvent un cône, celui d'un bâtiment peut être une pyramide. Combien de paille ou de tôle faut-il pour le couvrir ? Quel volume contient un seau ? Ce chapitre donne les formules et montre ce qui se passe quand on coupe une pyramide ou un cône parallèlement à sa base.

**À la fin du chapitre, tu dois savoir :**

- décrire une pyramide régulière et un cône de révolution ;
- calculer leurs aires latérales, leurs aires totales et leurs volumes ;
- réaliser le patron d'un cône ;
- utiliser le coefficient de réduction et calculer le volume d'un tronc.

---

## 1. Pyramide

Une **pyramide** est un solide qui a :
- une **base** : un polygone ;
- un **sommet** $S$, qui n'est pas dans le plan de la base ;
- des **faces latérales** : des triangles de sommet commun $S$.

Sa **hauteur** est la distance de $S$ au plan de la base : c'est la longueur $SH$, où $(SH)$ est perpendiculaire à la base en $H$.

**Pyramide régulière.** La base est un polygone régulier (triangle équilatéral, carré, hexagone régulier…) et $H$ est le **centre** de la base. Alors :
- toutes les arêtes latérales ont la même longueur ;
- les faces latérales sont des triangles **isocèles superposables**. La hauteur d'une de ces faces, issue de $S$, s'appelle l'**apothème**.

Un **tétraèdre** est une pyramide à base triangulaire.

![Pyramide régulière à base carrée, avec sa hauteur et son apothème, coupée par un plan parallèle à la base](/images/cours/3e-pyramide.svg)

---

## 2. Cône de révolution

On obtient un **cône de révolution** en faisant tourner un triangle rectangle autour d'un des côtés de l'angle droit.
- La **base** est un disque de rayon $r$.
- La **hauteur** $h = SO$ relie le sommet au centre de la base.
- Une **génératrice** relie le sommet à un point du cercle de base. Sa longueur est notée $g$.

Le triangle formé par la hauteur, un rayon et une génératrice est rectangle, donc :
$$
g^2 = h^2 + r^2
$$

![Cône de révolution et son patron, formé d'un disque et d'un secteur circulaire](/images/cours/3e-cone.svg)

---

## 3. Volumes

Pour une pyramide comme pour un cône :
$$
V = \frac{1}{3} \times \text{aire de la base} \times \text{hauteur}
$$
Pour un cône : $V = \dfrac{1}{3}\pi r^2 h$.

> **Exemples.**
> - Pyramide régulière à base carrée de côté $6$ cm et de hauteur $4$ cm : $V = \dfrac{1}{3} \times 36 \times 4 = 48\ \text{cm}^3$.
> - Cône de rayon $3$ cm et de hauteur $4$ cm : $V = \dfrac{1}{3}\pi \times 9 \times 4 = 12\pi \approx 37{,}7\ \text{cm}^3$.

**Unités :** $1\ \text{dm}^3 = 1$ litre et $1\ \text{m}^3 = 1\,000$ litres.

---

## 4. Aires latérales et totales

**Pyramide régulière :**
$$
\mathcal{A}_{\text{latérale}} = \frac{\text{périmètre de la base} \times \text{apothème}}{2}
$$

**Cône de révolution :**
$$
\mathcal{A}_{\text{latérale}} = \pi\,r\,g
$$

Dans les deux cas : aire totale $=$ aire latérale $+$ aire de la base.

> **Exemples (suite).**
> - **Pyramide.** L'apothème est l'hypoténuse d'un triangle rectangle de côtés $4$ (la hauteur) et $3$ (la moitié du côté) : $\sqrt{16 + 9} = 5$ cm. Aire latérale : $\dfrac{24 \times 5}{2} = 60\ \text{cm}^2$. Aire totale : $60 + 36 = 96\ \text{cm}^2$.
> - **Cône.** $g = \sqrt{4^2 + 3^2} = 5$ cm. Aire latérale : $15\pi \approx 47{,}1\ \text{cm}^2$. Aire totale : $15\pi + 9\pi = 24\pi \approx 75{,}4\ \text{cm}^2$.

---

## 5. Patron d'un cône

Le patron est formé d'un **disque** de rayon $r$ et d'un **secteur circulaire** de rayon $g$. L'arc du secteur a pour longueur le périmètre de la base, $2\pi r$. L'**angle de développement** $\alpha$ est donc tel que :
$$
\frac{\alpha}{360°} = \frac{2\pi r}{2\pi g} \qquad\text{soit}\qquad \alpha = 360° \times \frac{r}{g}
$$

> **Exemple (suite).** Pour $r = 3$ et $g = 5$ : $\alpha = 360 \times \dfrac{3}{5} = 216°$.

---

## 6. Section par un plan parallèle à la base

Si on coupe une pyramide ou un cône par un plan **parallèle à la base** :
- la section est une **réduction** de la base, de même forme ;
- on obtient un petit solide de même sommet, réduction du grand.

**Coefficient de réduction.** Si la petite hauteur est $SH'$ et la grande $SH$ :
$$
k = \frac{SH'}{SH} \qquad (0 < k < 1)
$$

| Grandeur | Elle est multipliée par |
|---|---|
| Longueurs | $k$ |
| Aires | $k^2$ |
| Volumes | $k^3$ |

> **Exemple (suite).** On coupe la pyramide précédente à mi-hauteur : $k = \dfrac{1}{2}$. Le côté de la section est $6 \times \dfrac{1}{2} = 3$ cm, son aire $36 \times \dfrac{1}{4} = 9\ \text{cm}^2$, et le volume de la petite pyramide $48 \times \dfrac{1}{8} = 6\ \text{cm}^3$.

---

## 7. Tronc de pyramide et tronc de cône

Le **tronc** est la partie située **entre la base et la section**. On calcule son volume par différence :
$$
V_{\text{tronc}} = V_{\text{grand}} - V_{\text{petit}} = V_{\text{grand}} \times (1 - k^3)
$$
De même, l'aire latérale du tronc est l'aire latérale du grand solide moins celle du petit.

> **Exemple (suite).** Volume du tronc : $48 - 6 = 42\ \text{cm}^3$.

Un seau, un abat-jour ou un gobelet ont la forme d'un tronc de cône.

---

## À retenir

- $V = \dfrac{1}{3} \times \text{base} \times \text{hauteur}$, pour la pyramide et pour le cône.
- Cône : $g^2 = h^2 + r^2$, aire latérale $\pi rg$, angle du patron $360° \times \dfrac{r}{g}$.
- Pyramide régulière : aire latérale $= \dfrac{\text{périmètre} \times \text{apothème}}{2}$.
- Réduction de coefficient $k$ : longueurs $\times k$, aires $\times k^2$, volumes $\times k^3$.
- Tronc : grand solide moins petit solide.

---

## Exercices d'application

**Exercice 1.** Un cône de révolution a pour rayon $5$ cm et pour génératrice $13$ cm. Calculer sa hauteur, son volume, son aire latérale et l'angle de développement de son patron (au degré près).

**Indices.**

- La hauteur, le rayon et la génératrice forment un triangle rectangle dont la génératrice est l'hypoténuse.
- Formules : $V = \dfrac{1}{3}\pi r^2h$, aire latérale $= \pi rg$ et angle du patron $= 360 \times \dfrac{r}{g}$.

**Exercice 2.** Une pyramide régulière $SABCD$ à base carrée a pour hauteur $SO = 12$ m et pour côté $AB = 10$ m.
1. Calculer son volume.
2. Calculer son apothème, puis son aire latérale.
3. On la coupe par un plan parallèle à la base, à $3$ m du sommet. Calculer le coefficient de réduction, puis le volume du tronc.

**Indices.**

- 1) $V = \dfrac{1}{3} \times \text{aire de la base} \times \text{hauteur}$. 2) L'apothème est l'hypoténuse d'un triangle rectangle formé avec la hauteur et la moitié d'un côté de la base.
- 2) Aire latérale : $\dfrac{\text{périmètre de la base} \times \text{apothème}}{2}$.
- 3) $k = \dfrac{\text{petite hauteur}}{\text{grande hauteur}}$. Les volumes sont multipliés par $k^3$. Le tronc est ce qui reste quand on enlève la petite pyramide.

**Exercice 3.** Le toit d'une case est un cône de rayon $3$ m et de hauteur $2$ m. On le couvre de paille. Quelle surface faut-il couvrir, au $\text{m}^2$ près ?

**Indices.**

- La surface à couvrir est l'aire **latérale** du cône, sans le disque de base.
- L'aire latérale utilise la génératrice, pas la hauteur : calcule-la d'abord avec le théorème de Pythagore.

**Exercice 4.** Un verre a la forme d'un cône de hauteur $10$ cm, pointe en bas. On le remplit jusqu'à la moitié de sa hauteur. Quelle fraction de son volume est occupée ?

**Indices.**

- Le liquide forme un petit cône, réduction du grand. Quel est le coefficient de réduction ?
- Quand les longueurs sont multipliées par $k$, les volumes sont multipliés par $k^3$.

### Corrigés

**Exercice 1.** $h = \sqrt{13^2 - 5^2} = \sqrt{144} = 12$ cm. $V = \dfrac{1}{3}\pi \times 25 \times 12 = 100\pi \approx 314\ \text{cm}^3$. Aire latérale : $\pi \times 5 \times 13 = 65\pi \approx 204\ \text{cm}^2$. $\alpha = 360 \times \dfrac{5}{13} \approx 138°$.

**Exercice 2.**
1. $V = \dfrac{1}{3} \times 100 \times 12 = 400\ \text{m}^3$.
2. Apothème : $\sqrt{12^2 + 5^2} = \sqrt{169} = 13$ m. Aire latérale : $\dfrac{40 \times 13}{2} = 260\ \text{m}^2$.
3. $k = \dfrac{3}{12} = \dfrac{1}{4}$. Petite pyramide : $400 \times \dfrac{1}{64} = 6{,}25\ \text{m}^3$. Tronc : $400 - 6{,}25 = 393{,}75\ \text{m}^3$.

**Exercice 3.** $g = \sqrt{3^2 + 2^2} = \sqrt{13} \approx 3{,}61$ m. Aire latérale : $\pi \times 3 \times \sqrt{13} \approx 34\ \text{m}^2$.

**Exercice 4.** Le liquide forme un cône réduit, de coefficient $k = \dfrac{1}{2}$. Son volume est $k^3 = \dfrac{1}{8}$ de celui du verre : le verre à moitié de sa hauteur n'est rempli qu'au **huitième**.
