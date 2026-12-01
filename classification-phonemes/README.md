# Classification de phonèmes

Projet d'**analyse de données** (Master 1 ECAP, IAE Nantes), réalisé par **Jules Bouscaud
et Patrice Kolié**.

> **Question.** Peut-on reconnaître automatiquement cinq phonèmes à partir du spectre de
> leur signal sonore ?

## Résultats principaux

- **L'analyse factorielle discriminante (AFD) l'emporte** : environ 92 % des trames de test
  bien classées (**8,2 % d'erreur**), contre 13,6 % pour la PLS-DA.
- **Les erreurs viennent surtout de « aa » et « ao »**, deux voyelles au spectre très proche.
- **Sans étiquettes**, le critère de silhouette retient trois groupes : deux phonèmes se
  détachent nettement, les trois autres se chevauchent.
- La **sPLS-DA** sélectionne 77 fréquences sur 256.

| Méthode | Apprentissage | Validation croisée (LOO) | Test |
|---|---|---|---|
| **AFD** | **5,6 %** | **8,1 %** | **8,2 %** |
| PLS-DA | 12,8 % | 12,9 % | 13,6 % |

## Données

| Base | Source | Contenu |
|---|---|---|
| `phoneme.csv` | *The Elements of Statistical Learning* (Hastie, Tibshirani, Friedman), d'après TIMIT | 4 509 trames de 50 locuteurs, 256 log-périodogrammes ; phonèmes iy (1 163), ao (1 022), sh (872), dcl (757), aa (695) |

## Méthode

- **Exploration** : ACP sur les 256 fréquences.
- **Non supervisé** : classification ascendante hiérarchique sur composantes (HCPC) et
  k-means, nombre de classes choisi par le critère de silhouette.
- **Supervisé** : AFD, PLS-DA et sPLS-DA, avec partition apprentissage / test stratifiée,
  validation croisée leave-one-out, matrices de confusion et courbes ROC.

## Contenu du dossier

| Fichier | Contenu |
|---|---|
| `Dossier Bouscaud_Kolié.pdf` | Rapport final |
| `code_bouscaud_kolie.qmd` | Code Quarto |
| `phoneme.csv` | Base de données |

## Reproduire

Ouvrir `code_bouscaud_kolie.qmd` dans RStudio avec `phoneme.csv` dans le même dossier, puis
le compiler (Render).

## Outils

R (FactoMineR, factoextra, cluster, mixOmics, DiscriMiner, caret, ggplot2), Quarto.
