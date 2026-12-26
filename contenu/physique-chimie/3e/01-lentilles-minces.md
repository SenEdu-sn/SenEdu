---
titre: Lentilles minces
slug: 3e-pc-lentilles-minces-cours
genre: fiche_cours
acces: gratuit
statut: brouillon
mode: generee_ia_relue
niveau: 3e
serie:
matiere: physique-chimie
chapitre: lentilles-minces
duree_minutes: 40
validateur: Omar Nguer
valide_le:
sources: Programmes de sciences physiques du cycle moyen, Sénégal (2008), fascicule ADEM Dakar
---

# Lentilles minces

Lunettes, loupe, appareil photo, et même ton œil : tous fonctionnent grâce à des **lentilles**. Ce chapitre explique comment une lentille forme une image, et pourquoi certaines personnes ont besoin de lunettes.

**À la fin du chapitre, tu dois savoir :**

- reconnaître une lentille convergente et une lentille divergente ;
- calculer une vergence ;
- construire l'image d'un objet et donner ses caractéristiques ;
- calculer un grandissement ;
- expliquer les défauts de l'œil et leur correction.

---

## 1. Les deux sortes de lentilles

Une **lentille** est un milieu transparent limité par deux faces, dont une au moins est courbe. Elle est **mince** si son épaisseur est petite par rapport aux rayons de ses faces.

| | Convergente | Divergente |
|---|---|---|
| Bords | **minces**, centre épais | **épais**, centre mince |
| Effet sur un faisceau parallèle | il se rassemble en un point | il s'écarte |
| Vue de près sur un texte | elle **grossit** les lettres | elle les rapetisse |

![Symboles des lentilles convergente et divergente, et trajet d'un faisceau parallèle à l'axe](/images/cours/pc3-lentilles.svg)

---

## 2. Vocabulaire, distance focale et vergence

- L'**axe optique principal** est la droite qui passe par les centres des deux faces.
- Le **centre optique** $O$ est le point de l'axe situé au milieu de la lentille. Un rayon qui passe par $O$ n'est pas dévié.
- Le **foyer image** $F'$ est le point de l'axe où se rassemblent les rayons arrivés parallèles à l'axe (lentille convergente).
- Le **foyer objet** $F$ est le symétrique de $F'$ par rapport à $O$.
- La **distance focale** $f$ est la distance $OF'$.

**Vergence.** Elle mesure le pouvoir de la lentille à faire converger la lumière :
$$
C = \frac{1}{f}
$$
$f$ est en **mètres** et $C$ en **dioptries** ($\delta$). La vergence est **positive** pour une lentille convergente et **négative** pour une lentille divergente.

> **Exemple.** Une lentille convergente a une distance focale de $20$ cm. $f = 0{,}20$ m, donc $C = \dfrac{1}{0{,}20} = 5\ \delta$.

Plus la distance focale est courte, plus la lentille est convergente.

---

## 3. Construire une image

L'objet $AB$ est placé perpendiculairement à l'axe, avec $A$ sur l'axe. On cherche l'image $B'$ de $B$ avec deux des **trois rayons particuliers** :
1. le rayon qui passe par $O$ n'est **pas dévié** ;
2. le rayon **parallèle à l'axe** sort en passant par $F'$ ;
3. le rayon qui passe par $F$ sort **parallèle à l'axe**.

$B'$ est à l'intersection des rayons sortants. $A'$ est sur l'axe, à la verticale de $B'$.

![Construction de l'image d'un objet placé à 6 cm d'une lentille convergente de distance focale 2 cm](/images/cours/pc3-image.svg)

> **Exemple.** $f = 2$ cm, $OA = 6$ cm et $AB = 2$ cm. Sur le schéma, on mesure $OA' = 3$ cm et $A'B' = 1$ cm. L'image est **réelle**, **renversée** et **plus petite** que l'objet.

**Pour une lentille divergente,** l'image d'un objet réel est toujours **virtuelle, droite et plus petite** que l'objet.

---

## 4. Caractéristiques d'une image et grandissement

- **Réelle** : on peut la recevoir sur un écran. **Virtuelle** : on ne la voit qu'à travers la lentille.
- **Droite** : même sens que l'objet. **Renversée** : sens contraire.
- **Plus grande, plus petite ou égale** à l'objet.

**Grandissement :**
$$
G = \frac{A'B'}{AB}
$$
Il n'a pas d'unité. Si $G > 1$, l'image est plus grande que l'objet. Dans l'exemple, $G = \dfrac{1}{2} = 0{,}5$.

**Image donnée par une lentille convergente, selon la position de l'objet :**

| Position de l'objet | Image | Utilisation |
|---|---|---|
| Très loin | réelle, renversée, très petite, dans le plan de $F'$ | œil, appareil photo |
| $OA > 2f$ | réelle, renversée, plus petite | appareil photo |
| $OA = 2f$ | réelle, renversée, de même taille | |
| $f < OA < 2f$ | réelle, renversée, plus grande | projecteur |
| $OA = f$ | pas d'image nette (rayons parallèles) | |
| $OA < f$ | **virtuelle, droite, plus grande** | loupe |

---

## 5. La loupe

Une loupe est une lentille convergente de courte distance focale. On place l'objet **entre le foyer objet $F$ et la lentille**. Les rayons sortants ne se coupent pas : on les prolonge en arrière, en pointillés, et on trouve une image virtuelle, droite et agrandie.

![Construction de l'image virtuelle donnée par une loupe](/images/cours/pc3-loupe.svg)

> **Exemple.** $f = 4$ cm, $OA = 2$ cm et $AB = 1$ cm. Le schéma donne $OA' = 4$ cm et $A'B' = 2$ cm, du même côté que l'objet : $G = 2$.

---

## 6. L'œil et ses défauts

Dans l'œil, le **cristallin** joue le rôle d'une lentille convergente et la **rétine** celui d'un écran. Dans un œil normal, l'image d'un objet éloigné se forme **sur la rétine**. Pour voir de près, le cristallin se bombe : c'est l'**accommodation**.

![Œil myope et œil hypermétrope, sans correction puis avec le verre qui convient](/images/cours/pc3-oeil.svg)

| Défaut | Ce qui se passe | On voit mal | Correction |
|---|---|---|---|
| **Myopie** | l'œil est trop convergent : l'image se forme **en avant** de la rétine | de loin | lentille **divergente** ($C < 0$) |
| **Hypermétropie** | l'œil n'est pas assez convergent : l'image se formerait **en arrière** de la rétine | surtout de près | lentille **convergente** ($C > 0$) |
| **Presbytie** | avec l'âge, le cristallin ne peut plus assez se bomber | de près | lentille **convergente** pour lire |

**Attention :** ne regarde **jamais** le Soleil à travers une lentille. Elle concentre la lumière et brûle la rétine.

---

## À retenir

- Convergente : bords minces, $C > 0$. Divergente : bords épais, $C < 0$.
- $C = \dfrac{1}{f}$, avec $f$ en mètres et $C$ en dioptries.
- Trois rayons : par $O$, non dévié ; parallèle à l'axe, sort par $F'$ ; par $F$, sort parallèle à l'axe.
- $G = \dfrac{A'B'}{AB}$.
- Loupe : objet entre $F$ et $O$, image virtuelle, droite et agrandie.
- Myopie : verres divergents. Hypermétropie et presbytie : verres convergents.

---

## Exercices d'application

**Exercice 1.** Calculer la vergence d'une lentille convergente de distance focale $50$ cm, puis la distance focale d'une lentille de vergence $8\ \delta$. Laquelle est la plus convergente ?

**Indices.**

- La vergence et la distance focale sont liées par $C = \dfrac{1}{f}$, avec $f$ en **mètres**.
- La lentille la plus convergente est celle qui a la plus grande vergence.

**Exercice 2.** Un objet $AB$ de $1$ cm est placé à $4{,}5$ cm d'une lentille convergente de distance focale $3$ cm.
1. Construire l'image à l'échelle $1$.
2. Donner ses caractéristiques et calculer le grandissement.

**Indices.**

- 1) Trace deux rayons particuliers à partir de $B$ : celui qui passe par le centre optique n'est pas dévié ; celui qui est parallèle à l'axe passe ensuite par le foyer image.
- 2) L'image $B'$ est à l'intersection des deux rayons. Mesure $A'B'$, puis calcule $G = \dfrac{A'B'}{AB}$.

**Exercice 3.** L'ordonnance de Fatou indique $C = -2{,}5\ \delta$ pour les deux yeux.
1. Quel type de lentille va-t-elle porter ? De quel défaut souffre-t-elle ?
2. Calculer la distance focale de ses verres, sans tenir compte du signe.

**Indices.**

- 1) Regarde le signe de la vergence : que veut-il dire ? Quel défaut de l'œil corrige-t-on avec ce type de lentille ?
- 2) Utilise $f = \dfrac{1}{C}$, puis convertis en centimètres.

**Exercice 4.** On veut lire de très petits caractères avec une lentille convergente de $10\ \delta$. À quelle distance maximale du texte faut-il la placer pour qu'elle serve de loupe ?

**Indices.**

- Une lentille convergente sert de loupe quand l'objet est placé entre la lentille et un point particulier. Lequel ?
- Calcule la distance focale à partir de la vergence.

### Corrigés

**Exercice 1.** $C = \dfrac{1}{0{,}50} = 2\ \delta$. $f = \dfrac{1}{8} = 0{,}125$ m, soit $12{,}5$ cm. La plus convergente est celle de $8\ \delta$.

**Exercice 2.**
1. Avec les rayons particuliers, on trouve $OA' = 9$ cm, de l'autre côté de la lentille.
2. $A'B' = 2$ cm : l'image est réelle, renversée et plus grande que l'objet. $G = \dfrac{2}{1} = 2$. C'est normal, car $f < OA < 2f$.

**Exercice 3.**
1. $C < 0$ : ce sont des lentilles **divergentes**. Fatou est **myope**.
2. $f = \dfrac{1}{2{,}5} = 0{,}40$ m, soit $40$ cm.

**Exercice 4.** $f = \dfrac{1}{10} = 0{,}10$ m $= 10$ cm. Le texte doit être entre le foyer et la lentille, donc à **moins de $10$ cm**.
