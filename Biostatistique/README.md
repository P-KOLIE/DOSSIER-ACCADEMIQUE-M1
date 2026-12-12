# Données manquantes et imputation

Projet de **biostatistiques** (Master 1 ECAP, IAE Nantes), réalisé par **Diane Anato et
Patrice Kolié**.

> **Question.** Comment repérer et combler des valeurs manquantes sans fausser l'analyse, et
> quelle méthode d'imputation reste la plus fidèle aux vraies valeurs ?

## Résultats principaux

- **Une expérience contrôlée.** Des valeurs manquantes ont été introduites dans une base
  complète (de 3,6 % à 9 % selon la variable), puis comblées : chaque méthode peut donc être
  comparée aux vraies valeurs.
- **Les tendances centrales résistent.** Moyennes et médianes restent stables après
  imputation : l'espérance de vie moyenne passe de 70,56 à 70,64 ans.
- **Les extrêmes, non.** Une imputation par régression sans contrainte produit des valeurs
  impossibles : une mortalité infantile de −4,3 ‰ et un revenu négatif, alors que les vraies
  valeurs minimales sont 2,6 ‰ et 609 $. Imputer doit respecter le domaine de chaque variable.
- **Sur le fond**, l'ACP montre que revenu, PIB par habitant, espérance de vie, mortalité
  infantile et fécondité évoluent ensemble : le développement est multidimensionnel, et les
  politiques les plus efficaces visent à la fois la croissance et l'accès aux soins.

| Variable | Part de valeurs manquantes |
|---|---|
| Inflation | 9,0 % |
| Espérance de vie | 8,4 % |
| PIB par habitant | 7,8 % |
| Balance commerciale | 7,2 % |
| Exportations | 6,6 % |
| Revenu | 6,0 % |
| Dépenses de santé | 5,4 % |
| Fécondité | 4,8 % |
| Importations | 4,2 % |
| Mortalité infantile | 3,6 % |

## Données

| Base | Source | Contenu |
|---|---|---|
| `bdd_projet.xlsx` | Indicateurs internationaux par pays | 167 pays, 10 indicateurs quantitatifs, région géographique (ONU M49) et niveau de développement (FMI, CNUCED) |

## Méthode

- **Diagnostic** des manques : résumé par variable et graphique UpSet des combinaisons (naniar).
- **Six méthodes d'imputation** : données externes, identité du solde commercial
  (exportations − importations), régression MCO, moyenne par niveau de développement, ACP
  itérative (missMDA) et imputation multiple (MICE).
- **Analyse** de la base complétée : statistiques descriptives, tests, corrélations et ACP.

## Contenu du dossier

| Fichier | Contenu |
|---|---|
| `BIOSTAT_DIANE_PATRICE.pdf` | Rapport final |
| `projet_bio_stats.qmd` | Code Quarto |
| `bdd_projet.xlsx` | Base de données |

## Reproduire

Ouvrir `projet_bio_stats.qmd` dans RStudio avec `bdd_projet.xlsx` dans le même dossier,
puis le compiler (Render).

## Outils

R (naniar, mice, missMDA, FactoMineR, factoextra, corrplot, tidyverse), Quarto.
