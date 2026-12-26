---
titre: Niveaux d'énergie de l'atome
slug: ts2-pc-niveaux-energie-atome-cours
genre: fiche_cours
acces: gratuit
statut: publiee
mode: generee_ia_relue
niveau: terminale
serie: s1, s2
matiere: physique-chimie
chapitre: niveaux-energie-atome
duree_minutes: 40
validateur: Omar Nguer
valide_le: 2026-12-26
sources: Programme officiel de sciences physiques, Terminales S1 et S2 (2008)
---

# Niveaux d'énergie de l'atome

Une lampe à hydrogène n'émet pas toutes les couleurs, mais seulement quelques raies bien précises, toujours les mêmes. C'est la signature de l'atome. Pour l'expliquer, Bohr suppose en 1913 que l'énergie d'un atome ne peut prendre que **certaines valeurs**.

**À la fin du chapitre, tu dois savoir :**

- distinguer spectre d'émission et spectre d'absorption ;
- énoncer les postulats de Bohr ;
- utiliser $E_n = -\dfrac{13{,}6}{n^2}$ et la relation $h\nu = E_n - E_p$ ;
- calculer les longueurs d'onde des séries de l'hydrogène ;
- déterminer une énergie d'ionisation.

Données : $h = 6{,}62 \cdot 10^{-34}\ \text{J}\cdot\text{s}$ ; $c = 3{,}0 \cdot 10^8\ \text{m}\cdot\text{s}^{-1}$ ; $1\ \text{eV} = 1{,}6 \cdot 10^{-19}$ J ; d'où $E\,(\text{eV}) \approx \dfrac{1\,241}{\lambda\,(\text{nm})}$.

---

## 1. Spectres d'émission et d'absorption

- **Spectre continu.** La lumière blanche d'une lampe à filament contient toutes les radiations visibles, du violet au rouge, sans interruption.
- **Spectre de raies d'émission.** Un gaz sous faible pression, excité par une décharge électrique, n'émet que certaines radiations : on voit des **raies colorées sur fond noir**.
- **Spectre de raies d'absorption.** Si de la lumière blanche traverse un gaz froid, il manque certaines radiations : on voit des **raies noires sur le fond coloré**.

Un élément **absorbe les radiations qu'il est capable d'émettre** : les raies noires sont à la place des raies colorées. Chaque élément a son spectre, ce qui permet d'identifier la composition d'une étoile à partir de sa lumière.

---

## 2. Postulats de Bohr

1. **Niveaux d'énergie.** L'énergie d'un atome est **quantifiée** : elle ne peut prendre que certaines valeurs, les niveaux d'énergie. Dans ces états, l'atome ne rayonne pas.
2. **Transitions.** L'atome émet ou absorbe un photon quand il passe d'un niveau à un autre. L'énergie du photon est **égale à la différence** des deux niveaux :
$$
h\,\nu_{n,p} = E_n - E_p \qquad (E_n > E_p)
$$

- L'état de plus basse énergie est l'**état fondamental**. Les autres sont les **états excités**.
- **Excitation** : passage à un niveau supérieur, par absorption d'un photon ou choc avec un électron.
- **Désexcitation** : retour à un niveau inférieur, avec émission d'un photon.

---

## 3. Niveaux d'énergie de l'atome d'hydrogène

$$
E_n = -\frac{13{,}6}{n^2} \quad \text{(en eV)}, \qquad n = 1, 2, 3, \dots
$$
$n$ est le **nombre quantique principal**. L'énergie est négative car l'électron est lié au noyau. La valeur $0$ correspond à l'électron séparé du noyau, au repos ($n \to \infty$).

| $n$ | $1$ | $2$ | $3$ | $4$ | $5$ | $\infty$ |
|---|---|---|---|---|---|---|
| $E_n$ (eV) | $-13{,}6$ | $-3{,}40$ | $-1{,}51$ | $-0{,}85$ | $-0{,}54$ | $0$ |

![Diagramme des niveaux d'énergie de l'atome d'hydrogène avec les séries de Lyman, Balmer et Paschen](/images/cours/p14-niveaux.svg)

> **Exemple.** Transition de $n = 3$ à $n = 2$ : $E = -1{,}51 - (-3{,}40) = 1{,}89$ eV, donc $\lambda = \dfrac{1\,241}{1{,}89} \approx 657$ nm. C'est la raie rouge de l'hydrogène.

---

## 4. Séries de raies de l'hydrogène

On regroupe les raies d'émission selon le niveau **d'arrivée** $p$. En combinant les formules :
$$
\frac{1}{\lambda_{n,p}} = R_H\left(\frac{1}{p^2} - \frac{1}{n^2}\right) \qquad \text{avec} \quad R_H = \frac{E_0}{hc} \approx 1{,}10 \cdot 10^7\ \text{m}^{-1}
$$
où $E_0 = 13{,}6$ eV, à convertir en joules. $R_H$ est la constante de Rydberg.

| Série | Niveau d'arrivée | Domaine | Plus grande $\lambda$ | Limite ($n \to \infty$) |
|---|---|---|---|---|
| Lyman | $p = 1$ | ultraviolet | $122$ nm | $91$ nm |
| Balmer | $p = 2$ | visible et proche UV | $657$ nm | $365$ nm |
| Paschen | $p = 3$ | infrarouge | $1{,}88$ µm | $0{,}82$ µm |

La plus **grande** longueur d'onde d'une série correspond à la plus **petite** différence d'énergie : c'est la transition depuis le niveau juste au-dessus.

---

## 5. Absorption, excitation et ionisation

**Un atome n'absorbe un photon que si son énergie correspond exactement à une transition**, ou si elle suffit à l'ioniser.

**Ionisation.** C'est l'arrachement de l'électron. L'**énergie d'ionisation** à partir du niveau $n$ est :
$$
E_i = E_\infty - E_n = \frac{13{,}6}{n^2}\ \text{eV}
$$
Depuis l'état fondamental, $E_i = 13{,}6$ eV. Si le photon a une énergie $E > E_i$, l'électron part avec l'énergie cinétique $E_C = E - E_i$.

> **Exemple.** Un atome d'hydrogène est dans son état fondamental.
> - **Photon de $12{,}75$ eV :** $-13{,}6 + 12{,}75 = -0{,}85$ eV $= E_4$. Il est absorbé, et l'atome passe au niveau $4$.
> - **Photon de $12{,}0$ eV :** $-13{,}6 + 12{,}0 = -1{,}6$ eV, qui n'est pas un niveau. Il n'est pas absorbé.
> - **Photon de $15{,}0$ eV :** l'atome est ionisé, et l'électron emporte $15{,}0 - 13{,}6 = 1{,}4$ eV.

---

## 6. Autres atomes et applications

Tous les atomes ont des niveaux d'énergie quantifiés, mais la formule en $\dfrac{1}{n^2}$ ne vaut **que pour l'hydrogène**. Pour les autres, les niveaux sont donnés par l'énoncé.

**Applications :** analyse chimique par spectroscopie, étude des étoiles, lampes à vapeur de sodium ou de mercure, lasers.

---

## À retenir

- L'énergie d'un atome est **quantifiée**. Pour l'hydrogène, $E_n = -\dfrac{13{,}6}{n^2}$ eV.
- Transition : $h\nu = \dfrac{hc}{\lambda} = E_n - E_p$, avec $E_n > E_p$.
- Séries : Lyman ($p = 1$, UV), Balmer ($p = 2$, visible), Paschen ($p = 3$, IR).
- Ionisation depuis l'état fondamental : $13{,}6$ eV.
- Un photon n'est absorbé que si son énergie correspond **exactement** à une transition, ou dépasse l'énergie d'ionisation.

---

## Exercices d'application

**Exercice 1.** Calculer la longueur d'onde du photon émis lors de la transition de $n = 4$ à $n = 2$. Cette raie est-elle visible ?

**Indices.**

- Les niveaux de l'hydrogène sont $E_n = -\dfrac{13{,}6}{n^2}$ (en eV). Calcule $E_4$ et $E_2$.
- L'énergie du photon est la différence $E_4 - E_2$. Déduis-en $\lambda$, puis compare avec les limites du visible : $400$ à $800$ nm.

**Exercice 2.** Un atome d'hydrogène, dans son état fondamental, absorbe un photon de $13{,}06$ eV.
1. Quel niveau atteint-il ?
2. Combien de raies différentes un ensemble d'atomes portés à ce niveau peut-il émettre en se désexcitant ?

**Indices.**

- 1) L'énergie du photon s'ajoute à celle du niveau fondamental, $-13{,}6$ eV. Cherche quel niveau $E_n$ correspond au résultat.
- 2) Une raie correspond à un couple de niveaux. Dessine les niveaux et trace toutes les flèches possibles vers le bas.

**Exercice 3.** Quelle est la plus grande longueur d'onde capable d'ioniser un atome d'hydrogène pris dans l'état $n = 2$ ?

**Indices.**

- Ioniser l'atome, c'est l'amener à l'énergie $0$. Quelle énergie faut-il depuis le niveau $n = 2$ ?
- $E = \dfrac{hc}{\lambda}$ : la plus grande longueur d'onde correspond à la plus petite énergie possible.

### Corrigés

**Exercice 1.** $E_4 - E_2 = -0{,}85 + 3{,}40 = 2{,}55$ eV, donc $\lambda = \dfrac{1\,241}{2{,}55} \approx 487$ nm. Elle est comprise entre $400$ et $800$ nm : elle est visible (bleu-vert).

**Exercice 2.**
1. $-13{,}6 + 13{,}06 = -0{,}54$ eV $= E_5$ : l'atome passe au niveau $5$.
2. On compte tous les couples de niveaux parmi $5$ : $C_5^2 = 10$ raies.

**Exercice 3.** Il faut au moins $E_i = 3{,}40$ eV, donc $\lambda \leq \dfrac{1\,241}{3{,}40} \approx 365$ nm. C'est la limite de la série de Balmer.
