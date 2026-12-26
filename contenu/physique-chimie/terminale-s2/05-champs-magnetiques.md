---
titre: Champs magnétiques et champs magnétiques des courants
slug: ts2-pc-champs-magnetiques-cours
genre: fiche_cours
acces: gratuit
statut: publiee
mode: generee_ia_relue
niveau: terminale
serie: s1, s2
matiere: physique-chimie
chapitre: champs-magnetiques
duree_minutes: 40
validateur: Omar Nguer
valide_le: 2026-12-26
sources: Programme officiel de sciences physiques, Terminales S1 et S2 (2008)
---

# Champs magnétiques et champs magnétiques des courants

Une boussole s'oriente, deux aimants s'attirent ou se repoussent, un fil parcouru par un courant dévie une aiguille aimantée : dans tous ces cas, un **champ magnétique** est présent. Ce chapitre apprend à le décrire et à calculer celui que créent les courants.

**À la fin du chapitre, tu dois savoir :**

- décrire les interactions magnétiques et reconnaître les pôles d'un aimant ;
- représenter un vecteur champ magnétique et des lignes de champ ;
- calculer le champ créé par un fil, une spire, une bobine plate et un solénoïde ;
- composer deux champs, en particulier avec celui de la Terre.

Donnée : perméabilité du vide $\mu_0 = 4\pi \cdot 10^{-7}$ SI.

---

## 1. Aimants et interactions magnétiques

Un **aimant** attire le fer, le nickel et le cobalt. Il possède deux pôles : le **pôle nord** et le **pôle sud**. On ne peut pas les séparer : un aimant brisé donne deux aimants complets.

- Deux pôles de **même nom se repoussent**, deux pôles de **noms contraires s'attirent**.
- Un aimant **permanent** (acier) garde son aimantation. Un aimant **temporaire** (fer doux) la perd quand la cause disparaît : c'est le cas du noyau d'un électroaimant.

**Expérience d'Œrsted (1820).** Un fil parcouru par un courant fait dévier une aiguille aimantée placée à côté. Un courant électrique est donc, lui aussi, une source de champ magnétique. Réciproquement, un aimant exerce une force sur un courant (chapitre « Loi de Laplace »).

---

## 2. Vecteur champ magnétique et lignes de champ

En un point $M$, le champ magnétique est représenté par un vecteur $\vec{B}$ :
- **direction** : celle d'une petite aiguille aimantée placée en $M$ ;
- **sens** : du pôle sud vers le pôle nord de l'aiguille ;
- **valeur** : en **tesla** (T), mesurée avec un teslamètre à sonde de Hall.

**Composition.** Si plusieurs sources créent en $M$ les champs $\vec{B}_1$, $\vec{B}_2$…, le champ total est leur somme **vectorielle** : $\vec{B} = \vec{B}_1 + \vec{B}_2 + \dots$

**Lignes de champ.** Ce sont des courbes tangentes en chaque point à $\vec{B}$, orientées dans son sens. À l'extérieur d'un aimant, elles vont du pôle nord au pôle sud. La limaille de fer les dessine : c'est le **spectre magnétique**.

**Champ uniforme.** $\vec{B}$ y est le même en tout point ; les lignes de champ sont des droites parallèles. C'est le cas entre les branches d'un aimant en U et à l'intérieur d'un long solénoïde.

**Notation.** Un vecteur perpendiculaire à la figure se note $\odot$ s'il sort vers le lecteur et $\otimes$ s'il s'enfonce.

---

## 3. Champ créé par un fil rectiligne

Les lignes de champ sont des **cercles** centrés sur le fil, dans des plans perpendiculaires. À la distance $d$ d'un fil long parcouru par un courant $I$ :
$$
B = \frac{\mu_0 I}{2\pi d}
$$

**Règle de la main droite.** On saisit le fil de la main droite, le pouce dans le sens du courant : les autres doigts s'enroulent dans le sens de $\vec{B}$. Choisis une seule règle d'orientation et garde-la pour tous les cas.

> **Exemple.** À $5{,}0$ cm d'un fil parcouru par $10$ A : $B = \dfrac{4\pi \cdot 10^{-7} \times 10}{2\pi \times 0{,}050} = 4{,}0 \cdot 10^{-5}$ T.

---

## 4. Champ au centre d'une spire et d'une bobine plate

Au centre d'une **spire** circulaire de rayon $R$, $\vec{B}$ est perpendiculaire au plan de la spire :
$$
B = \frac{\mu_0 I}{2R} \qquad \text{et, pour une bobine plate de } N \text{ spires,} \qquad B = \frac{\mu_0 N I}{2R}
$$

**Sens.** Les doigts de la main droite suivent le courant dans la spire : le pouce indique le sens de $\vec{B}$. La face par laquelle $\vec{B}$ **sort** est la face **nord**.

---

## 5. Champ à l'intérieur d'un solénoïde

Un **solénoïde** est une bobine dont la longueur $L$ est grande devant le rayon. À l'intérieur, le champ est **uniforme**, parallèle à l'axe, et vaut :
$$
B = \mu_0\,n\,I = \mu_0\,\frac{N}{L}\,I
$$
où $n = \dfrac{N}{L}$ est le nombre de spires **par mètre**. À l'extérieur, le champ ressemble à celui d'un aimant droit. Le sens se trouve comme pour une spire.

> **Exemple.** Un solénoïde de $40$ cm comporte $500$ spires et est parcouru par $2{,}0$ A. $n = \dfrac{500}{0{,}40} = 1\,250\ \text{m}^{-1}$, donc $B = 4\pi \cdot 10^{-7} \times 1\,250 \times 2{,}0 \approx 3{,}1 \cdot 10^{-3}$ T.

---

## 6. Champ magnétique terrestre

La Terre se comporte comme un gros aimant. En un lieu, son champ $\vec{B}_T$ a deux composantes :
- la composante **horizontale** $\vec{B}_H$, dirigée vers le nord magnétique, celle qui oriente une boussole ($B_H \approx 2 \cdot 10^{-5}$ T) ;
- la composante **verticale** $\vec{B}_V$.

L'angle $I$ entre $\vec{B}_T$ et l'horizontale est l'**inclinaison** : $B_H = B_T\cos I$ et $B_V = B_T\sin I$. L'angle entre le nord magnétique et le nord géographique est la **déclinaison**.

**Mesurer un champ avec une boussole.** Si une bobine crée un champ horizontal $\vec{B}$ **perpendiculaire** à $\vec{B}_H$, l'aiguille s'oriente suivant $\vec{B} + \vec{B}_H$ et tourne d'un angle $\alpha$ tel que :
$$
\tan\alpha = \frac{B}{B_H}
$$

> **Exemple.** Une bobine plate ($N = 50$, $R = 10$ cm, $I = 0{,}10$ A) crée en son centre $B = \dfrac{4\pi \cdot 10^{-7} \times 50 \times 0{,}10}{2 \times 0{,}10} \approx 3{,}1 \cdot 10^{-5}$ T. Si $\vec{B}$ est horizontal et perpendiculaire à $\vec{B}_H$, avec $B_H = 2{,}0 \cdot 10^{-5}$ T : $\tan\alpha \approx 1{,}57$, donc $\alpha \approx 58°$.

---

## À retenir

- $\vec{B}$ s'exprime en tesla et se compose **vectoriellement**.
- Fil : $B = \dfrac{\mu_0 I}{2\pi d}$. Bobine plate : $B = \dfrac{\mu_0 NI}{2R}$. Solénoïde : $B = \mu_0 nI$ avec $n = \dfrac{N}{L}$.
- Le champ est uniforme à l'intérieur d'un solénoïde long.
- Sens : règle de la main droite.
- Boussole et bobine perpendiculaires : $\tan\alpha = \dfrac{B}{B_H}$.

---

## Exercices d'application

**Exercice 1.** On veut créer un champ de $5{,}0 \cdot 10^{-3}$ T dans un solénoïde de $50$ cm parcouru par $4{,}0$ A. Combien de spires faut-il ?

**Indices.**

- Le champ dans un solénoïde long est $B = \mu_0nI$, où $n$ est le nombre de spires par mètre.
- Calcule d'abord $n$, puis multiplie par la longueur du solénoïde, en mètres.

**Exercice 2.** L'axe d'un solénoïde est horizontal et perpendiculaire à $\vec{B}_H$ ($B_H = 2{,}0 \cdot 10^{-5}$ T). Une petite boussole placée à l'intérieur dévie de $45°$ quand on établit le courant. Le solénoïde compte $200$ spires par mètre. Calculer l'intensité.

**Indices.**

- La boussole s'oriente selon la somme des deux champs, $\vec{B}_H$ et $\vec{B}$, qui sont perpendiculaires. Fais un schéma.
- Sur le schéma, $\tan\alpha = \dfrac{B}{B_H}$. Tu en déduis $B$, puis $I$ avec $B = \mu_0nI$.

**Exercice 3.** Deux fils parallèles distants de $10$ cm sont parcourus par des courants de $5{,}0$ A. Calculer le champ au milieu des deux fils :
1. si les courants sont de même sens ;
2. s'ils sont de sens contraires.

**Indices.**

- Un fil rectiligne crée à la distance $d$ un champ $B = \dfrac{\mu_0I}{2\pi d}$. Au milieu, $d$ n'est pas $10$ cm.
- Dessine les deux champs au milieu avec la règle de la main droite : selon le sens des courants, ils s'ajoutent ou se compensent.

### Corrigés

**Exercice 1.** $n = \dfrac{B}{\mu_0 I} = \dfrac{5{,}0 \cdot 10^{-3}}{4\pi \cdot 10^{-7} \times 4{,}0} \approx 995\ \text{m}^{-1}$, donc $N = nL \approx 497$, soit environ $500$ spires.

**Exercice 2.** $\tan 45° = 1$, donc $B = B_H = 2{,}0 \cdot 10^{-5}$ T. $I = \dfrac{B}{\mu_0 n} = \dfrac{2{,}0 \cdot 10^{-5}}{4\pi \cdot 10^{-7} \times 200} \approx 0{,}080$ A, soit $80$ mA.

**Exercice 3.** Chaque fil crée au milieu ($d = 5{,}0$ cm) un champ de valeur $\dfrac{4\pi \cdot 10^{-7} \times 5{,}0}{2\pi \times 0{,}050} = 2{,}0 \cdot 10^{-5}$ T.
1. Même sens : les deux champs sont opposés, donc $B = 0$.
2. Sens contraires : les deux champs ont le même sens, donc $B = 4{,}0 \cdot 10^{-5}$ T.
