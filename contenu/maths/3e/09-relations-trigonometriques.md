---
titre: Relations trigonométriques dans un triangle rectangle
slug: 3e-maths-relations-trigonometriques-cours
genre: fiche_cours
acces: gratuit
statut: publiee
mode: generee_ia_relue
niveau: 3e
serie:
matiere: maths
chapitre: relations-trigonometriques
duree_minutes: 40
validateur: Omar Nguer
valide_le: 2026-12-26
sources: Programmes de mathématiques du premier cycle, Sénégal (2006), fascicule ADEM Dakar
---

# Relations trigonométriques dans un triangle rectangle

Avec un seul angle et une seule longueur, on peut calculer tous les autres côtés d'un triangle rectangle : hauteur d'un immeuble, pente d'un toit, largeur d'un fleuve. Les outils s'appellent **cosinus**, **sinus** et **tangente**.

**À la fin du chapitre, tu dois savoir :**

- utiliser le théorème de Pythagore et sa réciproque ;
- utiliser la relation métrique qui vient de l'aire ;
- calculer un côté ou un angle avec le cosinus, le sinus ou la tangente ;
- utiliser les relations entre cosinus, sinus et tangente.

---

## 1. Théorème de Pythagore et réciproque

**Théorème.** Si $ABC$ est rectangle en $A$, alors $BC^2 = AB^2 + AC^2$.

**Réciproque.** Si $BC^2 = AB^2 + AC^2$, alors $ABC$ est rectangle en $A$.

> **Exemples.**
> - $ABC$ est rectangle en $A$, $AB = 5$ et $AC = 12$ : $BC^2 = 25 + 144 = 169$, donc $BC = 13$.
> - Un triangle a pour côtés $6$, $8$ et $11$. Le plus grand côté donne $11^2 = 121$, et $6^2 + 8^2 = 100$. Les nombres sont différents : le triangle n'est pas rectangle.

**Construire un segment de longueur $\sqrt{a}$.** Un triangle rectangle dont les côtés de l'angle droit mesurent $1$ et $2$ a une hypoténuse de longueur $\sqrt{5}$. Avec $1$ et $1$, on obtient $\sqrt{2}$ ; avec $\sqrt{2}$ et $1$, on obtient $\sqrt{3}$.

---

## 2. Relation métrique dans le triangle rectangle

Soit $ABC$ rectangle en $A$ et $H$ le pied de la hauteur issue de $A$. L'aire du triangle peut se calculer de deux façons : $\dfrac{AB \times AC}{2}$ ou $\dfrac{BC \times AH}{2}$. Donc :
$$
AB \times AC = BC \times AH
$$

> **Exemple.** Avec $AB = 5$, $AC = 12$ et $BC = 13$ : $AH = \dfrac{5 \times 12}{13} = \dfrac{60}{13} \approx 4{,}6$.

---

## 3. Cosinus, sinus et tangente d'un angle aigu

Dans un triangle rectangle, pour un angle aigu donné, on nomme :
- l'**hypoténuse**, en face de l'angle droit ;
- le côté **opposé** à l'angle ;
- le côté **adjacent** à l'angle, l'autre côté de l'angle droit.

![Triangle ABC rectangle en A : côté adjacent, côté opposé et hypoténuse pour l'angle B](/images/cours/3e-triangle-rectangle.svg)

$$
\cos\widehat{B} = \frac{\text{adjacent}}{\text{hypoténuse}} = \frac{AB}{BC} \qquad \sin\widehat{B} = \frac{\text{opposé}}{\text{hypoténuse}} = \frac{AC}{BC}
$$
$$
\tan\widehat{B} = \frac{\text{opposé}}{\text{adjacent}} = \frac{AC}{AB}
$$

**Moyen de s'en souvenir :** **SOH CAH TOA** (Sinus = Opposé / Hypoténuse, Cosinus = Adjacent / Hypoténuse, Tangente = Opposé / Adjacent).

Le cosinus et le sinus d'un angle aigu sont toujours compris **entre $0$ et $1$**, car l'hypoténuse est le plus grand côté. La tangente, elle, peut dépasser $1$.

---

## 4. Calculer une longueur

**Méthode :**
1. repérer l'angle connu, le côté connu et le côté cherché ;
2. choisir la formule qui contient ces deux côtés ;
3. calculer.

> **Exemple.** $ABC$ est rectangle en $A$, $\widehat{B} = 35°$ et $BC = 10$ cm. Calculer $AB$ et $AC$.
> - $AB$ est adjacent à $\widehat{B}$ : $\cos 35° = \dfrac{AB}{10}$, donc $AB = 10\cos 35° \approx 8{,}2$ cm.
> - $AC$ est opposé à $\widehat{B}$ : $\sin 35° = \dfrac{AC}{10}$, donc $AC = 10\sin 35° \approx 5{,}7$ cm.

**Vérifie que ta calculatrice est en mode degré.**

---

## 5. Calculer un angle

On calcule d'abord le cosinus, le sinus ou la tangente, puis on trouve l'angle avec la calculatrice (touches $\cos^{-1}$, $\sin^{-1}$, $\tan^{-1}$) ou une table trigonométrique.

> **Exemple.** $ABC$ est rectangle en $A$, $AB = 4$ et $AC = 3$. $\tan\widehat{B} = \dfrac{AC}{AB} = \dfrac{3}{4} = 0{,}75$, donc $\widehat{B} \approx 37°$.

**Avec une table,** on donne souvent un **encadrement** : $\tan 36° \approx 0{,}727$ et $\tan 37° \approx 0{,}754$, donc $36° < \widehat{B} < 37°$.

---

## 6. Relations entre cosinus, sinus et tangente

Pour tout angle aigu $\widehat{B}$ :
$$
\cos^2\widehat{B} + \sin^2\widehat{B} = 1 \qquad\qquad \tan\widehat{B} = \frac{\sin\widehat{B}}{\cos\widehat{B}}
$$

*Pourquoi ?* $\cos^2\widehat{B} + \sin^2\widehat{B} = \dfrac{AB^2 + AC^2}{BC^2} = \dfrac{BC^2}{BC^2} = 1$, d'après Pythagore.

**Angles complémentaires.** Dans un triangle rectangle, $\widehat{B} + \widehat{C} = 90°$, et le côté opposé à l'un est adjacent à l'autre :
$$
\sin\widehat{B} = \cos\widehat{C} \qquad\qquad \cos\widehat{B} = \sin\widehat{C}
$$
Par exemple, $\sin 20° = \cos 70°$.

> **Exemple.** $\widehat{B}$ est aigu et $\cos\widehat{B} = \dfrac{3}{5}$. Alors $\sin^2\widehat{B} = 1 - \dfrac{9}{25} = \dfrac{16}{25}$. Un sinus d'angle aigu est positif, donc $\sin\widehat{B} = \dfrac{4}{5}$, et $\tan\widehat{B} = \dfrac{4}{5} \times \dfrac{5}{3} = \dfrac{4}{3}$.

---

## 7. Angles remarquables

| Angle | $30°$ | $45°$ | $60°$ |
|---|---|---|---|
| $\sin$ | $\dfrac{1}{2}$ | $\dfrac{\sqrt{2}}{2}$ | $\dfrac{\sqrt{3}}{2}$ |
| $\cos$ | $\dfrac{\sqrt{3}}{2}$ | $\dfrac{\sqrt{2}}{2}$ | $\dfrac{1}{2}$ |
| $\tan$ | $\dfrac{\sqrt{3}}{3}$ | $1$ | $\sqrt{3}$ |

Ces valeurs se retrouvent avec un demi-carré (pour $45°$) et un demi-triangle équilatéral (pour $30°$ et $60°$).

---

## À retenir

- Pythagore : $BC^2 = AB^2 + AC^2$ si l'angle droit est en $A$. Aire : $AB \times AC = BC \times AH$.
- **SOH CAH TOA**.
- $\cos^2 x + \sin^2 x = 1$ et $\tan x = \dfrac{\sin x}{\cos x}$.
- Angles complémentaires : le sinus de l'un est le cosinus de l'autre.
- Dire que le triangle est **rectangle** avant d'utiliser une formule.

---

## Exercices d'application

**Exercice 1.** $EFG$ est rectangle en $E$, $EF = 6$ cm et $FG = 10$ cm.
1. Calculer $EG$.
2. Calculer $\cos\widehat{F}$ et en déduire $\widehat{F}$ au degré près.
3. Calculer la distance du point $E$ à la droite $(FG)$.

**Indices.**

- 1) Le triangle est rectangle en $E$ : quelle est l'hypoténuse ? Utilise le théorème de Pythagore. 2) $\cos = \dfrac{\text{côté adjacent}}{\text{hypoténuse}}$.
- 3) La distance de $E$ à $(FG)$ est la hauteur issue de $E$. Calcule l'aire du triangle de deux façons.

**Exercice 2.** Une échelle de $5$ m est appuyée contre un mur vertical. Elle fait un angle de $65°$ avec le sol. À quelle hauteur touche-t-elle le mur ? À quelle distance du mur se trouve son pied ?

**Indices.**

- Fais un schéma : le mur, le sol et l'échelle forment un triangle rectangle. Quel côté est l'échelle ?
- La hauteur est le côté opposé à l'angle de $65°$, et la distance au mur est le côté adjacent : choisis entre $\sin$ et $\cos$.

**Exercice 3.** $x$ est un angle aigu tel que $\sin x = \dfrac{\sqrt{5}}{3}$. Calculer la valeur exacte de $\cos x$ et de $\tan x$.

**Indices.**

- Pour tout angle aigu, $\cos^2x + \sin^2x = 1$.
- Calcule $\cos^2x$, prends la racine carrée (le cosinus d'un angle aigu est positif), puis utilise $\tan x = \dfrac{\sin x}{\cos x}$.

**Exercice 4.** D'un point situé à $40$ m du pied d'un minaret, sur un sol horizontal, on voit son sommet sous un angle de $30°$ avec l'horizontale. Calculer la valeur exacte de sa hauteur, puis une valeur arrondie au mètre.

**Indices.**

- Fais un schéma : le minaret, le sol et la ligne de visée forment un triangle rectangle.
- Tu connais le côté adjacent à l'angle et tu cherches le côté opposé : quelle relation les relie ? Rappel : $\tan 30° = \dfrac{\sqrt{3}}{3}$.

### Corrigés

**Exercice 1.**
1. $EG^2 = 10^2 - 6^2 = 64$, donc $EG = 8$ cm.
2. $\cos\widehat{F} = \dfrac{EF}{FG} = 0{,}6$, donc $\widehat{F} \approx 53°$.
3. $EF \times EG = FG \times EH$, donc $EH = \dfrac{6 \times 8}{10} = 4{,}8$ cm.

**Exercice 2.** L'échelle est l'hypoténuse du triangle rectangle formé avec le mur et le sol. Hauteur : $5\sin 65° \approx 4{,}5$ m. Distance au mur : $5\cos 65° \approx 2{,}1$ m.

**Exercice 3.** $\cos^2 x = 1 - \dfrac{5}{9} = \dfrac{4}{9}$ et $\cos x > 0$, donc $\cos x = \dfrac{2}{3}$. $\tan x = \dfrac{\sqrt{5}}{3} \times \dfrac{3}{2} = \dfrac{\sqrt{5}}{2}$.

**Exercice 4.** $\tan 30° = \dfrac{h}{40}$, donc $h = 40 \times \dfrac{\sqrt{3}}{3} = \dfrac{40\sqrt{3}}{3} \approx 23$ m.
