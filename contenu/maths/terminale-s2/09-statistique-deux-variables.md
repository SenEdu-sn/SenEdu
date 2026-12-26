---
titre: Statistique à deux variables
slug: ts2-maths-statistique-deux-variables-cours
genre: fiche_cours
acces: gratuit
statut: publiee
mode: generee_ia_relue
niveau: terminale
serie: s2
matiere: maths
chapitre: statistique-deux-variables
duree_minutes: 20
validateur: Omar Nguer
valide_le: 2026-12-25
sources: Programme officiel de mathématiques, Terminales S2 et S4 (2006)
---

# Statistique à deux variables

On étudie ici deux caractères mesurés sur les mêmes individus : la taille et le poids d'élèves, les dépenses de publicité et les ventes d'une entreprise, le temps de révision et la note obtenue… La question est de savoir s'il existe un lien **affine** entre les deux, et de s'en servir pour faire des **prévisions**. Au bac, c'est souvent un exercice entièrement calculatoire, où la rigueur et la présentation comptent beaucoup.

**À la fin du chapitre, tu dois savoir :**

- représenter une série double par un nuage de points et placer le point moyen ;
- calculer variances, covariance et coefficient de corrélation linéaire ;
- déterminer les droites de régression par la méthode des moindres carrés ;
- juger si un ajustement affine est pertinent, et l'utiliser pour une prévision.

---

## 1. Série statistique double et nuage de points

Une **série statistique double** est une liste de $n$ couples $(x_i\,;y_i)$, où $x_i$ et $y_i$ sont les valeurs des deux caractères $X$ et $Y$ pour le $i$-ème individu.

Dans un repère, les points $M_i(x_i\,;y_i)$ forment le **nuage de points** de la série. Sa forme donne une première idée : si les points sont à peu près alignés, on peut chercher un **ajustement affine**, c'est-à-dire une droite qui résume le nuage.

**Exemple fil rouge.** Une entreprise relève le nombre de ses clients (en milliers) sur cinq années consécutives, numérotées de $1$ à $5$ :

| Rang de l'année $x_i$ | $1$ | $2$ | $3$ | $4$ | $5$ |
|---|---|---|---|---|---|
| Clients (milliers) $y_i$ | $3$ | $5$ | $6$ | $8$ | $9$ |

---

## 2. Point moyen

Le **point moyen** du nuage est le point $G(\bar{x}\,;\bar{y})$, où :
$$
\bar{x} = \frac{1}{n}\sum_{i=1}^{n} x_i \qquad\qquad \bar{y} = \frac{1}{n}\sum_{i=1}^{n} y_i
$$

> **Exemple fil rouge.** $\bar{x} = \dfrac{1 + 2 + 3 + 4 + 5}{5} = 3$ et $\bar{y} = \dfrac{3 + 5 + 6 + 8 + 9}{5} = \dfrac{31}{5} = 6{,}2$. Donc $G(3\,;6{,}2)$.

---

## 3. Variance, écart-type et covariance

**Variances et écarts-types** (on utilise en pratique la forme développée) :
$$
V(x) = \frac{1}{n}\sum_{i=1}^{n} x_i^2 - \bar{x}^2 \qquad V(y) = \frac{1}{n}\sum_{i=1}^{n} y_i^2 - \bar{y}^2 \qquad \sigma_x = \sqrt{V(x)} \qquad \sigma_y = \sqrt{V(y)}
$$

**Covariance :**
$$
\text{cov}(x, y) = \frac{1}{n}\sum_{i=1}^{n} x_i y_i - \bar{x}\,\bar{y}
$$
Contrairement à une variance, la covariance peut être négative. Son signe indique le sens de la tendance : positive si $y$ a tendance à augmenter quand $x$ augmente, négative sinon.

**Conseil de présentation :** dresse un tableau avec les colonnes $x_i$, $y_i$, $x_i^2$, $y_i^2$ et $x_i y_i$, et une ligne des totaux.

> **Exemple fil rouge.**
>
> | $x_i$ | $y_i$ | $x_i^2$ | $y_i^2$ | $x_i y_i$ |
> |---|---|---|---|---|
> | $1$ | $3$ | $1$ | $9$ | $3$ |
> | $2$ | $5$ | $4$ | $25$ | $10$ |
> | $3$ | $6$ | $9$ | $36$ | $18$ |
> | $4$ | $8$ | $16$ | $64$ | $32$ |
> | $5$ | $9$ | $25$ | $81$ | $45$ |
> | **Total : $15$** | **$31$** | **$55$** | **$215$** | **$108$** |
>
> - $V(x) = \dfrac{55}{5} - 3^2 = 11 - 9 = 2$ ;
> - $V(y) = \dfrac{215}{5} - 6{,}2^2 = 43 - 38{,}44 = 4{,}56$ ;
> - $\text{cov}(x, y) = \dfrac{108}{5} - 3 \times 6{,}2 = 21{,}6 - 18{,}6 = 3$.

---

## 4. Droites de régression (méthode des moindres carrés)

La **méthode des moindres carrés** consiste à choisir la droite qui rend la plus petite possible la somme des carrés des écarts verticaux entre les points du nuage et la droite.

**Droite de régression de $y$ en $x$**, notée $D_{y/x}$, d'équation $y = ax + b$, avec :
$$
a = \frac{\text{cov}(x, y)}{V(x)} \qquad\qquad b = \bar{y} - a\,\bar{x}
$$

**Droite de régression de $x$ en $y$**, notée $D_{x/y}$, d'équation $x = a'y + b'$, avec :
$$
a' = \frac{\text{cov}(x, y)}{V(y)} \qquad\qquad b' = \bar{x} - a'\,\bar{y}
$$

Les deux droites passent par le point moyen $G$. On utilise $D_{y/x}$ pour estimer $y$ connaissant $x$, et $D_{x/y}$ pour estimer $x$ connaissant $y$.

> **Exemple fil rouge.** $a = \dfrac{3}{2} = 1{,}5$ et $b = 6{,}2 - 1{,}5 \times 3 = 1{,}7$. La droite de régression de $y$ en $x$ a pour équation $y = 1{,}5x + 1{,}7$.
>
> De même, $a' = \dfrac{3}{4{,}56} = \dfrac{25}{38} \approx 0{,}658$ et $b' = 3 - \dfrac{25}{38} \times 6{,}2 = -\dfrac{41}{38} \approx -1{,}079$, donc $D_{x/y}$ : $x \approx 0{,}658\,y - 1{,}079$.

---

## 5. Coefficient de corrélation linéaire

$$
r = \frac{\text{cov}(x, y)}{\sigma_x\,\sigma_y}
$$

**Propriétés :**
- $-1 \leq r \leq 1$, et $r$ a le signe de la covariance ;
- $r^2 = a \times a'$ (produit des coefficients directeurs des deux droites de régression) ;
- si $|r| = 1$, les points sont parfaitement alignés.

**Interprétation.** Plus $|r|$ est proche de $1$, plus les points sont proches d'une droite, et plus l'ajustement affine est justifié. En pratique, on considère souvent la corrélation comme **forte** quand $|r| \geq 0{,}87$, ce qui autorise des prévisions avec la droite de régression. Si $|r|$ est proche de $0$, un ajustement affine n'a pas de sens (ce qui n'exclut pas un autre type de lien).

> **Exemple fil rouge.** $r = \dfrac{3}{\sqrt{2} \times \sqrt{4{,}56}} \approx 0{,}993$. La corrélation linéaire est très forte et positive : l'ajustement affine est justifié. On vérifie que $r^2 \approx 0{,}987 = 1{,}5 \times \dfrac{25}{38}$.

---

## 6. Prévisions

Quand la corrélation est forte, on utilise la droite de régression pour estimer une valeur **en dehors** du tableau, en supposant que la tendance se poursuit.

> **Exemple fil rouge.** Pour l'année de rang $7$, la droite $D_{y/x}$ donne $y = 1{,}5 \times 7 + 1{,}7 = 12{,}2$ : on peut prévoir environ $12\,200$ clients.

Une prévision reste une **estimation** : elle suppose que la tendance observée continue, et elle est d'autant moins fiable qu'on s'éloigne des valeurs du tableau.

---

## À retenir

- Point moyen : $G(\bar{x}\,;\bar{y})$.
- $V(x) = \overline{x^2} - \bar{x}^2$ et $\text{cov}(x, y) = \overline{xy} - \bar{x}\,\bar{y}$ (où $\overline{x^2}$ et $\overline{xy}$ sont les moyennes des $x_i^2$ et des $x_i y_i$).
- $D_{y/x}$ : $y = ax + b$ avec $a = \dfrac{\text{cov}(x, y)}{V(x)}$ et $b = \bar{y} - a\bar{x}$. Elle passe par $G$.
- $r = \dfrac{\text{cov}(x, y)}{\sigma_x\sigma_y}$, entre $-1$ et $1$ ; corrélation forte si $|r| \geq 0{,}87$.
- Prévision : on remplace $x$ par la valeur voulue dans l'équation de $D_{y/x}$.

---

## Exercices d'application

**Exercice.** Un professeur relève, pour cinq élèves, le temps de révision hebdomadaire $x$ (en heures) et le nombre d'erreurs $y$ commises à un test.

| $x_i$ (heures) | $2$ | $4$ | $6$ | $8$ | $10$ |
|---|---|---|---|---|---|
| $y_i$ (erreurs) | $15$ | $13$ | $10$ | $8$ | $4$ |

1. Calculer les coordonnées du point moyen $G$.
2. Calculer $V(x)$, $V(y)$ et $\text{cov}(x, y)$.
3. Calculer le coefficient de corrélation linéaire $r$ (arrondi à $10^{-3}$) et interpréter.
4. Déterminer une équation de la droite de régression de $y$ en $x$.
5. Estimer le nombre d'erreurs d'un élève qui révise $12$ heures par semaine.

**Indices.**

- Fais un tableau avec les colonnes $x_i$, $y_i$, $x_i^2$, $y_i^2$ et $x_iy_i$, puis calcule les sommes : toutes les questions s'en servent.
- 2) $V(x) = \dfrac{\sum x_i^2}{n} - \bar{x}^2$ et $\text{cov}(x, y) = \dfrac{\sum x_iy_i}{n} - \bar{x}\,\bar{y}$. 3) $r = \dfrac{\text{cov}(x, y)}{\sqrt{V(x)}\sqrt{V(y)}}$. Son signe est celui de la covariance.
- 4) $a = \dfrac{\text{cov}(x, y)}{V(x)}$, et la droite passe par $G$ : tu en déduis $b$. 5) Remplace $x$ par $12$ dans l'équation de la droite.

### Corrigé

1. $\bar{x} = \dfrac{30}{5} = 6$ et $\bar{y} = \dfrac{50}{5} = 10$, donc $G(6\,;10)$.
2. On calcule $\sum x_i^2 = 220$, $\sum y_i^2 = 574$ et $\sum x_i y_i = 246$. Donc :
   - $V(x) = \dfrac{220}{5} - 6^2 = 44 - 36 = 8$ ;
   - $V(y) = \dfrac{574}{5} - 10^2 = 114{,}8 - 100 = 14{,}8$ ;
   - $\text{cov}(x, y) = \dfrac{246}{5} - 6 \times 10 = 49{,}2 - 60 = -10{,}8$.
3. $r = \dfrac{-10{,}8}{\sqrt{8} \times \sqrt{14{,}8}} \approx -0{,}993$. Comme $|r| \geq 0{,}87$, la corrélation linéaire est forte. Elle est négative : plus un élève révise, moins il fait d'erreurs.
4. $a = \dfrac{-10{,}8}{8} = -1{,}35$ et $b = 10 - (-1{,}35) \times 6 = 18{,}1$. La droite de régression de $y$ en $x$ a pour équation $y = -1{,}35x + 18{,}1$.
5. Pour $x = 12$ : $y = -1{,}35 \times 12 + 18{,}1 = 1{,}9$. On peut estimer qu'il fera environ $2$ erreurs.
