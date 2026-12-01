# examenPatrice : un package R d'outils statistiques

Projet du cours de **R avancé** (Master 1 ECAP, IAE Nantes), réalisé par **Patrice Kolié**.

> **Question.** Comment transformer des fonctions d'analyse en un package R propre,
> documenté et testé ?

## Résultat

Le package `examenPatrice` fournit trois fonctions, documentées et testées :

| Fonction | Rôle |
|---|---|
| `stats_var(data, variable)` | Statistiques descriptives d'une variable (moyenne, médiane, écart-type, min, max), par nom ou par position |
| `plot_quanti_quanti(data, x, y)` | Nuage de points ggplot2 entre deux variables quantitatives |
| `filtre_species(data, species_name)` | Filtre le jeu iris sur une espèce |

```r
library(examenPatrice)
data("iris")
stats_var(iris, "Sepal.Length")
plot_quanti_quanti(iris, "Petal.Length", "Petal.Width")
filtre_species(iris, "setosa")
```

## Méthode

- **Structure standard** : `DESCRIPTION`, `NAMESPACE`, licence MIT.
- **Documentation** roxygen2 (pages d'aide dans `man/`) et vignette d'utilisation.
- **Tests** testthat (édition 3) pour chaque fonction.
- **Site** du package avec pkgdown.

## Contenu du dossier

| Fichier ou dossier | Contenu |
|---|---|
| `R/mes_fonction.R` | Code des trois fonctions |
| `man/` | Documentation générée par roxygen2 |
| `tests/testthat/` | Tests unitaires |
| `vignettes/tutoriel_examen.Rmd` | Tutoriel d'utilisation |
| `data/`, `data-raw/DATASET.R` | Jeu de données iris et script de préparation |
| `_pkgdown.yml` | Configuration du site pkgdown |
| `fichier_quarto.qmd` | Document Quarto du projet |

## Installer et tester

```r
# depuis le dossier package-r
devtools::install()
devtools::test()
```

## Outils

R, R Shiny et Quarto sous RStudio (devtools, roxygen2, testthat, ggplot2, rlang, pkgdown).
