# Inégalités entre les pays du monde

Projet d'**analyse de données** (Master 1 ECAP, IAE Nantes), réalisé par **Jules Bouscaud
et Patrice Kolié**.

> **Question.** Quels indicateurs économiques, sanitaires et démographiques séparent le mieux
> les pays du monde, et quels groupes de pays se dessinent ?

## Résultats principaux

- **Un seul axe résume l'essentiel** : le premier axe de l'ACP porte **64,7 %** de
  l'information. Il oppose les pays riches à forte espérance de vie aux pays à forte
  mortalité infantile et forte fécondité. Avec le second axe, on atteint
  environ 80 %.
- **Trois groupes de pays** ressortent de la classification : pays développés (surtout en
  Europe), pays en développement (notamment en Amérique) et pays les moins avancés,
  majoritairement en Afrique subsaharienne.
- **Le Luxembourg est un point très atypique** : l'ACP est refaite sans lui pour vérifier la
  stabilité des axes.

## Données

| Base | Source | Contenu |
|---|---|---|
| `base_pays.csv` | Indicateurs internationaux par pays | 167 pays ; mortalité infantile, exportations, importations, dépenses de santé, revenu, inflation, espérance de vie, fécondité, PIB par habitant ; région géographique et niveau de développement |

## Méthode

- **Univarié** : statistiques descriptives, valeurs atypiques, normalité (Shapiro-Wilk).
- **Bivarié** : ANOVA, Khi-2, corrélations de Spearman.
- **Multivarié** : AFC région × niveau de développement, ACP (avec et sans le Luxembourg),
  classification ascendante hiérarchique sur les composantes principales.

## Contenu du dossier

| Fichier | Contenu |
|---|---|
| `dossier_AD_Bouscaud_KOLIE.pdf` | Rapport final |
| `code_AD_Bouscaud_Kolie.qmd` | Code Quarto |
| `base_pays.csv` | Base de données |

## Reproduire

Ouvrir `code_AD_Bouscaud_Kolie.qmd` dans RStudio avec `base_pays.csv` dans le même dossier,
puis le compiler (Render).

## Outils

R (FactoMineR, factoextra, Factoshiny, corrplot, vcd, psych, car, EnvStats, tidyverse), Quarto.
