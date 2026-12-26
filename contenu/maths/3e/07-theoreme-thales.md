---
titre: Théorème de Thalès
slug: 3e-maths-theoreme-thales-cours
genre: fiche_cours
acces: gratuit
statut: publiee
mode: generee_ia_relue
niveau: 3e
serie:
matiere: maths
chapitre: theoreme-thales
duree_minutes: 35
validateur: Omar Nguer
valide_le: 2026-12-26
sources: Programmes de mathématiques du premier cycle, Sénégal (2006), fascicule ADEM Dakar
---

# Théorème de Thalès

Comment mesurer la hauteur d'un baobab sans y grimper ? On compare son ombre à celle d'un bâton planté dans le sol. Cette idée, attribuée au savant grec Thalès, repose sur une propriété simple : des droites parallèles découpent des longueurs **proportionnelles**.

**À la fin du chapitre, tu dois savoir :**

- reconnaître une configuration de Thalès ;
- écrire l'égalité des rapports et calculer une longueur ;
- démontrer que deux droites sont parallèles avec la réciproque ;
- partager un segment en parties égales.

---

## 1. Configuration de Thalès

On est en **configuration de Thalès** quand :
- deux droites se coupent en un point $A$ ;
- elles sont coupées par **deux droites parallèles**, $(MN)$ et $(BC)$, avec $M \in (AB)$ et $N \in (AC)$.

![Deux configurations de Thalès : triangles emboîtés à gauche, configuration croisée à droite](/images/cours/3e-thales.svg)

À gauche, les triangles sont **emboîtés** : $M$ est sur le segment $[AB]$. À droite, la figure est **croisée** : $A$ est entre $M$ et $B$.

---

## 2. Théorème de Thalès

**Théorème.** Soit un triangle $ABC$, $M$ un point de $(AB)$ et $N$ un point de $(AC)$, distincts de $A$. Si $(MN)$ est parallèle à $(BC)$, alors :
$$
\frac{AM}{AB} = \frac{AN}{AC} = \frac{MN}{BC}
$$

**Pour ne pas se tromper :** les numérateurs sont les côtés du triangle $AMN$, les dénominateurs ceux du triangle $ABC$. Chaque fraction compare deux longueurs portées par la même droite ou par les deux parallèles.

---

## 3. Calculer une longueur

**Rédaction en trois temps :**
1. je vérifie les **hypothèses** : points alignés et droites parallèles ;
2. j'écris l'**égalité des trois rapports** ;
3. je **remplace** et je calcule avec le produit en croix.

> **Exemple.** $ABC$ est un triangle, $M \in [AB]$, $N \in [AC]$ et $(MN) \parallel (BC)$. $AM = 4$ cm, $AB = 10$ cm, $AC = 15$ cm et $MN = 6$ cm. Calculer $AN$ et $BC$.
> - D'après le théorème de Thalès : $\dfrac{AM}{AB} = \dfrac{AN}{AC} = \dfrac{MN}{BC}$, donc $\dfrac{4}{10} = \dfrac{AN}{15} = \dfrac{6}{BC}$.
> - $AN = \dfrac{4 \times 15}{10} = 6$ cm.
> - $BC = \dfrac{6 \times 10}{4} = 15$ cm.

**Autre égalité utile.** Si $M \in [AB]$ et $N \in [AC]$, on a aussi $\dfrac{AM}{MB} = \dfrac{AN}{NC}$. Mais **attention** : on ne peut pas y ajouter $\dfrac{MN}{BC}$.

---

## 4. Réciproque du théorème de Thalès

Elle sert à **démontrer que deux droites sont parallèles**.

**Théorème.** Si :
- $A$, $M$, $B$ d'une part, et $A$, $N$, $C$ d'autre part, sont alignés **dans le même ordre** ;
- $\dfrac{AM}{AB} = \dfrac{AN}{AC}$ ;

alors les droites $(MN)$ et $(BC)$ sont **parallèles**.

> **Exemple.** $M \in [AB]$, $N \in [AC]$, $AM = 3$, $AB = 7{,}5$, $AN = 4$ et $AC = 10$.
> - $\dfrac{AM}{AB} = \dfrac{3}{7{,}5} = 0{,}4$ et $\dfrac{AN}{AC} = \dfrac{4}{10} = 0{,}4$.
> - Les points sont alignés dans le même ordre et les rapports sont égaux : d'après la réciproque de Thalès, $(MN) \parallel (BC)$.

**Calcule les deux rapports séparément,** puis compare-les. N'écris pas l'égalité avant de l'avoir vérifiée.

**Si les rapports sont différents,** les droites ne sont **pas** parallèles. C'est une conséquence du théorème direct : si elles l'étaient, les rapports seraient égaux.

---

## 5. Cas particulier : la droite des milieux

Si $M$ est le milieu de $[AB]$ et $N$ celui de $[AC]$, alors $\dfrac{AM}{AB} = \dfrac{AN}{AC} = \dfrac{1}{2}$. Donc :
- $(MN)$ est parallèle à $(BC)$ ;
- $MN = \dfrac{1}{2}BC$.

---

## 6. Partager un segment

**Partager $[AB]$ en $5$ parties égales, sans calcul :**
1. tracer une demi-droite d'origine $A$, qui ne passe pas par $B$ ;
2. y reporter au compas $5$ fois la même longueur : on obtient $A_1, A_2, A_3, A_4, A_5$ ;
3. tracer la droite $(A_5B)$ ;
4. tracer les parallèles à $(A_5B)$ passant par $A_1, A_2, A_3, A_4$ : elles coupent $[AB]$ en parts égales.

**Placer un point $M$ de $[AB]$ tel que $AM = \dfrac{3}{5}AB$ :** c'est le point obtenu avec la parallèle passant par $A_3$.

---

## 7. Application : mesurer une hauteur

> **Exemple.** Un bâton vertical de $1{,}50$ m a une ombre de $2$ m. Au même moment, l'ombre d'un baobab mesure $24$ m. Les rayons du soleil sont parallèles, et les ombres sont proportionnelles aux hauteurs :
> $$
> \frac{h}{1{,}50} = \frac{24}{2} = 12 \qquad\text{donc}\qquad h = 12 \times 1{,}50 = 18\ \text{m}
> $$

---

## À retenir

- Si $(MN) \parallel (BC)$ : $\dfrac{AM}{AB} = \dfrac{AN}{AC} = \dfrac{MN}{BC}$, en partant **toujours du point commun $A$**.
- **Théorème direct** : calculer une longueur. **Réciproque** : prouver un parallélisme.
- Dans la réciproque, préciser que les points sont alignés **dans le même ordre**.
- Rapports différents : droites non parallèles.

---

## Exercices d'application

**Exercice 1.** $(MN) \parallel (BC)$, $M \in [AB]$, $N \in [AC]$. $AM = 3$ cm, $MB = 2$ cm, $AN = 4{,}5$ cm et $BC = 8$ cm. Calculer $AC$ et $MN$.

**Indices.**

- Fais une figure. Les droites $(MN)$ et $(BC)$ sont parallèles : tu peux utiliser le théorème de Thalès dans le triangle $ABC$.
- Attention, le théorème utilise $AB$ et non $MB$. Calcule d'abord $AB$, puis écris les trois rapports égaux.

**Exercice 2.** Les droites $(BM)$ et $(CN)$ se coupent en $A$, avec $A$ entre $B$ et $M$ et entre $C$ et $N$. $AB = 6$, $AM = 4$, $AC = 9$ et $AN = 6$. Les droites $(BC)$ et $(MN)$ sont-elles parallèles ?

**Indices.**

- On cherche si deux droites sont parallèles : pense à la **réciproque** du théorème de Thalès.
- Calcule séparément $\dfrac{AM}{AB}$ et $\dfrac{AN}{AC}$ et compare-les. N'oublie pas de vérifier l'ordre des points.

**Exercice 3.** $ABC$ est un triangle tel que $AB = 8$, $AC = 12$ et $BC = 10$. $E \in [AB]$ avec $AE = 5$, et $F \in [AC]$ avec $AF = 7$. Les droites $(EF)$ et $(BC)$ sont-elles parallèles ?

**Indices.**

- Calcule séparément $\dfrac{AE}{AB}$ et $\dfrac{AF}{AC}$.
- Compare les deux résultats. S'ils sont différents, que peux-tu conclure sur les droites ?

**Exercice 4.** $ABCD$ est un trapèze de bases $[AB]$ et $[CD]$, avec $AB = 6$ cm et $CD = 9$ cm. Ses diagonales se coupent en $O$, et $OA = 4$ cm. Calculer $OC$.

**Indices.**

- Les bases d'un trapèze sont parallèles, et les diagonales se coupent en $O$ : c'est la configuration « papillon » de Thalès.
- Écris $\dfrac{OA}{OC} = \dfrac{AB}{CD}$, puis fais un produit en croix.

### Corrigés

**Exercice 1.** $AB = 3 + 2 = 5$ cm. D'après Thalès : $\dfrac{3}{5} = \dfrac{4{,}5}{AC} = \dfrac{MN}{8}$. $AC = \dfrac{4{,}5 \times 5}{3} = 7{,}5$ cm et $MN = \dfrac{3 \times 8}{5} = 4{,}8$ cm.

**Exercice 2.** $\dfrac{AM}{AB} = \dfrac{4}{6} = \dfrac{2}{3}$ et $\dfrac{AN}{AC} = \dfrac{6}{9} = \dfrac{2}{3}$. Les points $M$, $A$, $B$ et $N$, $A$, $C$ sont alignés dans le même ordre : d'après la réciproque de Thalès, $(MN) \parallel (BC)$.

**Exercice 3.** $\dfrac{AE}{AB} = \dfrac{5}{8} = 0{,}625$ et $\dfrac{AF}{AC} = \dfrac{7}{12} \approx 0{,}583$. Les rapports sont différents : les droites ne sont pas parallèles.

**Exercice 4.** Les bases sont parallèles, et les droites $(AC)$ et $(BD)$ se coupent en $O$. D'après Thalès : $\dfrac{OA}{OC} = \dfrac{AB}{CD} = \dfrac{6}{9}$, donc $OC = \dfrac{4 \times 9}{6} = 6$ cm.
