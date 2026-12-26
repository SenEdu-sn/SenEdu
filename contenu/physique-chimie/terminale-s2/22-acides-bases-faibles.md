---
titre: Acides et bases faibles, couples acide-base
slug: ts2-pc-acides-bases-faibles-cours
genre: fiche_cours
acces: gratuit
statut: publiee
mode: generee_ia_relue
niveau: terminale
serie: s1, s2
matiere: physique-chimie
chapitre: acides-bases-faibles
duree_minutes: 50
validateur: Omar Nguer
valide_le: 2026-12-26
sources: Programme officiel de sciences physiques, Terminales S1 et S2 (2008)
---

# Acides et bases faibles, couples acide-base

À la même concentration, l'acide éthanoïque est beaucoup moins acide que l'acide chlorhydrique : il ne réagit que très partiellement avec l'eau. Ce chapitre apprend à mesurer la **force** d'un acide ou d'une base, et à prévoir le sens de leurs réactions.

**À la fin du chapitre, tu dois savoir :**

- montrer qu'un acide ou une base est faible, et calculer un coefficient d'ionisation ;
- reconnaître les couples acide-base et écrire leurs demi-équations ;
- calculer un $K_a$ et un $\text{p}K_a$, et utiliser $\text{pH} = \text{p}K_a + \log\dfrac{[\text{A}^-]}{[\text{AH}]}$ ;
- classer les couples et calculer la constante d'une réaction acide-base.

Les solutions sont à $25$ °C, avec $K_e = 10^{-14}$.

---

## 1. Acides faibles et bases faibles

**Acide faible.** Sa réaction avec l'eau est **limitée**. Pour l'acide éthanoïque :
$$
\text{CH}_3\text{COOH} + \text{H}_2\text{O} \rightleftharpoons \text{CH}_3\text{COO}^- + \text{H}_3\text{O}^+
$$
Comme tout l'acide ne réagit pas, $[\text{H}_3\text{O}^+] < C$, donc $\text{pH} > -\log C$.

**Base faible.** Pour l'ammoniac :
$$
\text{NH}_3 + \text{H}_2\text{O} \rightleftharpoons \text{NH}_4^+ + \text{OH}^-
$$
Ici, $[\text{OH}^-] < C$, donc $\text{pH} < 14 + \log C$.

Pour savoir si un acide est fort ou faible, on compare donc son pH à $-\log C$.

**Coefficient d'ionisation.** C'est la proportion de molécules qui ont réagi :
$$
\alpha = \frac{[\text{A}^-]}{C}
$$
$\alpha = 1$ pour un acide fort, $\alpha < 1$ pour un acide faible. $\alpha$ **augmente avec la dilution**.

---

## 2. Couples acide-base

**Théorie de Brønsted.** Un **acide** est une espèce capable de **céder** un proton $\text{H}^+$ ; une **base** est une espèce capable d'en **capter** un.

Un acide $\text{AH}$ et sa base conjuguée $\text{A}^-$ forment un **couple**, noté $\text{AH}/\text{A}^-$, avec la demi-équation protonique :
$$
\text{AH} \rightleftharpoons \text{A}^- + \text{H}^+
$$

**Exemples :** $\text{CH}_3\text{COOH}/\text{CH}_3\text{COO}^-$, $\text{NH}_4^+/\text{NH}_3$, $\text{H}_3\text{O}^+/\text{H}_2\text{O}$, $\text{H}_2\text{O}/\text{OH}^-$.

**Une réaction acide-base** est un transfert de proton de l'acide d'un couple vers la base d'un autre couple :
$$
\text{A}_1\text{H} + \text{A}_2^- \rightleftharpoons \text{A}_1^- + \text{A}_2\text{H}
$$

Un **ampholyte** (ou espèce amphotère) est à la fois l'acide d'un couple et la base d'un autre : c'est le cas de l'eau, et des ions $\text{HCO}_3^-$, $\text{H}_2\text{PO}_4^-$, $\text{HSO}_4^-$.

---

## 3. Constante d'acidité

Pour un couple $\text{AH}/\text{A}^-$ en solution aqueuse, à une température donnée :
$$
K_a = \frac{[\text{A}^-]\,[\text{H}_3\text{O}^+]}{[\text{AH}]} \qquad\qquad \text{p}K_a = -\log K_a
$$
L'eau, solvant, n'apparaît pas dans l'expression. $K_a$ ne dépend que de la **température**, pas des concentrations.

En prenant le logarithme, on obtient la relation la plus utile du chapitre :
$$
\text{pH} = \text{p}K_a + \log\frac{[\text{A}^-]}{[\text{AH}]}
$$

**Méthode : calculer les concentrations de toutes les espèces.**
1. $[\text{H}_3\text{O}^+] = 10^{-\text{pH}}$ et $[\text{OH}^-] = \dfrac{K_e}{[\text{H}_3\text{O}^+]}$ ;
2. **électroneutralité** : on trouve $[\text{A}^-]$ ;
3. **conservation de la matière** : $[\text{AH}] + [\text{A}^-] = C$, d'où $[\text{AH}]$ ;
4. on calcule $K_a$ et $\text{p}K_a$.

> **Exemple.** Une solution d'acide éthanoïque à $1{,}0 \cdot 10^{-2}\ \text{mol}\cdot\text{L}^{-1}$ a un pH de $3{,}4$.
> - $-\log C = 2 < 3{,}4$ : l'acide est **faible**.
> - $[\text{H}_3\text{O}^+] = 10^{-3{,}4} \approx 4{,}0 \cdot 10^{-4}$ et $[\text{OH}^-] \approx 2{,}5 \cdot 10^{-11}\ \text{mol}\cdot\text{L}^{-1}$, négligeable.
> - Électroneutralité : $[\text{CH}_3\text{COO}^-] = [\text{H}_3\text{O}^+] - [\text{OH}^-] \approx 4{,}0 \cdot 10^{-4}\ \text{mol}\cdot\text{L}^{-1}$.
> - Conservation : $[\text{CH}_3\text{COOH}] = 1{,}0 \cdot 10^{-2} - 4{,}0 \cdot 10^{-4} = 9{,}6 \cdot 10^{-3}\ \text{mol}\cdot\text{L}^{-1}$.
> - $\alpha = \dfrac{4{,}0 \cdot 10^{-4}}{1{,}0 \cdot 10^{-2}} = 4\,\%$.
> - $K_a = \dfrac{(4{,}0 \cdot 10^{-4})^2}{9{,}6 \cdot 10^{-3}} \approx 1{,}7 \cdot 10^{-5}$, donc $\text{p}K_a \approx 4{,}8$.

---

## 4. Domaines de prédominance

D'après $\text{pH} = \text{p}K_a + \log\dfrac{[\text{A}^-]}{[\text{AH}]}$ :
- si $\text{pH} < \text{p}K_a$, la forme **acide** $\text{AH}$ prédomine ;
- si $\text{pH} = \text{p}K_a$, $[\text{AH}] = [\text{A}^-]$ ;
- si $\text{pH} > \text{p}K_a$, la forme **basique** $\text{A}^-$ prédomine.

**Application aux indicateurs colorés.** Un indicateur est un couple $\text{HIn}/\text{In}^-$ dont les deux formes ont des couleurs différentes. Sa zone de virage est voisine de $\text{p}K_a \pm 1$.

---

## 5. Classification des couples acide-base

**Plus $K_a$ est grand (donc $\text{p}K_a$ petit), plus l'acide est fort et plus sa base conjuguée est faible.**

| Couple | $\text{p}K_a$ à $25$ °C |
|---|---|
| $\text{H}_3\text{O}^+/\text{H}_2\text{O}$ | $0$ |
| $\text{HCOOH}/\text{HCOO}^-$ | $3{,}8$ |
| $\text{C}_6\text{H}_5\text{COOH}/\text{C}_6\text{H}_5\text{COO}^-$ | $4{,}2$ |
| $\text{CH}_3\text{COOH}/\text{CH}_3\text{COO}^-$ | $4{,}8$ |
| $\text{NH}_4^+/\text{NH}_3$ | $9{,}2$ |
| $\text{C}_2\text{H}_5\text{NH}_3^+/\text{C}_2\text{H}_5\text{NH}_2$ | $10{,}8$ |
| $\text{H}_2\text{O}/\text{OH}^-$ | $14$ |

Les acides plus forts que $\text{H}_3\text{O}^+$ réagissent totalement avec l'eau : ce sont les acides forts. Les bases plus fortes que $\text{OH}^-$ sont les bases fortes.

---

## 6. Constante d'une réaction acide-base

Pour $\text{A}_1\text{H} + \text{A}_2^- \rightleftharpoons \text{A}_1^- + \text{A}_2\text{H}$ :
$$
K = \frac{[\text{A}_1^-]\,[\text{A}_2\text{H}]}{[\text{A}_1\text{H}]\,[\text{A}_2^-]} = \frac{K_{a_1}}{K_{a_2}} = 10^{\,\text{p}K_{a_2} - \text{p}K_{a_1}}
$$

- Si $K > 10^3$, on considère que la réaction est pratiquement **totale**.
- Si $K < 1$, la réaction est peu avancée ; c'est la réaction inverse qui est favorisée.

La réaction la plus avancée est celle de l'acide le plus fort avec la base la plus forte.

> **Exemple.** Acide éthanoïque et ammoniac : $\text{CH}_3\text{COOH} + \text{NH}_3 \rightleftharpoons \text{CH}_3\text{COO}^- + \text{NH}_4^+$. $K = 10^{9{,}2 - 4{,}8} = 10^{4{,}4} \approx 2{,}5 \cdot 10^4 > 10^3$ : la réaction est pratiquement totale.

---

## À retenir

- Acide faible : $\text{pH} > -\log C$. Base faible : $\text{pH} < 14 + \log C$.
- $K_a = \dfrac{[\text{A}^-][\text{H}_3\text{O}^+]}{[\text{AH}]}$ et $\text{pH} = \text{p}K_a + \log\dfrac{[\text{A}^-]}{[\text{AH}]}$.
- Méthode : pH, électroneutralité, conservation de la matière, $K_a$.
- Petit $\text{p}K_a$ : acide plus fort, base conjuguée plus faible.
- $K = 10^{\,\text{p}K_{a_2} - \text{p}K_{a_1}}$ ; réaction quasi totale si $K > 10^3$.

---

## Exercices d'application

**Exercice 1.** Une solution d'acide méthanoïque à $1{,}0 \cdot 10^{-2}\ \text{mol}\cdot\text{L}^{-1}$ a un pH de $2{,}9$. Montrer que cet acide est faible, calculer les concentrations des espèces, puis le $\text{p}K_a$. Est-il plus fort que l'acide éthanoïque ?

**Indices.**

- Pour un acide fort, on aurait $\text{pH} = -\log C$. Compare cette valeur avec le pH mesuré.
- Calcule $[\text{H}_3\text{O}^+]$ avec le pH, puis utilise l'électroneutralité pour $[\text{HCOO}^-]$ et la conservation de la matière pour $[\text{HCOOH}]$.
- $K_a = \dfrac{[\text{HCOO}^-][\text{H}_3\text{O}^+]}{[\text{HCOOH}]}$. Plus le $\text{p}K_a$ est petit, plus l'acide est fort.

**Exercice 2.** Une solution d'ammoniac à $1{,}0 \cdot 10^{-2}\ \text{mol}\cdot\text{L}^{-1}$ a un pH de $10{,}6$. Déterminer le $\text{p}K_a$ du couple $\text{NH}_4^+/\text{NH}_3$.

**Indices.**

- À partir du pH, calcule $[\text{H}_3\text{O}^+]$ puis $[\text{OH}^-]$. L'électroneutralité te donne $[\text{NH}_4^+]$.
- La conservation de la matière donne $[\text{NH}_3]$. Termine avec $\text{pH} = \text{p}K_a + \log\dfrac{[\text{NH}_3]}{[\text{NH}_4^+]}$.

**Exercice 3.** L'aspirine est un acide faible, $\text{p}K_a = 3{,}5$. Quelle forme prédomine dans l'estomac (pH voisin de $1{,}5$) ? Dans l'intestin (pH voisin de $8$) ?

**Indices.**

- Place le $\text{p}K_a$ sur un axe de pH : la forme acide prédomine d'un côté, la forme basique de l'autre.
- Compare chaque pH avec $3{,}5$ : s'il est plus petit, c'est la forme acide.

**Exercice 4.** Écrire la réaction entre l'acide méthanoïque et l'ion éthanoate, et calculer sa constante. Est-elle totale ?

**Indices.**

- L'acide méthanoïque cède un proton à l'ion éthanoate. Écris les deux couples en jeu et leurs $\text{p}K_a$ : $3{,}8$ et $4{,}8$.
- $K = 10^{\text{p}K_a(\text{base}) - \text{p}K_a(\text{acide})}$. On considère la réaction totale si $K > 10^3$.

### Corrigés

**Exercice 1.** $-\log C = 2 < 2{,}9$ : acide faible. $[\text{H}_3\text{O}^+] = 10^{-2{,}9} \approx 1{,}26 \cdot 10^{-3}$, $[\text{OH}^-] \approx 7{,}9 \cdot 10^{-12}$ (négligeable), $[\text{HCOO}^-] \approx 1{,}26 \cdot 10^{-3}$ et $[\text{HCOOH}] \approx 8{,}74 \cdot 10^{-3}\ \text{mol}\cdot\text{L}^{-1}$. $K_a = \dfrac{(1{,}26 \cdot 10^{-3})^2}{8{,}74 \cdot 10^{-3}} \approx 1{,}8 \cdot 10^{-4}$ et $\text{p}K_a \approx 3{,}7$. Comme $3{,}7 < 4{,}8$, il est plus fort que l'acide éthanoïque.

**Exercice 2.** $[\text{H}_3\text{O}^+] = 2{,}5 \cdot 10^{-11}$ (négligeable) et $[\text{OH}^-] = 10^{-3{,}4} \approx 4{,}0 \cdot 10^{-4}\ \text{mol}\cdot\text{L}^{-1}$. Électroneutralité : $[\text{NH}_4^+] \approx 4{,}0 \cdot 10^{-4}$. Conservation : $[\text{NH}_3] \approx 9{,}6 \cdot 10^{-3}\ \text{mol}\cdot\text{L}^{-1}$. $\text{p}K_a = \text{pH} - \log\dfrac{[\text{NH}_3]}{[\text{NH}_4^+]} = 10{,}6 - \log 24 \approx 9{,}2$.

**Exercice 3.** Estomac : $1{,}5 < 3{,}5$, la forme acide prédomine. Intestin : $8 > 3{,}5$, la forme basique prédomine.

**Exercice 4.** $\text{HCOOH} + \text{CH}_3\text{COO}^- \rightleftharpoons \text{HCOO}^- + \text{CH}_3\text{COOH}$. $K = 10^{4{,}8 - 3{,}8} = 10$. Elle est favorisée dans le sens direct, mais n'est pas totale, car $K < 10^3$.
