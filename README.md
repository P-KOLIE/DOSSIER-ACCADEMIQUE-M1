# DOSSIER-ACCADEMIQUE-M1

Projets réalisés par **Patrice Kolié** en Master 1 Économétrie et Statistique (ECAP),
IAE Nantes.

## En bref

- **13 dossiers**, un par projet.
- **8 projets d'économétrie et de statistique** : mémoire de recherche, économétrie
  linéaire, prévision, séries temporelles, analyse de données, données manquantes,
  variables latentes, finance empirique.
- **5 projets data et outils** : SQL, tableau de bord Python, tableau de bord Power BI,
  application R Shiny, package R.
- **5 projets individuels, 6 en groupe** (co-auteurs indiqués ci-dessous), 2 à préciser.
- **Chaque dossier a son propre `README.md`** : question, résultats, données, méthode,
  contenu du dossier et façon de reproduire l'analyse.
- Langages et logiciels : R, Python, SQL, Stata, Power BI, Quarto.

Ces projets sont aussi présentés, avec leurs graphiques, sur le portfolio :
https://portfolio-patrice-k.onrender.com

## Économétrie et statistique

| Dossier | Projet | Co-auteurs |
|---|---|---|
| [`Mémoire M1`](M%C3%A9moire%20M1) | Mémoire de recherche : que faisons-nous de nos vêtements usagés ? Enquête originale (147 répondants) et logit multinomial des choix jeter, donner, revendre | Individuel |
| [`Salaire - économetrie linéaire avancée`](Salaire%20-%20%C3%A9conometrie%20lin%C3%A9aire%20avanc%C3%A9e) | Inégalités et attentes salariales des étudiants : enquête auprès de 196 étudiants et régression sur le logarithme du salaire espéré | Saussereau Jameson |
| [`Prévision de la production industrielle`](Pr%C3%A9vision%20de%20la%20production%20industrielle) | Prévision de la production de gaz et d'électricité (2003-2022) : désaisonnalisation, 11 modèles comparés hors échantillon, tests de Diebold-Mariano | Diane Anato |
| [`Series temporelles univariées`](Series%20temporelles%20univari%C3%A9es) | Cinq travaux : ARMA, SARIMA, racine unitaire du PIB américain, volatilité réalisée du KOSPI 200 (modèle HAR) | Amélie Pires, Ikram Abouzayd, Diane Anato, Néné Gallé Ly, Ainara Martínez Pérez |
| [`Les inégalités - analyse`](Les%20in%C3%A9galit%C3%A9s%20-%20analyse) | Inégalités entre 167 pays : tests, AFC, ACP et classification | Jules Bouscaud |
| [`Biostatistique`](Biostatistique) | Données manquantes et imputation : six méthodes comparées aux vraies valeurs | Diane Anato |
| [`Variable latente`](Variable%20latente) | Classification de phonèmes : ACP, k-means, AFD et PLS-DA (8,2 % d'erreur en test) | Jules Bouscaud |
| [`portefeuille-fama-french`](portefeuille-fama-french) | Industries Livres et Restauration (1963-2025) : CAPM, Fama-French à 3 et 5 facteurs, bêtas glissants et test de Chow | Individuel |

## Data et outils

| Dossier | Projet | Co-auteurs |
|---|---|---|
| [`SQL`](SQL) | Recueil de 109 exercices SQL corrigés : SQL standard et analyse de la Formule 1 sur Google BigQuery | Individuel |
| [`création d'un Dashbord sur python`](cr%C3%A9ation%20d%27un%20Dashbord%20sur%20python) | Tableau de bord des ventes d'un supermarché (Dash, Plotly) avec filtres par ville et par sexe | Individuel |
| [`création de dashboard sur Power Bi`](cr%C3%A9ation%20de%20dashboard%20sur%20Power%20Bi) | Tableau de bord des ventes Contoso : quatre pages, modèle en étoile, mesures DAX, comparaison à N-1 | Individuel |
| [`création d'une app sur R shiny`](cr%C3%A9ation%20d%27une%20app%20sur%20R%20shiny) | Application de pronostics football entre amis : comptes, paris, portefeuille, base SQLite, carte | À préciser |
| [`création de package sous R`](cr%C3%A9ation%20de%20package%20sous%20R) | Package `examenPatrice` : trois fonctions documentées (roxygen2), testées (testthat), vignette et site pkgdown | À préciser |

## Structure type d'un dossier

1. **Rapport final (PDF)** : le rendu compilé, prêt à lire.
2. **Code source** (Quarto `.qmd`, notebook, script R, Python ou SQL) : tout le traitement,
   de l'import des données aux tableaux et graphiques.
3. **Données** : les fichiers utilisés par le code (CSV, Excel ou autre).
4. **`README.md`** : la fiche du projet.

## Outils et logiciels

R, R Shiny et Quarto sous RStudio (tidyverse, ggplot2, forecast, urca, FactoMineR, mlogit),
Python (pandas, NumPy, Matplotlib, Dash, Plotly), SQL (Google BigQuery), Stata, Power BI.
