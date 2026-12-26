---
titre: Acide fort, base forte et dosage
slug: ts2-pc-acide-fort-base-forte-cours
genre: fiche_cours
acces: gratuit
statut: publiee
mode: generee_ia_relue
niveau: terminale
serie: s1, s2
matiere: physique-chimie
chapitre: acide-fort-base-forte
duree_minutes: 45
validateur: Omar Nguer
valide_le: 2026-12-26
sources: Programme officiel de sciences physiques, Terminales S1 et S2 (2008)
---

# Acide fort, base forte et dosage

L'acide chlorhydrique et la soude sont deux produits dangereux ; mélangés en proportions exactes, ils donnent de l'eau salée. Cette réaction permet de **doser** un acide ou une base, c'est-à-dire de mesurer une concentration inconnue. C'est un exercice classique du bac.

**À la fin du chapitre, tu dois savoir :**

- reconnaître un acide fort et une base forte, et calculer le pH de leurs solutions ;
- calculer le pH d'un mélange acide fort-base forte ;
- tracer et exploiter la courbe $\text{pH} = f(V_B)$ ;
- déterminer l'équivalence et choisir un indicateur coloré.

Les solutions sont à $25$ °C, avec $K_e = 10^{-14}$.

**Sécurité :** porter blouse, gants et lunettes, et toujours verser l'acide dans l'eau, jamais l'inverse.

---

## 1. Acides forts

Un **acide fort** réagit **totalement** avec l'eau. Pour le chlorure d'hydrogène :
$$
\text{HCl} + \text{H}_2\text{O} \rightarrow \text{H}_3\text{O}^+ + \text{Cl}^-
$$

**Établissons la relation entre pH et $C$.**
- Conservation de la matière : $[\text{Cl}^-] = C$.
- Électroneutralité : $[\text{H}_3\text{O}^+] = [\text{Cl}^-] + [\text{OH}^-]$.
- La solution étant acide, $[\text{OH}^-]$ est négligeable, donc $[\text{H}_3\text{O}^+] = C$.

$$
\text{pH} = -\log C
$$

**Domaine de validité :** pour un monoacide fort, $10^{-5} < C < 10^{-1}\ \text{mol}\cdot\text{L}^{-1}$. Pour des solutions plus diluées, il faut tenir compte des ions de l'eau ; plus concentrées, les interactions entre ions faussent la formule.

**Autres acides forts :** $\text{HNO}_3$, $\text{HBr}$, $\text{HI}$, $\text{HClO}_4$, et $\text{H}_2\text{SO}_4$ en solution assez diluée (deux acidités : $[\text{H}_3\text{O}^+] \approx 2C$).

> **Exemple.** Pour de l'acide chlorhydrique à $2{,}0 \cdot 10^{-2}\ \text{mol}\cdot\text{L}^{-1}$ : $\text{pH} = -\log(2{,}0 \cdot 10^{-2}) \approx 1{,}7$. Si on dilue $10$ fois, le pH augmente de $1$ et devient $2{,}7$.

---

## 2. Bases fortes

Une **base forte** donne des ions $\text{OH}^-$ de façon **totale**. L'hydroxyde de sodium se dissout suivant :
$$
\text{NaOH} \rightarrow \text{Na}^+ + \text{OH}^-
$$
Donc $[\text{OH}^-] = C$, et $[\text{H}_3\text{O}^+] = \dfrac{10^{-14}}{C}$ :
$$
\text{pH} = 14 + \log C \qquad \text{(même domaine de validité)}
$$

**Autres bases fortes :** $\text{KOH}$, $\text{Ca(OH)}_2$ (deux ions $\text{OH}^-$ : $[\text{OH}^-] = 2C$), et l'ion éthanolate $\text{C}_2\text{H}_5\text{O}^-$, qui réagit totalement avec l'eau : $\text{C}_2\text{H}_5\text{O}^- + \text{H}_2\text{O} \rightarrow \text{C}_2\text{H}_5\text{OH} + \text{OH}^-$.

> **Exemple.** Pour une solution de soude à $5{,}0 \cdot 10^{-3}\ \text{mol}\cdot\text{L}^{-1}$ : $\text{pH} = 14 + \log(5{,}0 \cdot 10^{-3}) \approx 11{,}7$.

---

## 3. Réaction entre un acide fort et une base forte

Quand on mélange les deux solutions, les ions $\text{H}_3\text{O}^+$ et $\text{OH}^-$ réagissent :
$$
\text{H}_3\text{O}^+ + \text{OH}^- \rightarrow 2\,\text{H}_2\text{O}
$$
Cette réaction est **totale, rapide et exothermique**. Les ions $\text{Na}^+$ et $\text{Cl}^-$ sont spectateurs.

**pH d'un mélange.** On compare les quantités $n_A = C_AV_A$ et $n_B = C_BV_B$ :

| Cas | Réactif en excès | Calcul |
|---|---|---|
| $n_A > n_B$ | $\text{H}_3\text{O}^+$ | $[\text{H}_3\text{O}^+] = \dfrac{n_A - n_B}{V_A + V_B}$ |
| $n_A = n_B$ | aucun | $\text{pH} = 7$ |
| $n_A < n_B$ | $\text{OH}^-$ | $[\text{OH}^-] = \dfrac{n_B - n_A}{V_A + V_B}$, puis $\text{pH} = 14 + \log[\text{OH}^-]$ |

> **Exemple.** On mélange $20$ mL d'acide chlorhydrique à $0{,}10\ \text{mol}\cdot\text{L}^{-1}$ et $30$ mL de soude à $0{,}050\ \text{mol}\cdot\text{L}^{-1}$. $n_A = 2{,}0$ mmol et $n_B = 1{,}5$ mmol. L'acide est en excès de $0{,}5$ mmol dans $50$ mL : $[\text{H}_3\text{O}^+] = 1{,}0 \cdot 10^{-2}\ \text{mol}\cdot\text{L}^{-1}$ et $\text{pH} = 2{,}0$.

---

## 4. Courbe de dosage

**Montage.** Un bécher contient un volume $V_A$ d'acide, avec la sonde du pH-mètre et un agitateur. Une burette graduée contient la base, de concentration connue.

![Courbe de dosage de 10 mL d'acide chlorhydrique par la soude, avec le point d'équivalence à pH 7](/images/cours/c6-dosage.svg)

La courbe comporte trois parties :
1. le pH augmente **lentement** : l'acide est en excès ;
2. un **saut de pH** brusque, autour de l'équivalence ;
3. le pH augmente à nouveau lentement : la base est en excès.

**Équivalence.** C'est le moment où les réactifs ont été mélangés dans les proportions stœchiométriques :
$$
C_A V_A = C_B V_{B_E}
$$
Pour un acide fort et une base forte, il ne reste que des ions spectateurs : $\text{pH}_E = 7$ à $25$ °C.

**Trouver $E$ : méthode des tangentes.** On trace deux tangentes parallèles, de part et d'autre du saut, puis la parallèle à égale distance des deux. Elle coupe la courbe en $E$.

**Influence de la concentration.** Plus les solutions sont diluées, plus le saut de pH est **petit**. $\text{pH}_E$ reste égal à $7$.

---

## 5. Dosage colorimétrique

On peut repérer l'équivalence avec un **indicateur coloré**, sans pH-mètre.

**Choix de l'indicateur :** sa zone de virage doit contenir $\text{pH}_E$, ou au moins être située dans le saut de pH. Pour un acide fort et une base forte, le **bleu de bromothymol** ($6{,}0$ – $7{,}6$) convient parfaitement. Si le saut est assez grand, l'hélianthine et la phénolphtaléine conviennent aussi.

À l'équivalence, une seule goutte suffit à changer la couleur.

---

## À retenir

- Acide fort : $\text{pH} = -\log C$. Base forte : $\text{pH} = 14 + \log C$. Valable pour $10^{-5} < C < 10^{-1}\ \text{mol}\cdot\text{L}^{-1}$.
- $\text{H}_3\text{O}^+ + \text{OH}^- \rightarrow 2\,\text{H}_2\text{O}$ : totale, rapide, exothermique.
- Mélange : on cherche le réactif en **excès**, puis on divise par le volume **total**.
- Équivalence : $C_AV_A = C_BV_{B_E}$ et $\text{pH}_E = 7$ à $25$ °C.
- Indicateur : zone de virage contenant $\text{pH}_E$.

---

## Exercices d'application

**Exercice 1.** On dissout $0{,}24$ L de chlorure d'hydrogène gazeux dans l'eau pour obtenir $500$ mL de solution. Le volume molaire est $24\ \text{L}\cdot\text{mol}^{-1}$. Calculer la concentration et le pH.

**Indices.**

- Quantité de gaz dissous : $n = \dfrac{V}{V_m}$. Ensuite, $C = \dfrac{n}{V_{\text{solution}}}$.
- Le chlorure d'hydrogène donne un acide fort : $[\text{H}_3\text{O}^+] = C$.

**Exercice 2.** On dose $20$ mL d'acide chlorhydrique par de la soude à $0{,}10\ \text{mol}\cdot\text{L}^{-1}$. L'équivalence est obtenue pour $16$ mL.
1. Calculer la concentration de l'acide.
2. Calculer le pH initial, puis le pH après addition de $20$ mL de soude.

**Indices.**

- 1) À l'équivalence, $C_AV_A = C_BV_{B_E}$.
- 2) Au départ, seul l'acide fort compte. Après $20$ mL, l'équivalence est dépassée : calcule la soude en trop, puis divise par le volume **total** pour avoir $[\text{OH}^-]$.

**Exercice 3.** Quel volume d'eau faut-il ajouter à $50$ mL de soude de pH $12{,}0$ pour obtenir une solution de pH $11{,}0$ ?

**Indices.**

- Pour une base forte, traduis chaque pH en concentration $[\text{OH}^-]$ : de combien de fois diminue-t-elle ?
- Le volume est multiplié par le même facteur. On demande le volume d'eau **ajouté**, pas le volume final.

**Exercice 4.** On prépare une solution d'hydroxyde de calcium à $5{,}0 \cdot 10^{-3}\ \text{mol}\cdot\text{L}^{-1}$. Calculer son pH.

**Indices.**

- L'hydroxyde de calcium est $\text{Ca(OH)}_2$ : combien d'ions $\text{OH}^-$ libère-t-il par mole ?
- Pour une base forte à $25$ °C, $\text{pH} = 14 + \log[\text{OH}^-]$.

### Corrigés

**Exercice 1.** $n = \dfrac{0{,}24}{24} = 0{,}010$ mol, $C = \dfrac{0{,}010}{0{,}500} = 0{,}020\ \text{mol}\cdot\text{L}^{-1}$ et $\text{pH} = -\log(0{,}020) \approx 1{,}7$.

**Exercice 2.**
1. $C_A = \dfrac{C_BV_{B_E}}{V_A} = \dfrac{0{,}10 \times 16}{20} = 0{,}080\ \text{mol}\cdot\text{L}^{-1}$.
2. pH initial : $-\log(0{,}080) \approx 1{,}1$. Après $20$ mL : $n_B - n_A = 2{,}0 - 1{,}6 = 0{,}4$ mmol dans $40$ mL, donc $[\text{OH}^-] = 1{,}0 \cdot 10^{-2}\ \text{mol}\cdot\text{L}^{-1}$ et $\text{pH} = 12{,}0$.

**Exercice 3.** $[\text{OH}^-]$ passe de $10^{-2}$ à $10^{-3}\ \text{mol}\cdot\text{L}^{-1}$ : il faut diluer $10$ fois. Le volume final est $500$ mL, donc on ajoute $450$ mL d'eau.

**Exercice 4.** $[\text{OH}^-] = 2C = 1{,}0 \cdot 10^{-2}\ \text{mol}\cdot\text{L}^{-1}$, donc $\text{pH} = 12{,}0$.
