---
titre: Racine carrée
slug: 3e-maths-racine-carree-cours
genre: fiche_cours
acces: gratuit
statut: publiee
mode: generee_ia_relue
niveau: 3e
serie:
matiere: maths
chapitre: racine-carree
duree_minutes: 40
validateur: Omar Nguer
valide_le: 2026-12-26
sources: Programmes de mathématiques du premier cycle, Sénégal (2006), fascicule ADEM Dakar
---

# Racine carrée

Un terrain carré a une aire de $50\ \text{m}^2$. Quelle est la longueur de son côté ? On cherche un nombre dont le carré est $50$, et aucune fraction ne convient. Il faut un nouvel outil : la **racine carrée**. Ce chapitre sert partout ensuite, surtout en géométrie. Au BFEM, il y a presque toujours une question dessus.

**À la fin du chapitre, tu dois savoir :**

- utiliser la définition et les propriétés de la racine carrée ;
- simplifier une écriture comme $\sqrt{72}$ et réduire une somme de radicaux ;
- écrire un quotient sans radical au dénominateur ;
- utiliser la valeur absolue ;
- comparer deux nombres et encadrer un résultat.

---

## 1. Définition de la racine carrée

Soit $a$ un nombre **positif ou nul**. La **racine carrée** de $a$, notée $\sqrt{a}$, est le nombre **positif ou nul** dont le carré est $a$.

$$
\text{Si } a \geq 0 : \qquad \sqrt{a} \geq 0 \qquad \text{et} \qquad \left(\sqrt{a}\right)^2 = a
$$

Le symbole $\sqrt{\phantom{a}}$ s'appelle un **radical**.

> **Exemples.** $\sqrt{49} = 7$, car $7 \geq 0$ et $7^2 = 49$. De même, $\sqrt{0} = 0$, $\sqrt{1} = 1$ et $\sqrt{\dfrac{9}{4}} = \dfrac{3}{2}$.

**Attention :**
- $\sqrt{-9}$ **n'existe pas** : le carré d'un nombre n'est jamais négatif.
- $(-7)^2 = 49$, et pourtant $\sqrt{49} = 7$ et non $-7$ : une racine carrée n'est jamais négative.

**Carrés parfaits à connaître :** $1$, $4$, $9$, $16$, $25$, $36$, $49$, $64$, $81$, $100$, $121$, $144$, $169$, $196$, $225$.

---

## 2. Nombres irrationnels et ensemble des réels

Certaines racines carrées ne peuvent pas s'écrire comme une fraction de deux entiers. C'est le cas de $\sqrt{2}$, $\sqrt{3}$ ou $\sqrt{5}$. Ce sont des nombres **irrationnels**. Leur écriture décimale ne s'arrête jamais et n'a pas de période :
$$
\sqrt{2} \approx 1{,}414 \qquad \sqrt{3} \approx 1{,}732 \qquad \sqrt{5} \approx 2{,}236
$$

Il existe d'autres irrationnels, comme $\pi$.

Les nombres rationnels et les nombres irrationnels forment ensemble l'**ensemble des nombres réels**, noté $\mathbb{R}$.

**Valeur exacte et valeur approchée.** $\sqrt{2}$ est une valeur **exacte** ; $1{,}41$ est une valeur **approchée**. Garde la valeur exacte pendant tous les calculs, et n'arrondis qu'à la fin.

---

## 3. Racine carrée et opérations

Pour $a \geq 0$ et $b \geq 0$ :
$$
\sqrt{a \times b} = \sqrt{a} \times \sqrt{b} \qquad\qquad \sqrt{\frac{a}{b}} = \frac{\sqrt{a}}{\sqrt{b}} \quad (b \neq 0)
$$

**Piège classique :** il n'y a **pas** de règle pour la somme. En général, $\sqrt{a + b} \neq \sqrt{a} + \sqrt{b}$.

> **Contre-exemple.** $\sqrt{9 + 16} = \sqrt{25} = 5$, alors que $\sqrt{9} + \sqrt{16} = 3 + 4 = 7$.

**Simplifier un radical.** On cherche le plus grand carré parfait qui divise le nombre.

> **Exemples.**
> - $\sqrt{72} = \sqrt{36 \times 2} = \sqrt{36} \times \sqrt{2} = 6\sqrt{2}$.
> - $\sqrt{50} = \sqrt{25 \times 2} = 5\sqrt{2}$ : c'est le côté du terrain, soit environ $7{,}07$ m.

**Réduire une somme.** On simplifie chaque radical, puis on additionne ceux qui sont identiques, comme avec $2x + 3x = 5x$.

> **Exemple.** $A = 3\sqrt{8} - \sqrt{50} + 2\sqrt{18}$.
> $$
> A = 3 \times 2\sqrt{2} - 5\sqrt{2} + 2 \times 3\sqrt{2} = 6\sqrt{2} - 5\sqrt{2} + 6\sqrt{2} = 7\sqrt{2}
> $$

---

## 4. Développer avec des radicaux

Les identités remarquables restent valables :
$$
(a + b)^2 = a^2 + 2ab + b^2 \qquad (a - b)^2 = a^2 - 2ab + b^2 \qquad (a + b)(a - b) = a^2 - b^2
$$

> **Exemples.**
> - $(3 + \sqrt{2})^2 = 9 + 6\sqrt{2} + 2 = 11 + 6\sqrt{2}$.
> - $(\sqrt{5} - 1)^2 = 5 - 2\sqrt{5} + 1 = 6 - 2\sqrt{5}$.
> - $(\sqrt{7} + 2)(\sqrt{7} - 2) = 7 - 4 = 3$ : le radical a disparu.

---

## 5. Rendre rationnel un dénominateur

On évite de laisser un radical au dénominateur.

**Cas 1 : le dénominateur est un radical.** On multiplie le numérateur et le dénominateur par ce radical :
$$
\frac{6}{\sqrt{3}} = \frac{6 \times \sqrt{3}}{\sqrt{3} \times \sqrt{3}} = \frac{6\sqrt{3}}{3} = 2\sqrt{3}
$$

**Cas 2 : le dénominateur est une somme ou une différence.** On multiplie par l'**expression conjuguée** : celle de $a + b$ est $a - b$, et inversement.

> **Exemple.**
> $$
> \frac{4}{3 - \sqrt{5}} = \frac{4(3 + \sqrt{5})}{(3 - \sqrt{5})(3 + \sqrt{5})} = \frac{4(3 + \sqrt{5})}{9 - 5} = 3 + \sqrt{5}
> $$

---

## 6. Valeur absolue

La **valeur absolue** d'un nombre $a$, notée $|a|$, est sa distance à zéro sur la droite graduée :
$$
|a| = a \ \text{ si } a \geq 0 \qquad\qquad |a| = -a \ \text{ si } a \leq 0
$$
Une valeur absolue est toujours positive ou nulle : $|5| = 5$ et $|-5| = 5$.

**Propriété.** Pour tout réel $a$ :
$$
\sqrt{a^2} = |a|
$$

> **Exemple.** Écrire $\sqrt{(1 - \sqrt{3})^2}$ sans radical superposé. C'est $|1 - \sqrt{3}|$. Comme $\sqrt{3} \approx 1{,}7$, le nombre $1 - \sqrt{3}$ est négatif, donc $|1 - \sqrt{3}| = -(1 - \sqrt{3}) = \sqrt{3} - 1$.

**Erreur fréquente :** écrire $\sqrt{(1 - \sqrt{3})^2} = 1 - \sqrt{3}$. C'est impossible, car une racine carrée n'est jamais négative.

---

## 7. Comparer et encadrer

**Comparer.** Deux nombres **positifs** sont rangés dans le même ordre que leurs carrés.

> **Exemple.** Comparer $3\sqrt{5}$ et $7$. $(3\sqrt{5})^2 = 9 \times 5 = 45$ et $7^2 = 49$. Comme $45 < 49$ et que les deux nombres sont positifs, $3\sqrt{5} < 7$.

**Encadrer.** On part d'un encadrement du radical, et on applique les opérations étape par étape. **Multiplier par un nombre négatif change le sens des inégalités.**

> **Exemple.** Sachant que $1{,}41 < \sqrt{2} < 1{,}42$, encadrer $7 - 3\sqrt{2}$.
> - On multiplie par $-3$, négatif : $-4{,}26 < -3\sqrt{2} < -4{,}23$.
> - On ajoute $7$ : $2{,}74 < 7 - 3\sqrt{2} < 2{,}77$.
>
> Donc $7 - 3\sqrt{2} \approx 2{,}7$ à $0{,}1$ près par défaut.

---

## À retenir

- $\sqrt{a}$ existe si $a \geq 0$ ; $\sqrt{a} \geq 0$ et $(\sqrt{a})^2 = a$.
- $\sqrt{ab} = \sqrt{a}\sqrt{b}$ et $\sqrt{\dfrac{a}{b}} = \dfrac{\sqrt{a}}{\sqrt{b}}$, mais **rien pour la somme**.
- Pour simplifier : chercher un carré parfait. $\sqrt{72} = 6\sqrt{2}$.
- Pour rendre rationnel : multiplier par le radical ou par l'expression conjuguée.
- $\sqrt{a^2} = |a|$ : regarder le **signe** de $a$ avant de conclure.
- Pour comparer deux nombres positifs, comparer leurs carrés.

---

## Exercices d'application

**Exercice 1.** Écrire sous la forme $a\sqrt{b}$, avec $a$ et $b$ entiers et $b$ le plus petit possible :
$A = \sqrt{45}$ ; $B = \sqrt{12} + 5\sqrt{27} - \sqrt{75}$ ; $C = \sqrt{6} \times \sqrt{24} \times \sqrt{2}$.

**Indices.**

- Cherche dans chaque nombre un carré parfait ($4$, $9$, $16$, $25$…) que tu peux sortir de la racine.
- $A$ : $45 = 9 \times 5$. $B$ : écris chaque terme avec $\sqrt{3}$, puis additionne-les. $C$ : regroupe d'abord $\sqrt{6} \times \sqrt{24}$ sous une seule racine.

**Exercice 2.** Écrire sans radical au dénominateur : $D = \dfrac{10}{\sqrt{5}}$ et $E = \dfrac{\sqrt{3}}{2 + \sqrt{3}}$.

**Indices.**

- Il faut multiplier le haut **et** le bas par un même nombre bien choisi.
- $D$ : multiplie par $\sqrt{5}$. $E$ : multiplie par l'expression conjuguée $2 - \sqrt{3}$ et utilise $(a + b)(a - b) = a^2 - b^2$.

**Exercice 3.** On donne $x = 2 - \sqrt{5}$.
1. Quel est le signe de $x$ ?
2. Calculer $x^2$.
3. En déduire une écriture simple de $F = \sqrt{9 - 4\sqrt{5}}$.
4. Sachant que $2{,}23 < \sqrt{5} < 2{,}24$, encadrer $F$.

**Indices.**

- 1) Pour comparer $2$ et $\sqrt{5}$, compare leurs carrés. 2) Utilise $(a - b)^2 = a^2 - 2ab + b^2$.
- 3) Regarde bien le résultat de la question 2. Souviens-toi que $\sqrt{x^2} = |x|$, et que tu connais le signe de $x$.
- 4) Pars de l'encadrement de $\sqrt{5}$ et enlève $2$ partout.

**Exercice 4.** Un rectangle a pour longueur $L = 4 + \sqrt{3}$ et pour largeur $\ell = 4 - \sqrt{3}$, en cm. Calculer son périmètre, son aire et la longueur de sa diagonale.

**Indices.**

- Périmètre : quand tu additionnes $L$ et $\ell$, que deviennent les $\sqrt{3}$ ? Aire : reconnais $(a + b)(a - b)$.
- La diagonale partage le rectangle en deux triangles rectangles : utilise le théorème de Pythagore.

### Corrigés

**Exercice 1.**
- $A = \sqrt{9 \times 5} = 3\sqrt{5}$.
- $B = 2\sqrt{3} + 5 \times 3\sqrt{3} - 5\sqrt{3} = 2\sqrt{3} + 15\sqrt{3} - 5\sqrt{3} = 12\sqrt{3}$.
- $C = \sqrt{144} \times \sqrt{2} = 12\sqrt{2}$.

**Exercice 2.** $D = \dfrac{10\sqrt{5}}{5} = 2\sqrt{5}$. $E = \dfrac{\sqrt{3}(2 - \sqrt{3})}{(2 + \sqrt{3})(2 - \sqrt{3})} = \dfrac{2\sqrt{3} - 3}{4 - 3} = 2\sqrt{3} - 3$.

**Exercice 3.**
1. $2^2 = 4$ et $(\sqrt{5})^2 = 5$, donc $2 < \sqrt{5}$ et $x$ est **négatif**.
2. $x^2 = 4 - 4\sqrt{5} + 5 = 9 - 4\sqrt{5}$.
3. $F = \sqrt{x^2} = |x| = -x = \sqrt{5} - 2$.
4. $2{,}23 - 2 < \sqrt{5} - 2 < 2{,}24 - 2$, donc $0{,}23 < F < 0{,}24$.

**Exercice 4.**
- Périmètre : $2(L + \ell) = 2 \times 8 = 16$ cm.
- Aire : $L \times \ell = 16 - 3 = 13\ \text{cm}^2$.
- Diagonale, d'après Pythagore : $d^2 = L^2 + \ell^2 = (19 + 8\sqrt{3}) + (19 - 8\sqrt{3}) = 38$, donc $d = \sqrt{38} \approx 6{,}2$ cm.
