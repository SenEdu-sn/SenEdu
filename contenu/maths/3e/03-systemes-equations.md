---
titre: Équations et systèmes d'équations à deux inconnues
slug: 3e-maths-systemes-equations-cours
genre: fiche_cours
acces: gratuit
statut: publiee
mode: generee_ia_relue
niveau: 3e
serie:
matiere: maths
chapitre: systemes-equations
duree_minutes: 40
validateur: Omar Nguer
valide_le: 2026-12-26
sources: Programmes de mathématiques du premier cycle, Sénégal (2006), fascicule ADEM Dakar
---

# Équations et systèmes d'équations à deux inconnues

Trois cahiers et deux stylos coûtent $1\,300$ F ; un cahier et quatre stylos coûtent $1\,100$ F. Combien coûte un cahier ? Ici, il y a **deux** inconnues, donc il faut **deux** équations. Ce chapitre donne plusieurs méthodes pour résoudre ce type de problème, un grand classique du BFEM.

**À la fin du chapitre, tu dois savoir :**

- vérifier qu'un couple est solution d'une équation ou d'un système ;
- résoudre un système par substitution, par combinaison et graphiquement ;
- traduire un problème par un système et le résoudre.

---

## 1. Équation du premier degré à deux inconnues

C'est une équation de la forme $ax + by = c$, où $a$ et $b$ ne sont pas tous les deux nuls. Une solution est un **couple** $(x\,; y)$ qui vérifie l'égalité.

> **Exemple.** $2x + y = 7$.
> - $(3\,; 1)$ est solution, car $2 \times 3 + 1 = 7$.
> - $(1\,; 3)$ n'est pas solution, car $2 \times 1 + 3 = 5$. **L'ordre compte !**

Une telle équation a une **infinité** de solutions. On en trouve autant qu'on veut en choisissant $x$ et en calculant $y$ : ici, $y = 7 - 2x$.

**Interprétation graphique.** Dans un repère, les points $M(x\,; y)$ dont les coordonnées vérifient $ax + by = c$ forment une **droite**. Pour la tracer, il suffit de deux points.

---

## 2. Système de deux équations

Résoudre un **système**, c'est trouver les couples $(x\,; y)$ qui vérifient les **deux** équations à la fois. On le note avec une accolade :
$$
\begin{cases} 3x + 2y = 1\,300 \\ x + 4y = 1\,100 \end{cases}
$$

On peut remplacer un système par un système équivalent en multipliant une équation par un nombre non nul, ou en ajoutant les deux équations membre à membre.

---

## 3. Résolution par substitution

**Méthode :**
1. exprimer une inconnue en fonction de l'autre dans l'une des équations ;
2. **remplacer** dans l'autre équation, qui n'a plus qu'une inconnue ;
3. résoudre, puis calculer la seconde inconnue ;
4. vérifier.

Elle est pratique quand une inconnue a pour coefficient $1$ ou $-1$.

> **Exemple.** Résoudre $\begin{cases} 3x + 2y = 1\,300 \\ x + 4y = 1\,100 \end{cases}$
> - La deuxième équation donne $x = 1\,100 - 4y$.
> - On remplace dans la première : $3(1\,100 - 4y) + 2y = 1\,300$.
> - $3\,300 - 12y + 2y = 1\,300$, donc $-10y = -2\,000$ et $y = 200$.
> - $x = 1\,100 - 4 \times 200 = 300$.
> - Vérification : $3 \times 300 + 2 \times 200 = 1\,300$ et $300 + 4 \times 200 = 1\,100$.
> - $S = \{(300\,; 200)\}$ : un cahier coûte $300$ F et un stylo $200$ F.

---

## 4. Résolution par combinaison

**Méthode :** on multiplie les équations par des nombres bien choisis pour que les coefficients d'une inconnue soient **opposés**. En ajoutant membre à membre, cette inconnue disparaît.

> **Exemple.** Résoudre $\begin{cases} 2x + 3y = 4 \\ 5x - 2y = -9 \end{cases}$
> - Pour éliminer $y$, on multiplie la première équation par $2$ et la deuxième par $3$ :
> $$
> \begin{cases} 4x + 6y = 8 \\ 15x - 6y = -27 \end{cases}
> $$
> - On ajoute : $19x = -19$, donc $x = -1$.
> - On remplace dans la première équation : $-2 + 3y = 4$, donc $y = 2$.
> - Vérification dans la deuxième : $5 \times (-1) - 2 \times 2 = -9$.
> - $S = \{(-1\,; 2)\}$.

---

## 5. Résolution graphique

On trace les deux droites dans un même repère. Les coordonnées de leur **point d'intersection** forment la solution du système.

> **Exemple.** $\begin{cases} x + y = 5 \\ 2x - y = 1 \end{cases}$
> - $(D_1)$ : $x + y = 5$ passe par $(0\,; 5)$ et $(5\,; 0)$.
> - $(D_2)$ : $2x - y = 1$ passe par $(0\,; -1)$ et $(1\,; 1)$.
> - Les droites se coupent en $(2\,; 3)$, donc $S = \{(2\,; 3)\}$.

![Les droites D1 et D2 se coupent au point de coordonnées 2 et 3](/images/cours/3e-systeme.svg)

La lecture graphique manque parfois de précision : **vérifie par le calcul**.

---

## 6. Nombre de solutions

| Position des deux droites | Nombre de solutions |
|---|---|
| Sécantes | une seule |
| Parallèles et distinctes | aucune |
| Confondues | une infinité |

> **Exemples.**
> - $\begin{cases} x + 2y = 3 \\ 2x + 4y = 10 \end{cases}$ : en multipliant la première par $2$, on obtient $2x + 4y = 6$, ce qui contredit la deuxième. $S = \varnothing$.
> - $\begin{cases} x + 2y = 3 \\ 2x + 4y = 6 \end{cases}$ : les deux équations sont équivalentes. Il y a une infinité de solutions, tous les couples $(3 - 2y\,; y)$.

---

## 7. Résoudre un problème avec un système

**Les étapes :**
1. choisir les deux inconnues et écrire ce qu'elles représentent ;
2. traduire chaque information par une équation ;
3. résoudre le système ;
4. **revenir au problème** : la solution a-t-elle un sens ? Répondre par une phrase.

> **Exemple.** Au stade, $500$ spectateurs ont payé leur place. Les tribunes coûtent $2\,000$ F et les gradins $1\,000$ F. La recette est de $650\,000$ F. Combien de places de chaque sorte ont été vendues ?
> - Soit $x$ le nombre de places en tribune et $y$ le nombre de places en gradin.
> - $\begin{cases} x + y = 500 \\ 2\,000x + 1\,000y = 650\,000 \end{cases}$ On divise la deuxième équation par $1\,000$ : $2x + y = 650$.
> - On soustrait la première de la deuxième : $x = 150$, puis $y = 350$.
> - On a vendu $150$ places en tribune et $350$ en gradin.

---

## À retenir

- Une solution est un **couple** $(x\,; y)$, dans cet ordre.
- **Substitution** : pratique si un coefficient vaut $1$ ou $-1$.
- **Combinaison** : rendre opposés les coefficients d'une inconnue, puis ajouter.
- **Graphiquement** : la solution est le point d'intersection des deux droites.
- Droites parallèles : aucune solution ; confondues : une infinité.
- Toujours **vérifier** dans les deux équations de départ.

---

## Exercices d'application

**Exercice 1.** Résoudre par la méthode de ton choix :
a) $\begin{cases} x - 3y = 5 \\ 2x + y = 3 \end{cases}$ ; b) $\begin{cases} 3x + 4y = 10 \\ 5x - 6y = 4 \end{cases}$

**Indices.**

- a) Dans la première équation, $x$ est facile à isoler : la substitution est pratique. b) Aucune inconnue ne s'isole facilement : essaie la combinaison.
- b) Multiplie la première équation par $3$ et la deuxième par $2$ : que deviennent les $y$ quand tu ajoutes ?

**Exercice 2.** Résoudre graphiquement, puis par le calcul : $\begin{cases} y = x + 1 \\ y = -2x + 7 \end{cases}$

**Indices.**

- Graphiquement : trace les deux droites (deux points suffisent pour chacune) et lis les coordonnées de leur point commun.
- Par le calcul : les deux expressions sont égales au même $y$, donc elles sont égales entre elles.

**Exercice 3.** Une tirelire contient $30$ pièces, les unes de $100$ F, les autres de $250$ F, pour un total de $4\,500$ F. Combien y a-t-il de pièces de chaque sorte ?

**Indices.**

- Choisis deux inconnues : le nombre de pièces de $100$ F et le nombre de pièces de $250$ F.
- Écris une équation pour le **nombre** de pièces, et une autre pour la **valeur** totale. Tu peux simplifier la deuxième en divisant par $50$.

**Exercice 4.** Le périmètre d'un champ rectangulaire est $140$ m. Si on augmente la largeur de $5$ m et qu'on diminue la longueur de $5$ m, le champ devient carré. Calculer ses dimensions, puis son aire.

**Indices.**

- Appelle $L$ la longueur et $\ell$ la largeur. Le périmètre te donne $L + \ell$.
- Dans un carré, tous les côtés sont égaux : écris que la nouvelle largeur est égale à la nouvelle longueur.

### Corrigés

**Exercice 1.**
- a) $x = 5 + 3y$, donc $2(5 + 3y) + y = 3$, soit $7y = -7$ et $y = -1$. Puis $x = 5 - 3 = 2$. $S = \{(2\,; -1)\}$.
- b) On multiplie la première par $3$ et la deuxième par $2$ : $9x + 12y = 30$ et $10x - 12y = 8$. On ajoute : $19x = 38$, donc $x = 2$. Puis $6 + 4y = 10$ et $y = 1$. $S = \{(2\,; 1)\}$.

**Exercice 2.** Par le calcul : $x + 1 = -2x + 7$, donc $3x = 6$, $x = 2$ et $y = 3$. Graphiquement, les droites se coupent au point $(2\,; 3)$. $S = \{(2\,; 3)\}$.

**Exercice 3.** Soit $x$ le nombre de pièces de $100$ F et $y$ celui des pièces de $250$ F. $x + y = 30$ et $100x + 250y = 4\,500$, soit $2x + 5y = 90$. Avec $x = 30 - y$ : $60 - 2y + 5y = 90$, donc $3y = 30$, $y = 10$ et $x = 20$. Il y a $20$ pièces de $100$ F et $10$ pièces de $250$ F.

**Exercice 4.** Soit $L$ la longueur et $\ell$ la largeur. $L + \ell = 70$ et $\ell + 5 = L - 5$, soit $L - \ell = 10$. On ajoute : $2L = 80$, donc $L = 40$ m et $\ell = 30$ m. L'aire est $40 \times 30 = 1\,200\ \text{m}^2$.
