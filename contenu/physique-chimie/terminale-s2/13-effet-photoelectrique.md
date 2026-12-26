---
titre: Effet photoélectrique
slug: ts2-pc-effet-photoelectrique-cours
genre: fiche_cours
acces: gratuit
statut: publiee
mode: generee_ia_relue
niveau: terminale
serie: s1, s2
matiere: physique-chimie
chapitre: effet-photoelectrique
duree_minutes: 40
validateur: Omar Nguer
valide_le: 2026-12-26
sources: Programme officiel de sciences physiques, Terminales S1 et S2 (2008)
---

# Effet photoélectrique

Une lumière ultraviolette peut arracher des électrons à une plaque de zinc, alors qu'une lumière rouge très intense n'y parvient pas. La théorie ondulatoire ne l'explique pas. En 1905, Einstein propose une idée révolutionnaire : la lumière transporte son énergie **par paquets**. C'est la naissance de la notion de photon.

**À la fin du chapitre, tu dois savoir :**

- décrire l'effet photoélectrique et l'existence d'un seuil ;
- calculer l'énergie d'un photon, en joules et en électronvolts ;
- appliquer la relation d'Einstein ;
- expliquer la dualité onde-corpuscule et citer des applications.

Données : constante de Planck $h = 6{,}62 \cdot 10^{-34}\ \text{J}\cdot\text{s}$ ; $c = 3{,}0 \cdot 10^8\ \text{m}\cdot\text{s}^{-1}$ ; $e = 1{,}6 \cdot 10^{-19}$ C ; masse de l'électron $m = 9{,}1 \cdot 10^{-31}$ kg.

---

## 1. Mise en évidence

**Expérience de Hertz.** Une plaque de zinc bien décapée est fixée sur un électroscope et chargée **négativement**.
- Éclairée par une lampe à vapeur de mercure, riche en ultraviolets, elle se **décharge** : des électrons sont arrachés au métal.
- Si on place une plaque de verre, qui absorbe les ultraviolets, devant la lampe, il ne se passe **plus rien**, même avec une lumière intense.
- Si la plaque est chargée **positivement**, on n'observe pas de décharge : les électrons éventuellement émis sont aussitôt rattrapés.

**Définition.** L'**effet photoélectrique** est l'émission d'électrons par un métal convenablement éclairé.

---

## 2. Fréquence et longueur d'onde seuil

Pour chaque métal, l'effet ne se produit que si la fréquence $\nu$ de la lumière est au moins égale à une **fréquence seuil** $\nu_0$. En longueur d'onde, la condition est inversée :
$$
\nu \geq \nu_0 \qquad\Longleftrightarrow\qquad \lambda \leq \lambda_0 \qquad \text{avec} \quad \lambda_0 = \frac{c}{\nu_0}
$$

En dessous du seuil, augmenter la puissance de la lumière ne sert à rien. Au-dessus, l'émission est instantanée, même avec une lumière faible. **La théorie ondulatoire ne peut pas expliquer ce seuil.**

---

## 3. Le photon

**Hypothèse d'Einstein.** Une lumière de fréquence $\nu$ est formée de grains d'énergie, les **photons**. Chacun transporte un **quantum** d'énergie :
$$
E = h\,\nu = \frac{h\,c}{\lambda}
$$
Un photon a une masse nulle et se déplace à la vitesse $c$ dans le vide.

**L'électronvolt.** À cette échelle, le joule est trop grand. On utilise :
$$
1\ \text{eV} = 1{,}6 \cdot 10^{-19}\ \text{J}
$$
**Formule pratique :** $E\,(\text{eV}) \approx \dfrac{1\,241}{\lambda\,(\text{nm})}$.

> **Exemple.** Un photon de longueur d'onde $400$ nm a pour énergie $E = \dfrac{6{,}62 \cdot 10^{-34} \times 3{,}0 \cdot 10^8}{400 \cdot 10^{-9}} \approx 4{,}97 \cdot 10^{-19}$ J, soit $3{,}10$ eV.

---

## 4. Travail d'extraction et relation d'Einstein

Pour arracher un électron, il faut fournir au moins le **travail d'extraction** $W_0$, qui dépend du métal :
$$
W_0 = h\,\nu_0 = \frac{h\,c}{\lambda_0}
$$

Un électron absorbe **un seul photon, en entier**. Si $h\nu \geq W_0$, il est arraché, et l'énergie restante devient de l'énergie cinétique. **Relation d'Einstein :**
$$
E_{C\,max} = h\nu - W_0 = h(\nu - \nu_0)
$$

- Si $h\nu < W_0$ : pas d'émission.
- Si $h\nu = W_0$ : l'électron est arraché sans vitesse.
- Une lumière plus **puissante** apporte plus de photons, donc plus d'électrons, mais **pas des électrons plus rapides**.

| Métal | Césium | Potassium | Sodium | Zinc |
|---|---|---|---|---|
| $W_0$ (eV), ordre de grandeur | $1{,}9$ | $2{,}25$ | $2{,}3$ | $3{,}3$ à $4{,}3$ |

> **Exemple.** Du potassium ($W_0 = 2{,}25$ eV) est éclairé en lumière de longueur d'onde $400$ nm.
> - $\lambda_0 = \dfrac{1\,241}{2{,}25} \approx 552$ nm. Comme $400 < 552$, il y a émission.
> - $E_{C\,max} = 3{,}10 - 2{,}25 = 0{,}85$ eV $\approx 1{,}36 \cdot 10^{-19}$ J.
> - $v_{max} = \sqrt{\dfrac{2E_{C\,max}}{m}} \approx 5{,}5 \cdot 10^5\ \text{m}\cdot\text{s}^{-1}$.

---

## 5. Dualité onde-corpuscule et applications

La lumière a **deux aspects complémentaires** :
- **ondulatoire**, pour expliquer les interférences et la diffraction ;
- **corpusculaire**, pour expliquer l'effet photoélectrique.

La relation $E = h\nu$ relie les deux : l'énergie du corpuscule est donnée par la fréquence de l'onde. Selon l'expérience, c'est l'un ou l'autre aspect qui se manifeste.

**Applications :** détecteurs de lumière et de passage, ouverture automatique de portes, comptage d'objets, alarmes, capteurs d'images. Les **panneaux solaires** utilisent un effet voisin, l'effet photovoltaïque, dans lequel les photons libèrent des électrons à l'intérieur d'un semi-conducteur.

---

## À retenir

- Effet photoélectrique : émission d'électrons par un métal éclairé, si $\nu \geq \nu_0$, soit $\lambda \leq \lambda_0$.
- Photon : $E = h\nu = \dfrac{hc}{\lambda}$.
- $W_0 = h\nu_0$ et $E_{C\,max} = h(\nu - \nu_0)$.
- La **fréquence** fixe l'énergie des électrons ; la **puissance** fixe leur nombre.
- Convertir en **joules** avant de calculer une vitesse.

---

## Exercices d'application

**Exercice 1.** La longueur d'onde seuil d'un métal est $0{,}50$ µm.
1. Calculer le travail d'extraction en eV.
2. On l'éclaire successivement avec $\lambda_1 = 0{,}60$ µm et $\lambda_2 = 0{,}42$ µm. Y a-t-il émission ? Si oui, calculer l'énergie cinétique et la vitesse maximales.

**Indices.**

- 1) $W_0 = \dfrac{hc}{\lambda_0}$. En pratique, $E\,(\text{eV}) = \dfrac{1\,241}{\lambda\,(\text{nm})}$.
- 2) Il y a émission seulement si $\lambda < \lambda_0$. Dans ce cas, $E_{C\,max} = \dfrac{hc}{\lambda} - W_0$ ; convertis en joules avant de calculer la vitesse.

**Exercice 2.** Un laser de $1{,}0$ mW émet une lumière de longueur d'onde $633$ nm. Combien de photons émet-il par seconde ?

**Indices.**

- Calcule l'énergie d'un seul photon : $E = \dfrac{hc}{\lambda}$.
- Un laser de $1{,}0$ mW émet $1{,}0 \cdot 10^{-3}$ J chaque seconde. Combien de photons faut-il pour faire cette énergie ?

**Exercice 3.** Une plaque de césium ($W_0 = 1{,}9$ eV) émet des électrons d'énergie cinétique maximale $0{,}60$ eV. Calculer la longueur d'onde de la lumière utilisée.

**Indices.**

- L'énergie du photon se partage en deux : $h\nu = W_0 + E_{C\,max}$.
- Additionne les deux énergies en eV, puis utilise $\lambda\,(\text{nm}) = \dfrac{1\,241}{E\,(\text{eV})}$.

### Corrigés

**Exercice 1.**
1. $W_0 = \dfrac{1\,241}{500} \approx 2{,}48$ eV.
2. $\lambda_1 > \lambda_0$ : pas d'émission. $\lambda_2 < \lambda_0$ : émission. $E = \dfrac{1\,241}{420} \approx 2{,}95$ eV, donc $E_{C\,max} \approx 0{,}47$ eV $\approx 7{,}6 \cdot 10^{-20}$ J et $v_{max} \approx 4{,}1 \cdot 10^5\ \text{m}\cdot\text{s}^{-1}$.

**Exercice 2.** Énergie d'un photon : $\dfrac{hc}{\lambda} \approx 3{,}14 \cdot 10^{-19}$ J. Énergie émise en $1$ s : $1{,}0 \cdot 10^{-3}$ J. Nombre de photons : $\dfrac{1{,}0 \cdot 10^{-3}}{3{,}14 \cdot 10^{-19}} \approx 3{,}2 \cdot 10^{15}$.

**Exercice 3.** $h\nu = W_0 + E_{C\,max} = 2{,}5$ eV, donc $\lambda = \dfrac{1\,241}{2{,}5} \approx 496$ nm, soit environ $0{,}50$ µm.
