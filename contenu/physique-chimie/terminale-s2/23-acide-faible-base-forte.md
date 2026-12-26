---
titre: Acide faible et base forte, effet tampon et dosage
slug: ts2-pc-acide-faible-base-forte-cours
genre: fiche_cours
acces: gratuit
statut: publiee
mode: generee_ia_relue
niveau: terminale
serie: s1, s2
matiere: physique-chimie
chapitre: acide-faible-base-forte
duree_minutes: 45
validateur: Omar Nguer
valide_le: 2026-12-26
sources: Programme officiel de sciences physiques, Terminales S1 et S2 (2008)
---

# Acide faible et base forte, effet tampon et dosage

Comment vérifier le degré d'acidité d'un vinaigre ? Par un dosage avec de la soude. La courbe obtenue n'a pas la même forme qu'avec un acide fort, et elle donne en plus le $\text{p}K_a$ du couple. Ce chapitre explique aussi comment fabriquer une solution dont le pH ne bouge presque pas : une **solution tampon**.

**À la fin du chapitre, tu dois savoir :**

- justifier que la réaction de dosage est totale ;
- exploiter les courbes de dosage, l'équivalence et la demi-équivalence ;
- justifier que $\text{pH}_E > 7$ ou $\text{pH}_E < 7$ ;
- choisir un indicateur coloré ;
- préparer une solution tampon et donner ses propriétés.

Les solutions sont à $25$ °C. $\text{p}K_a(\text{CH}_3\text{COOH}/\text{CH}_3\text{COO}^-) = 4{,}8$ ; $\text{p}K_a(\text{NH}_4^+/\text{NH}_3) = 9{,}2$.

---

## 1. Réaction d'un acide faible avec une base forte

$$
\text{AH} + \text{OH}^- \rightarrow \text{A}^- + \text{H}_2\text{O}
$$
Sa constante est :
$$
K = \frac{K_a}{K_e} = 10^{\,14 - \text{p}K_a}
$$
Pour l'acide éthanoïque, $K = 10^{9{,}2}$, bien supérieure à $10^3$ : la réaction est pratiquement **totale**. Elle est aussi rapide et exothermique : on peut l'utiliser pour un dosage.

---

## 2. Courbe de dosage d'un acide faible par une base forte

On dose $V_A = 20$ mL d'acide éthanoïque à $0{,}10\ \text{mol}\cdot\text{L}^{-1}$ par de la soude à $0{,}10\ \text{mol}\cdot\text{L}^{-1}$.

![Courbe de dosage de l'acide éthanoïque par la soude, avec la demi-équivalence et l'équivalence](/images/cours/c8-dosage.svg)

**Quatre parties** (au lieu de trois pour un acide fort) :
1. le pH augmente assez vite au début ;
2. il varie **peu** autour de la demi-équivalence : c'est la **zone tampon** ;
3. un saut de pH, **plus petit** que pour un acide fort de même concentration ;
4. le pH augmente lentement : la base est en excès, et la courbe rejoint celle d'un acide fort.

La courbe a donc **deux points d'inflexion** : la demi-équivalence et l'équivalence.

---

## 3. Équivalence et demi-équivalence

**Équivalence :** $C_AV_A = C_BV_{B_E}$. Tout l'acide $\text{AH}$ a été transformé en $\text{A}^-$. La solution contient une **base faible** (et l'ion spectateur $\text{Na}^+$), donc :
$$
\text{pH}_E > 7
$$

**Demi-équivalence :** pour $V_B = \dfrac{V_{B_E}}{2}$, la moitié de l'acide a réagi, donc $[\text{AH}] = [\text{A}^-]$ et :
$$
\text{pH} = \text{p}K_a
$$
On lit donc directement le $\text{p}K_a$ sur la courbe.

> **Exemple.** Dans le dosage précédent, $V_{B_E} = 20$ mL et, à $V_B = 10$ mL, $\text{pH} = 4{,}8$. À l'équivalence, la concentration en ions éthanoate est $\dfrac{2{,}0}{40} = 0{,}050\ \text{mol}\cdot\text{L}^{-1}$, et le pH vaut environ $8{,}7$.

**Indicateur coloré.** Sa zone de virage doit contenir $\text{pH}_E$ : ici, la **phénolphtaléine** ($8{,}2$ – $10{,}0$) convient. L'hélianthine ne convient pas : elle virerait bien avant l'équivalence.

---

## 4. Dosage d'une base faible par un acide fort

On dose par exemple l'ammoniac par l'acide chlorhydrique :
$$
\text{NH}_3 + \text{H}_3\text{O}^+ \rightarrow \text{NH}_4^+ + \text{H}_2\text{O} \qquad\qquad K = \frac{1}{K_a} = 10^{\,\text{p}K_a} = 10^{9{,}2}
$$
La réaction est pratiquement totale. La courbe $\text{pH} = f(V_A)$ est **décroissante**.

- **Demi-équivalence :** $\text{pH} = \text{p}K_a = 9{,}2$.
- **Équivalence :** $C_BV_B = C_AV_{A_E}$. La solution contient l'**acide faible** $\text{NH}_4^+$, donc $\text{pH}_E < 7$.
- **Indicateur :** l'hélianthine ou, mieux, le rouge de méthyle ($4{,}2$ – $6{,}2$).

| Dosage | Espèce présente à l'équivalence | $\text{pH}_E$ |
|---|---|---|
| Acide fort – base forte | ions spectateurs | $= 7$ |
| Acide faible – base forte | base faible $\text{A}^-$ | $> 7$ |
| Base faible – acide fort | acide faible $\text{BH}^+$ | $< 7$ |

---

## 5. Solutions tampons

**Définition.** Une solution **tampon** contient un acide faible et sa base conjuguée en concentrations voisines. Son pH est proche du $\text{p}K_a$ ; il est égal au $\text{p}K_a$ si les concentrations sont égales.

**Propriétés.** Son pH :
- varie **très peu** quand on ajoute une **petite** quantité d'acide ou de base ;
- ne varie pratiquement pas par **dilution modérée**.

**Trois façons de la préparer :**
1. mélanger l'acide faible et sa base conjuguée, en quantités égales ;
2. ajouter à l'acide faible la **moitié** de la quantité de base forte nécessaire à l'équivalence ;
3. ajouter à la base faible la **moitié** de la quantité d'acide fort nécessaire à l'équivalence.

**Applications :** étalonnage des pH-mètres, milieux de culture en biologie, médicaments. Le sang est tamponné : son pH reste proche de $7{,}4$.

> **Exemple.** Une solution d'un litre contient $0{,}10$ mol d'acide éthanoïque et $0{,}10$ mol d'éthanoate : $\text{pH} = 4{,}8$. On y ajoute $1{,}0$ mmol d'acide chlorhydrique, sans variation notable de volume : $\text{pH} = 4{,}8 + \log\dfrac{0{,}099}{0{,}101} \approx 4{,}79$. La même quantité versée dans un litre d'eau pure ferait passer le pH de $7$ à $3$.

---

## À retenir

- Acide faible – base forte : $\text{AH} + \text{OH}^- \rightarrow \text{A}^- + \text{H}_2\text{O}$, $K = 10^{\,14 - \text{p}K_a}$, quasi totale.
- Équivalence : $C_AV_A = C_BV_B$. $\text{pH}_E > 7$ pour un acide faible, $< 7$ pour une base faible.
- Demi-équivalence : $\text{pH} = \text{p}K_a$.
- Indicateur : zone de virage contenant $\text{pH}_E$.
- Solution tampon : $[\text{AH}] \approx [\text{A}^-]$, $\text{pH} \approx \text{p}K_a$, presque insensible à un petit ajout d'acide ou de base et à la dilution.

---

## Exercices d'application

**Exercice 1.** On dilue un vinaigre $10$ fois. On dose $10{,}0$ mL de la solution diluée par de la soude à $0{,}100\ \text{mol}\cdot\text{L}^{-1}$. L'équivalence est obtenue pour $13{,}5$ mL.
1. Écrire l'équation du dosage et calculer la concentration du vinaigre.
2. Calculer la masse d'acide éthanoïque ($M = 60\ \text{g}\cdot\text{mol}^{-1}$) dans $100$ mL de vinaigre.
3. Quel indicateur coloré choisir ?

**Indices.**

- 1) L'acide éthanoïque réagit avec les ions $\text{OH}^-$. À l'équivalence, $C_AV_A = C_BV_{B_E}$ : tu obtiens la concentration de la solution **diluée**.
- 2) Cherche la quantité d'acide dans $0{,}100$ L de vinaigre non dilué, puis $m = nM$. 3) Le pH à l'équivalence est-il plus petit ou plus grand que $7$ ?

**Exercice 2.** Au cours du dosage d'un acide faible par la soude, l'équivalence a lieu pour $V_B = 24$ mL, avec un pH de $8{,}4$. Pour $V_B = 12$ mL, le pH est $4{,}2$. Identifier l'acide parmi : acide méthanoïque ($3{,}8$), acide benzoïque ($4{,}2$), acide éthanoïque ($4{,}8$).

**Indices.**

- Compare $12$ mL avec le volume à l'équivalence. Comment s'appelle ce point du dosage ?
- À la demi-équivalence, il y a une relation très simple entre le pH et le $\text{p}K_a$.

**Exercice 3.** On dispose de solutions d'acide éthanoïque et d'éthanoate de sodium, toutes deux à $0{,}10\ \text{mol}\cdot\text{L}^{-1}$. Quels volumes mélanger pour obtenir $300$ mL de solution tampon de pH $5{,}1$ ?

**Indices.**

- Utilise $\text{pH} = \text{p}K_a + \log\dfrac{[\text{A}^-]}{[\text{AH}]}$ avec $\text{p}K_a = 4{,}8$ pour trouver le rapport des concentrations.
- Les deux solutions ont la même concentration : le rapport des volumes est égal au rapport des concentrations. Leur somme fait $300$ mL.

**Exercice 4.** On ajoute $50$ mL de soude à $0{,}10\ \text{mol}\cdot\text{L}^{-1}$ à $100$ mL d'acide éthanoïque à $0{,}10\ \text{mol}\cdot\text{L}^{-1}$. Quel est le pH du mélange ? Comment s'appelle cette solution ?

**Indices.**

- Calcule les quantités d'acide et de soude mises en présence. Quelle part de l'acide a réagi ?
- Dans quel cas a-t-on $[\text{AH}] = [\text{A}^-]$ ? Que vaut alors le pH ?

### Corrigés

**Exercice 1.**
1. $\text{CH}_3\text{COOH} + \text{OH}^- \rightarrow \text{CH}_3\text{COO}^- + \text{H}_2\text{O}$. Solution diluée : $\dfrac{0{,}100 \times 13{,}5}{10{,}0} = 0{,}135\ \text{mol}\cdot\text{L}^{-1}$. Vinaigre : $1{,}35\ \text{mol}\cdot\text{L}^{-1}$.
2. $n = 0{,}135$ mol dans $100$ mL, donc $m = 0{,}135 \times 60 = 8{,}1$ g. C'est environ un vinaigre à $8°$.
3. La phénolphtaléine, car $\text{pH}_E > 7$.

**Exercice 2.** $V_B = 12$ mL est la demi-équivalence, donc $\text{p}K_a = 4{,}2$ : c'est l'acide benzoïque.

**Exercice 3.** $\log\dfrac{[\text{A}^-]}{[\text{AH}]} = 5{,}1 - 4{,}8 = 0{,}3$, donc $\dfrac{[\text{A}^-]}{[\text{AH}]} \approx 2$. Les concentrations étant égales, $V(\text{éthanoate}) = 2\,V(\text{acide})$ : $200$ mL d'éthanoate et $100$ mL d'acide.

**Exercice 4.** $n(\text{AH}) = 10$ mmol et $n(\text{OH}^-) = 5{,}0$ mmol : la moitié de l'acide a réagi. C'est la demi-équivalence, donc $\text{pH} = \text{p}K_a = 4{,}8$. C'est une solution tampon.
