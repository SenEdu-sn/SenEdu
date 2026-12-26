---
titre: Cinétique chimique
slug: ts2-pc-cinetique-chimique-cours
genre: fiche_cours
acces: gratuit
statut: publiee
mode: generee_ia_relue
niveau: terminale
serie: s1, s2
matiere: physique-chimie
chapitre: cinetique-chimique
duree_minutes: 40
validateur: Omar Nguer
valide_le: 2026-12-26
sources: Programme officiel de sciences physiques, Terminales S1 et S2 (2008)
---

# Cinétique chimique

Une explosion dure une fraction de seconde, la rouille met des mois à se former. La cinétique étudie la **vitesse des réactions** et les moyens de la contrôler : accélérer une synthèse industrielle, ou ralentir la dégradation des aliments dans un réfrigérateur.

**À la fin du chapitre, tu dois savoir :**

- distinguer réactions rapides et lentes ;
- définir et calculer une vitesse de formation ou de disparition, moyenne ou instantanée ;
- déterminer un temps de demi-réaction ;
- prévoir l'influence des concentrations, de la température et d'un catalyseur.

---

## 1. Réactions rapides et réactions lentes

- **Réaction rapide** : elle semble terminée dès que les réactifs sont en contact. Exemples : précipitation, réaction acide fort-base forte.
- **Réaction lente** : on peut suivre son évolution pendant quelques secondes, minutes ou heures. Exemples : estérification, oxydation des ions iodure par les ions peroxodisulfate :
$$
\text{S}_2\text{O}_8^{2-} + 2\,\text{I}^- \rightarrow 2\,\text{SO}_4^{2-} + \text{I}_2
$$
Cette solution, incolore au départ, jaunit puis brunit peu à peu à cause du diiode formé.

**Suivre une réaction.** On dose à différents instants l'un des réactifs ou des produits. On peut **figer** le mélange juste avant le dosage en le versant dans de l'eau glacée : c'est la **trempe**.

---

## 2. Vitesses de formation et de disparition

**Vitesse moyenne de formation** d'un produit $P$ entre $t_1$ et $t_2$ :
$$
v_m = \frac{n_2(P) - n_1(P)}{t_2 - t_1}
$$

**Vitesse instantanée :**
- formation d'un produit : $v(P) = \dfrac{dn(P)}{dt}$ ;
- disparition d'un réactif : $v(R) = -\dfrac{dn(R)}{dt}$ (le signe $-$ rend la vitesse positive).

L'unité est la $\text{mol}\cdot\text{s}^{-1}$, ou $\text{mol}\cdot\text{min}^{-1}$, $\text{mol}\cdot\text{h}^{-1}$. Si on travaille avec les concentrations, à volume constant, $v = \dfrac{d[P]}{dt}$ s'exprime en $\text{mol}\cdot\text{L}^{-1}\cdot\text{s}^{-1}$.

**Lecture graphique.** La vitesse instantanée à la date $t$ est la valeur absolue du **coefficient directeur de la tangente** à la courbe $n = f(t)$ à cette date.

![Quantité de diiode formée en fonction du temps, avec la tangente à l'origine et le temps de demi-réaction](/images/cours/c4-cinetique.svg)

**Lien entre les vitesses.** Elles sont dans les proportions des coefficients de l'équation. Ici, il disparaît $2$ ions $\text{I}^-$ quand il se forme $1$ molécule $\text{I}_2$ : $v(\text{I}^-) = 2\,v(\text{I}_2)$.

> **Exemple.** On suit la formation du diiode :
>
> | $t$ (min) | $0$ | $5$ | $10$ | $20$ | $30$ | $40$ | $60$ |
> |---|---|---|---|---|---|---|---|
> | $n(\text{I}_2)$ (mmol) | $0$ | $1{,}46$ | $2{,}50$ | $3{,}75$ | $4{,}38$ | $4{,}69$ | $4{,}92$ |
>
> - Entre $0$ et $10$ min : $v_m = \dfrac{2{,}50}{10} = 0{,}25\ \text{mmol}\cdot\text{min}^{-1}$.
> - Entre $10$ et $20$ min : $v_m = \dfrac{3{,}75 - 2{,}50}{10} \approx 0{,}13\ \text{mmol}\cdot\text{min}^{-1}$.
>
> La vitesse **diminue** au cours du temps, car les réactifs s'épuisent.

---

## 3. Temps de demi-réaction

Le **temps de demi-réaction** $t_{1/2}$ est la durée au bout de laquelle la **moitié du réactif limitant** a disparu. Si la réaction est totale, c'est aussi la durée au bout de laquelle la moitié de la quantité finale de produit s'est formée.

> **Exemple (suite).** La quantité finale de diiode est $5{,}0$ mmol. La moitié, $2{,}5$ mmol, est atteinte à $t_{1/2} = 10$ min.

---

## 4. Facteurs cinétiques

Un **facteur cinétique** est un paramètre qui modifie la vitesse d'une réaction.

**Concentration des réactifs.** Plus les réactifs sont concentrés, plus la réaction est rapide : les rencontres entre particules sont plus fréquentes. C'est pourquoi la vitesse est en général maximale au début.

**Température.** Plus elle est élevée, plus la réaction est rapide : les particules sont plus agitées, et les chocs plus nombreux et plus efficaces.
- On **accélère** en chauffant : autocuiseur, synthèses industrielles.
- On **ralentit** en refroidissant : réfrigérateur, congélateur, trempe.

**Surface de contact.** Un solide réduit en poudre réagit plus vite qu'un bloc.

---

## 5. Catalyse

Un **catalyseur** est une espèce qui **accélère** une réaction sans apparaître dans l'équation-bilan. Il est régénéré à la fin de la réaction.

Un catalyseur :
- agit en petite quantité ;
- est souvent **spécifique** d'une réaction ;
- ne rend pas possible une réaction qui ne l'est pas ;
- **ne modifie pas la limite** d'une réaction réversible : elle est seulement atteinte plus vite.

> **Exemples.** Les ions $\text{Fe}^{2+}$ ou $\text{Fe}^{3+}$ accélèrent la réaction entre les ions iodure et peroxodisulfate. Les ions $\text{H}_3\text{O}^+$ catalysent l'estérification et l'hydrolyse.

**Autocatalyse.** Un produit de la réaction en est lui-même le catalyseur. C'est le cas des ions $\text{Mn}^{2+}$ dans l'oxydation de l'acide oxalique par le permanganate :
$$
2\,\text{MnO}_4^- + 5\,\text{H}_2\text{C}_2\text{O}_4 + 6\,\text{H}^+ \rightarrow 2\,\text{Mn}^{2+} + 10\,\text{CO}_2 + 8\,\text{H}_2\text{O}
$$
La solution violette met longtemps à se décolorer au début. Puis, quand assez de $\text{Mn}^{2+}$ s'est formé, la décoloration s'accélère.

---

## À retenir

- $v(P) = \dfrac{dn(P)}{dt}$ et $v(R) = -\dfrac{dn(R)}{dt}$ : coefficient directeur de la tangente, en valeur absolue.
- Les vitesses sont proportionnelles aux coefficients stœchiométriques.
- $t_{1/2}$ : la moitié du réactif limitant a disparu.
- Facteurs cinétiques : concentrations, température, catalyseur.
- Un catalyseur accélère, mais ne change pas la limite.

---

## Exercices d'application

**Exercice 1.** On saponifie un ester par un excès de soude. On mesure la quantité d'ester restante :

| $t$ (min) | $0$ | $10$ | $20$ | $30$ | $60$ | $90$ |
|---|---|---|---|---|---|---|
| $n$ (mmol) | $10{,}0$ | $7{,}9$ | $6{,}3$ | $5{,}0$ | $2{,}5$ | $1{,}25$ |

1. Calculer la vitesse moyenne de disparition de l'ester entre $0$ et $10$ min, puis entre $30$ et $60$ min. Conclure.
2. Déterminer le temps de demi-réaction.
3. Quelle quantité d'alcool s'est formée à $t = 60$ min ?

**Indices.**

- 1) Vitesse moyenne de disparition : quantité disparue divisée par la durée. Attention, le deuxième intervalle dure $30$ min.
- 2) Le temps de demi-réaction est l'instant où il ne reste que la moitié de l'ester de départ : cherche-le dans le tableau. 3) Chaque mole d'ester consommée donne une mole d'alcool.

**Exercice 2.** Dans la réaction $\text{S}_2\text{O}_8^{2-} + 2\,\text{I}^- \rightarrow 2\,\text{SO}_4^{2-} + \text{I}_2$, la vitesse de formation du diiode est, à un instant donné, $2{,}0 \cdot 10^{-5}\ \text{mol}\cdot\text{s}^{-1}$. Donner les vitesses de disparition des deux réactifs et la vitesse de formation des ions sulfate.

**Indices.**

- Les vitesses sont proportionnelles aux coefficients de l'équation-bilan.
- Pour une mole de $\text{I}_2$ formée, combien de moles de $\text{S}_2\text{O}_8^{2-}$ et de $\text{I}^-$ disparaissent ? Combien de $\text{SO}_4^{2-}$ apparaissent ?

**Exercice 3.** Expliquer pourquoi : a) les aliments cuisent plus vite dans un autocuiseur ; b) le poisson se conserve sur de la glace ; c) on ajoute quelques gouttes d'acide sulfurique lors d'une estérification.

**Indices.**

- Le cours donne trois facteurs cinétiques : la concentration, la température et le catalyseur. Associe chaque situation à l'un d'eux.
- a) Que permet la pression pour la température de l'eau ? c) L'acide sulfurique change-t-il la limite, ou seulement la vitesse ?

### Corrigés

**Exercice 1.**
1. Entre $0$ et $10$ min : $\dfrac{10{,}0 - 7{,}9}{10} = 0{,}21\ \text{mmol}\cdot\text{min}^{-1}$. Entre $30$ et $60$ min : $\dfrac{5{,}0 - 2{,}5}{30} \approx 0{,}083\ \text{mmol}\cdot\text{min}^{-1}$. La vitesse diminue, car la concentration de l'ester diminue.
2. $n = 5{,}0$ mmol à $t_{1/2} = 30$ min.
3. Une mole d'ester consommée donne une mole d'alcool : $10{,}0 - 2{,}5 = 7{,}5$ mmol.

**Exercice 2.** $v(\text{S}_2\text{O}_8^{2-}) = 2{,}0 \cdot 10^{-5}$, $v(\text{I}^-) = 4{,}0 \cdot 10^{-5}$ et $v(\text{SO}_4^{2-}) = 4{,}0 \cdot 10^{-5}\ \text{mol}\cdot\text{s}^{-1}$.

**Exercice 3.** a) La pression élevée permet à l'eau de dépasser $100$ °C : la température accélère les réactions de cuisson. b) Le froid ralentit les réactions de dégradation. c) Les ions $\text{H}_3\text{O}^+$ catalysent l'estérification : la limite est atteinte plus vite, sans être modifiée.
