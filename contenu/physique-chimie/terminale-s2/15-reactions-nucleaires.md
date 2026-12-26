---
titre: Réactions nucléaires
slug: ts2-pc-reactions-nucleaires-cours
genre: fiche_cours
acces: gratuit
statut: publiee
mode: generee_ia_relue
niveau: terminale
serie: s1, s2
matiere: physique-chimie
chapitre: reactions-nucleaires
duree_minutes: 50
validateur: Omar Nguer
valide_le: 2026-12-26
sources: Programme officiel de sciences physiques, Terminales S1 et S2 (2008)
---

# Réactions nucléaires

Au cœur de l'atome, le noyau peut se transformer : spontanément, c'est la radioactivité ; ou sous l'effet d'un choc, c'est la fission ou la fusion. Les énergies mises en jeu sont environ un million de fois plus grandes que dans une réaction chimique. C'est ce qui fait briller le Soleil.

**À la fin du chapitre, tu dois savoir :**

- calculer un défaut de masse et une énergie de liaison ;
- comparer la stabilité de deux noyaux ;
- équilibrer une équation nucléaire et reconnaître les rayonnements ;
- utiliser la loi de décroissance, la période et l'activité ;
- calculer l'énergie libérée par une réaction nucléaire.

Données : $m_p = 1{,}00728$ u ; $m_n = 1{,}00866$ u ; $1\ \text{u} = 1{,}66 \cdot 10^{-27}$ kg $= 931{,}5\ \text{MeV}/c^2$ ; $\mathcal{N}_A = 6{,}02 \cdot 10^{23}\ \text{mol}^{-1}$.

---

## 1. Le noyau et l'équivalence masse-énergie

Un noyau se note $^{A}_{Z}\text{X}$ : $Z$ est le nombre de protons, $A$ le nombre de **nucléons** (protons et neutrons). Il contient donc $A - Z$ neutrons. Deux **isotopes** ont le même $Z$ mais des $A$ différents.

**Relation d'Einstein.** Toute masse $m$ au repos possède une énergie :
$$
E = m\,c^2
$$
Si la masse d'un système diminue de $\Delta m$, il libère l'énergie $\Delta m\,c^2$. En pratique : une masse de $1$ u équivaut à $931{,}5$ MeV, avec $1\ \text{MeV} = 1{,}6 \cdot 10^{-13}$ J.

---

## 2. Énergie de liaison et stabilité

**Défaut de masse.** La masse $m$ d'un noyau est toujours **inférieure** à la somme des masses de ses nucléons séparés :
$$
\Delta m = Z\,m_p + (A - Z)\,m_n - m > 0
$$

**Énergie de liaison.** C'est l'énergie qu'il faut fournir au noyau, au repos, pour séparer tous ses nucléons :
$$
E_\ell = \Delta m\,c^2 = \left[Z\,m_p + (A - Z)\,m_n - m\right]c^2
$$

**Stabilité.** Pour comparer deux noyaux, on calcule l'énergie de liaison **par nucléon**, $\dfrac{E_\ell}{A}$. **Plus elle est grande, plus le noyau est stable.** Elle est maximale, vers $8{,}8$ MeV par nucléon, pour les noyaux de masse moyenne comme le fer. Les noyaux légers peuvent donc gagner en stabilité par **fusion**, les noyaux lourds par **fission**.

> **Exemple.** Noyau d'hélium $^{4}_{2}\text{He}$, de masse $4{,}00150$ u : $\Delta m = 2 \times 1{,}00728 + 2 \times 1{,}00866 - 4{,}00150 = 0{,}03038$ u, donc $E_\ell \approx 28{,}3$ MeV et $\dfrac{E_\ell}{A} \approx 7{,}1$ MeV par nucléon.

---

## 3. Radioactivité

La **radioactivité** est la désintégration **spontanée** d'un noyau instable, avec émission d'un rayonnement. Elle est aléatoire, et ne dépend ni de la température ni de la combinaison chimique.

**Lois de conservation (Soddy).** Dans toute équation nucléaire, il y a conservation :
- du **nombre de nucléons** (somme des $A$) ;
- de la **charge** (somme des $Z$).

| Type | Particule émise | Équation générale | Propriétés |
|---|---|---|---|
| α | noyau d'hélium $^{4}_{2}\text{He}$ | $^{A}_{Z}\text{X} \rightarrow {}^{A-4}_{Z-2}\text{Y} + {}^{4}_{2}\text{He}$ | très ionisant, peu pénétrant (arrêté par une feuille de papier) |
| β⁻ | électron $^{\ \,0}_{-1}\text{e}$ | $^{A}_{Z}\text{X} \rightarrow {}^{\ \ A}_{Z+1}\text{Y} + {}^{\ \,0}_{-1}\text{e}$ | moins ionisant, plus pénétrant (arrêté par quelques mm d'aluminium) |
| β⁺ | positon $^{0}_{1}\text{e}$ | $^{A}_{Z}\text{X} \rightarrow {}^{\ \ A}_{Z-1}\text{Y} + {}^{0}_{1}\text{e}$ | s'annihile avec un électron |
| γ | photon | $\text{Y}^* \rightarrow \text{Y} + \gamma$ | peu ionisant, très pénétrant (atténué par le plomb) |

Le rayonnement γ accompagne souvent les autres : le noyau fils, formé dans un état excité $\text{Y}^*$, se désexcite en émettant un photon. Les désintégrations β s'accompagnent aussi d'un neutrino ou d'un antineutrino, sans masse notable ni charge.

Une **famille radioactive** est l'ensemble des noyaux obtenus par désintégrations successives d'un noyau « père » jusqu'à un noyau stable.

> **Exemple.** $^{210}_{\ 84}\text{Po} \rightarrow {}^{206}_{\ 82}\text{Pb} + {}^{4}_{2}\text{He}$ (α) et $^{14}_{\ 6}\text{C} \rightarrow {}^{14}_{\ 7}\text{N} + {}^{\ \,0}_{-1}\text{e}$ (β⁻).

---

## 4. Loi de décroissance, période et activité

Si un échantillon contient $N_0$ noyaux radioactifs à $t = 0$, il en reste à l'instant $t$ :
$$
N = N_0\,e^{-\lambda t}
$$
$\lambda$ est la **constante radioactive**, en $\text{s}^{-1}$.

**Période (ou demi-vie) $T$ :** c'est la durée au bout de laquelle la **moitié** des noyaux présents se sont désintégrés. $\dfrac{N_0}{2} = N_0e^{-\lambda T}$ donne :
$$
T = \frac{\ln 2}{\lambda}
$$
Après $n$ périodes, il reste $N = \dfrac{N_0}{2^n}$.

![Décroissance du nombre de noyaux radioactifs en fonction du temps](/images/cours/p15-decroissance.svg)

**Activité.** C'est le nombre de désintégrations par seconde, en **becquerels** (Bq) :
$$
A = -\frac{dN}{dt} = \lambda N = A_0\,e^{-\lambda t}
$$

La masse restante suit la même loi : $m = m_0e^{-\lambda t}$.

> **Exemple (iode 131, $T = 8{,}0$ jours).** $\lambda = \dfrac{0{,}693}{8{,}0 \times 86\,400} \approx 1{,}0 \cdot 10^{-6}\ \text{s}^{-1}$. Un échantillon de $1{,}0$ µg contient $N = \dfrac{1{,}0 \cdot 10^{-6}}{131} \times 6{,}02 \cdot 10^{23} \approx 4{,}6 \cdot 10^{15}$ noyaux. Son activité est $\lambda N \approx 4{,}6 \cdot 10^9$ Bq. Après $24$ jours, soit $3$ périodes, elle est divisée par $8$.

---

## 5. Énergie libérée par une réaction nucléaire

On compare la masse totale avant et après :
$$
E = \left(m_{\text{avant}} - m_{\text{après}}\right)c^2
$$
Si $E > 0$, la réaction libère de l'énergie. On peut aussi utiliser les énergies de liaison : $E = E_\ell(\text{après}) - E_\ell(\text{avant})$.

> **Exemple.** $^{226}_{\ 88}\text{Ra} \rightarrow {}^{222}_{\ 86}\text{Rn} + {}^{4}_{2}\text{He}$, avec des masses de noyaux de $225{,}9771$ u, $221{,}9704$ u et $4{,}0015$ u. $\Delta m = 0{,}0052$ u, donc $E = 0{,}0052 \times 931{,}5 \approx 4{,}8$ MeV, emportés presque entièrement par la particule α.

---

## 6. Fission et fusion

**Fission.** Un noyau **lourd** capture un neutron lent et se casse en deux noyaux plus légers, en libérant des neutrons :
$$
^{235}_{\ 92}\text{U} + {}^{1}_{0}\text{n} \rightarrow {}^{94}_{38}\text{Sr} + {}^{140}_{\ 54}\text{Xe} + 2\,{}^{1}_{0}\text{n}
$$
Les neutrons émis provoquent d'autres fissions : c'est une **réaction en chaîne**, contrôlée dans une centrale nucléaire, explosive dans la bombe A. Chaque fission libère environ $200$ MeV, soit près de $0{,}9$ MeV par nucléon.

**Fusion.** Deux noyaux **légers** s'unissent :
$$
^{2}_{1}\text{H} + {}^{3}_{1}\text{H} \rightarrow {}^{4}_{2}\text{He} + {}^{1}_{0}\text{n}
$$
Elle libère $17{,}6$ MeV, soit environ $3{,}5$ MeV par nucléon, donc plus que la fission à masse égale. Mais les noyaux, tous positifs, se repoussent : il faut une température de plusieurs dizaines de millions de degrés. Elle a lieu dans les étoiles et dans la bombe H. Sa maîtrise pour produire de l'électricité est encore à l'étude.

---

## 7. Applications et précautions

- **Médecine** : imagerie (scintigraphie), traitement de cancers.
- **Datation** : carbone 14 ($T = 5\,730$ ans) pour des restes d'êtres vivants.
- **Énergie** : centrales nucléaires.
- **Industrie et agriculture** : contrôle de soudures, conservation d'aliments, traceurs.

**Précautions.** Les rayonnements ionisants endommagent les cellules. On s'en protège par la **distance**, un **écran** adapté et une **durée d'exposition** la plus courte possible.

---

## À retenir

- $E_\ell = \left[Zm_p + (A - Z)m_n - m\right]c^2$. Plus $\dfrac{E_\ell}{A}$ est grand, plus le noyau est stable.
- Équations nucléaires : conservation de la somme des $A$ et de la somme des $Z$.
- $N = N_0e^{-\lambda t}$, $T = \dfrac{\ln 2}{\lambda}$, $A = \lambda N$. Après $n$ périodes, on divise par $2^n$.
- Énergie libérée : $(m_{\text{avant}} - m_{\text{après}})c^2$, avec $1$ u pour $931{,}5$ MeV.
- Fission : noyaux lourds. Fusion : noyaux légers.

---

## Exercices d'application

**Exercice 1.** Le noyau de fer $^{56}_{26}\text{Fe}$ a une masse de $55{,}9207$ u. Calculer son énergie de liaison par nucléon. Est-il plus stable que l'hélium 4 ?

**Indices.**

- Compte les protons ($Z = 26$) et les neutrons ($A - Z$). Le défaut de masse est la masse des nucléons séparés moins la masse du noyau.
- Convertis avec $1$ u $= 931{,}5\ \text{MeV}/c^2$, divise par $A$, puis compare avec $7{,}1$ MeV par nucléon pour l'hélium 4.

**Exercice 2.** L'uranium $^{238}_{\ 92}\text{U}$ se transforme en plomb $^{206}_{\ 82}\text{Pb}$ par une suite de désintégrations α et β⁻. Déterminer leur nombre.

**Indices.**

- Une désintégration α enlève $4$ nucléons et $2$ charges. Une désintégration β⁻ ne change pas le nombre de nucléons et ajoute $1$ charge.
- Note $x$ le nombre de α et $y$ le nombre de β⁻. Commence par la conservation du nombre de nucléons : elle ne contient que $x$.

**Exercice 3.** Le polonium 210 est émetteur α, de période $138$ jours. Un échantillon en contient $1{,}0$ mg.
1. Calculer sa constante radioactive et son activité initiale.
2. Quelle masse reste-t-il après $414$ jours ?

**Indices.**

- 1) $\lambda = \dfrac{\ln 2}{T}$ avec $T$ en secondes, et $A_0 = \lambda N_0$. Pour trouver $N_0$, passe par la quantité de matière : $n = \dfrac{m}{M}$, avec $M = 210$ g/mol.
- 2) Combien de périodes y a-t-il dans $414$ jours ? À chaque période, la masse restante est divisée par $2$.

**Exercice 4.** Un morceau de bois ancien a une activité en carbone 14 quatre fois plus faible que celle d'un bois récent de même masse. Estimer son âge.

**Indices.**

- À chaque période, l'activité est divisée par $2$. Combien de fois faut-il la diviser par $2$ pour qu'elle soit quatre fois plus faible ?
- La période du carbone 14 est d'environ $5\,730$ ans.

**Exercice 5.** Calculer l'énergie libérée par la fusion d'un noyau de deutérium ($2{,}01355$ u) et d'un noyau de tritium ($3{,}01550$ u).

**Indices.**

- Écris l'équation : ${}^2_1\text{H} + {}^3_1\text{H} \rightarrow {}^4_2\text{He} + {}^1_0n$.
- Calcule la perte de masse (masses avant moins masses après) avec $4{,}00150$ u pour l'hélium et $1{,}00866$ u pour le neutron, puis multiplie par $931{,}5$ MeV.

### Corrigés

**Exercice 1.** $\Delta m = 26 \times 1{,}00728 + 30 \times 1{,}00866 - 55{,}9207 \approx 0{,}5284$ u, donc $E_\ell \approx 492$ MeV et $\dfrac{E_\ell}{A} \approx 8{,}8$ MeV par nucléon. C'est plus que pour l'hélium ($7{,}1$) : le fer est plus stable.

**Exercice 2.** Soit $x$ désintégrations α et $y$ désintégrations β⁻. Nucléons : $238 = 206 + 4x$, donc $x = 8$. Charge : $92 = 82 + 2x - y$, donc $y = 6$.

**Exercice 3.**
1. $\lambda = \dfrac{0{,}693}{138 \times 86\,400} \approx 5{,}8 \cdot 10^{-8}\ \text{s}^{-1}$. $N_0 = \dfrac{1{,}0 \cdot 10^{-3}}{210} \times 6{,}02 \cdot 10^{23} \approx 2{,}9 \cdot 10^{18}$ noyaux, donc $A_0 = \lambda N_0 \approx 1{,}7 \cdot 10^{11}$ Bq.
2. $414 = 3 \times 138$ : il reste $\dfrac{1{,}0}{2^3} = 0{,}125$ mg.

**Exercice 4.** $\dfrac{A}{A_0} = \dfrac{1}{4} = \dfrac{1}{2^2}$ : deux périodes se sont écoulées, soit environ $11\,460$ ans.

**Exercice 5.** $\Delta m = 2{,}01355 + 3{,}01550 - 4{,}00150 - 1{,}00866 = 0{,}01889$ u, donc $E \approx 17{,}6$ MeV.
