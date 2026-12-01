# Prévision de la production de gaz et d'électricité

Projet de **prévision** (Master 1 ECAP, IAE Nantes), réalisé par **Diane Anato et
Patrice Kolié**.

> **Question.** Quel modèle prévoit le mieux la production mensuelle de gaz et
> d'électricité aux États-Unis ?

## Résultats principaux

- **Le lissage exponentiel ETS gagne.** Sur l'année de test 2022, il obtient la plus faible
  erreur (MSE 4,999) et le meilleur R² hors échantillon (**0,597**), devant SARIMA (0,477)
  et STL (0,449).
- **Plus complexe ne veut pas dire meilleur.** TBATS, SSARIMA et ADAM ETS + ARIMA font moins
  bien, les deux derniers moins bien que la saisonnalité naïve (R² négatif).
- **Tous les modèles retenus battent un AR(1)** selon le test de Diebold-Mariano.

| Modèle | MSE | R² hors échantillon |
|---|---|---|
| **ETS** | **4,999** | **0,597** |
| SARIMA | 6,490 | 0,477 |
| STL | 6,835 | 0,449 |
| Holt-Winters | 7,133 | 0,425 |
| Modèle structurel (STS) | 7,470 | 0,398 |
| X13 | 7,512 | 0,394 |
| ADAM ETS | 7,719 | 0,378 |
| TBATS | 9,902 | 0,202 |
| Saisonnalité naïve | 12,402 | 0,000 |
| SSARIMA | 19,867 | −0,602 |
| ADAM ETS + ARIMA | 29,452 | −1,375 |

## Données

| Base | Source | Contenu |
|---|---|---|
| `IPG2211A2N (1).xlsx` | FRED (Federal Reserve Bank of St. Louis), série IPG2211A2N | Indice de production industrielle, gaz et électricité, mensuel, janvier 2003 à décembre 2022 (240 observations) |

## Méthode

- **Points atypiques** : détection et correction (changement temporaire en janvier 2006, valeurs
  atypiques en février 2017, janvier 2018 lors de la tempête « bomb cyclone » et décembre 2021).
- **Saisonnalité** : tests de saisonnalité, désaisonnalisation X13 (ARIMA(2,0,1)(0,1,1)₁₂) et STL.
- **Sélection** : critères AIC et AICc ; meilleur SARIMA : (2,0,1)(2,1,1)₁₂.
- **Évaluation** : estimation de janvier 2003 à décembre 2021, prévisions sur 2022, MSE,
  R² hors échantillon, somme cumulée des écarts d'erreur et test de Diebold-Mariano.

## Contenu du dossier

| Fichier | Contenu |
|---|---|
| `prévision_diane_patrice.pdf` | Rapport final |
| `diane_patrice.qmd` | Code Quarto : traitement, modèles et évaluation |
| `diane_patrice.zip` | Archive du projet |
| `IPG2211A2N (1).xlsx` | Base de données |

## Reproduire

Ouvrir `diane_patrice.qmd` dans RStudio avec le fichier Excel dans le même dossier, puis le
compiler (Render).

## Outils

R (forecast, smooth, tsoutliers, RJDemetra, seastests, TSA, tidyverse), Quarto.
