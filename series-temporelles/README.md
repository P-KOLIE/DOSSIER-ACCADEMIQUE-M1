# Processus stochastiques et séries temporelles univariées

Série de travaux du cours de **séries temporelles univariées** (Master 1 ECAP, IAE Nantes),
réalisés avec plusieurs binômes et un projet individuel.

> **Question.** Comment reconnaître, modéliser et prévoir une série temporelle :
> stationnarité, saisonnalité, racine unitaire et volatilité ?

## Résultats principaux

- **Le PIB américain (1990-2023) a une racine unitaire** : ses chocs sont permanents
  (tests ADF et KPSS), et la conclusion tient avec ou sans la période Covid.
- **Tendance déterministe ou stochastique** : deux séries qui se ressemblent réagissent très
  différemment aux chocs, et régresser deux marches aléatoires indépendantes donne une
  relation fallacieuse.
- **La volatilité du KOSPI 200 est très prévisible** : le modèle HAR(1, 5, 22) explique
  **80,7 %** de la variance de la volatilité réalisée (en log). Hors échantillon, la
  volatilité médiane (MedRV) en niveau donne les meilleures prévisions (perte QLIKE), et
  l'écart avec la RV classique est net au test de Diebold-Mariano (statistique −33,8).

## Contenu du dossier

| Dossier | Travail | Données | Réalisé avec |
|---|---|---|---|
| `support1/` | TD1 · stationnarité, simulations et autocorrélogrammes des ARMA | Simulations | Amélie Pires, Ikram Abouzayd |
| `support2/` | TP2 · modélisation du prix du pétrole Brent | `BrentSpot.xls` | Diane Anato |
| `support3/` | TD3 · consommation de gaz en France par SARIMA (simulation, estimation, diagnostics) | `gas_consumption_France-2008-2024.csv`, `trafmensu.rda` | Ainara Martínez Pérez |
| `support4/` | TD4 · chocs AR(1), tendance déterministe ou stochastique, régression fallacieuse, loi de Dickey-Fuller, racine unitaire du PIB américain | `GDP-US-1990-2023.RData` | Néné Gallé Ly |
| `support5/` | Projet individuel · rendements du blé (ARMA) et volatilité réalisée du KOSPI 200 (HAR) | `wheat_support5_STU.xlsx`, `Kospi_STU.xls` | Individuel |

Chaque dossier contient le code Quarto (`.qmd`), le rendu (PDF ou HTML) et les données.

## Méthode

- **ARMA / SARIMA** : identification par ACF et PACF, estimation, tests sur les résidus
  (Ljung-Box, normalité, hétéroscédasticité), prévision.
- **Racine unitaire** : simulation de la loi de Dickey-Fuller, tests ADF et KPSS, choix de
  la spécification (constante, tendance).
- **Volatilité réalisée** : RV et MedRV quotidiennes, modèle HAR(1, 5, 22) en niveau et en
  log, prévisions hors échantillon comparées par QLIKE et test de Diebold-Mariano.

## Reproduire

Dans chaque dossier, ouvrir le fichier `.qmd` dans RStudio avec les données du même dossier,
puis le compiler (Render).

## Outils

R (forecast, urca, tseries, FinTS, TSA, lmtest, tidyverse), Quarto.
