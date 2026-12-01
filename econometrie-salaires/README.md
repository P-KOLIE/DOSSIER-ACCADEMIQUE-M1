# Inégalités et attentes salariales des étudiants

Projet d'**économétrie** (Master 1 ECAP, IAE Nantes), réalisé par **Saussereau Jameson et
Patrice Kolié**.

> **Question.** Les inégalités de genre et d'origine sociale se retrouvent-elles dans le
> salaire que les étudiants espèrent pour leur premier emploi ?

## Résultats principaux

- **L'origine sociale compte (H1 validée).** À secteur égal, un étudiant de classe populaire
  espère un salaire **6,3 % plus faible** qu'un étudiant de classe moyenne.
- **Le sexe n'a pas d'effet significatif (H2 non validée)** dans cet échantillon.
- **Le secteur visé pèse le plus.** Par rapport à la banque-finance-assurance, viser les RH,
  le public ou l'associatif réduit le salaire espéré d'environ 20 % ; parler une autre langue
  l'augmente de 6,6 %.
- Le salaire espéré médian est de **2 300 €** par mois (moyenne 2 585 €).

| Variable | Effet sur le salaire espéré | Seuil |
|---|---|---|
| Secteur RH, public ou associatif | −19,9 % | 0,1 % |
| Secteur : ne sait pas | −16,2 % | 0,1 % |
| Secteur commerce, distribution, marketing | −14,9 % | 0,1 % |
| Secteur conseil et audit | −9,4 % | 1 % |
| **Classe populaire** | **−6,3 %** | **5 %** |
| Autre secteur | −5,4 % | 10 % |
| Parle une autre langue | +6,6 % | 5 % |

Références : secteur banque-finance-assurance, classe moyenne. Modèle final : 178
observations, R² = 0,241, R² ajusté = 0,201, erreur moyenne d'environ 320 €.

## Données

| Base | Source | Contenu |
|---|---|---|
| `Econometrie (réponses).xlsx` | Questionnaire Google Forms auprès des étudiants de l'IAE Nantes | 196 réponses : salaire espéré, sexe, statut social, secteur visé, langues, stages, sources d'information sur les salaires, aide des parents, statut boursier |

## Méthode

- **Préparation** : regroupement des modalités peu représentées, traitement des valeurs
  aberrantes (test de Rosner).
- **Modèle** : MCO, sélection des variables par stepwise (AIC, méthode backward retenue),
  salaire en logarithme.
- **Validité** : normalité des résidus (Shapiro-Wilk, p = 0,27), forme fonctionnelle (RESET,
  p = 0,61), multicolinéarité (VIF < 2), homoscédasticité (Breusch-Pagan, p = 0,79), et
  stratégie par variables instrumentales prévue en cas d'endogénéité.

**Limites.** Échantillon d'environ 200 étudiants de l'IAE Nantes : les résultats portent sur
des étudiants en économie, gestion et finance, et sur des salaires espérés, pas obtenus.

## Contenu du dossier

| Fichier | Contenu |
|---|---|
| `Econometrie_Jameson_Patrice.pdf` | Rapport final |
| `Code Final (1).qmd` | Code Quarto |
| `Econometrie (réponses).xlsx` | Réponses au questionnaire |

## Reproduire

Ouvrir `Code Final (1).qmd` dans RStudio avec le fichier Excel dans le même dossier, puis le
compiler (Render).

## Outils

R (MASS, lmtest, car, leaps, EnvStats, outliers, modelsummary, tidyverse), Quarto.
