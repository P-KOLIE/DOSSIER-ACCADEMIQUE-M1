# Mémoire : que faisons-nous de nos vêtements usagés ?

Mémoire de recherche de **Master 1 ECAP** (IAE Nantes), réalisé individuellement par
**Patrice Kolié** sous la direction de **Muriel Travers**, à partir d'une enquête originale.

> **Question.** Quels sont les déterminants individuels, sociaux et contextuels qui expliquent les choix de fin de vie des vêtements chez les consommateurs entre **jeter**, **donner**, **revendre** et **réparer** ?

## Résultats principaux

- **Les attitudes et l'entourage poussent au don et à la revente.** Par rapport au fait de
  jeter, une attitude favorable (+2,135) et la pression de l'entourage (+1,495) augmentent la
  probabilité de donner ou de revendre ; un faible contrôle perçu la réduit (−1,620).
- **Les connaissances environnementales sont le premier moteur du don** (+6,889).
- **La revente a un profil marqué** : elle est surtout le fait des femmes (+4,858) et
  augmente avec l'âge (+0,330).
- **L'état du vêtement compte** : un vêtement abîmé est rarement donné, et la valeur perçue
  favorise le don (+2,466).
- Le **logit multinomial général** est retenu (R² = 0,665).

| Variable | Choix concerné | Coefficient |
|---|---|---|
| Connaissances environnementales | Donner | +6,889 |
| Femme | Revendre | +4,858 |
| Valeur perçue | Donner | +2,466 |
| Attitude | Donner / revendre | +2,135 |
| Norme sociale (entourage) | Donner / revendre | +1,495 |
| Âge | Revendre | +0,330 |
| Contrôle perçu | Donner / revendre | −1,620 |
| État très bon | Donner | −9,163 |
| État moyen ou mauvais | Donner | −9,875 |

Référence : jeter. Les recommandations qui en découlent sont détaillées dans le mémoire et
la note de synthèse.

## Données

| Base | Source | Contenu |
|---|---|---|
| `Formulaire de mémoire (réponses).xlsx` | Questionnaire en ligne (enquête originale) | Réponses brutes |
| `parfait_bdd.xlsx` | Base nettoyée | **147 répondants** : choix déclaré (jeter 20, donner 76, revendre 51), échelles d'attitude, de norme sociale et de contrôle perçu, profil socio-démographique, état et valeur perçue du vêtement |

## Méthode

- **Cadre théorique** : théorie du comportement planifié (attitude, normes sociales,
  contrôle perçu), complétée par les connaissances environnementales et les
  caractéristiques du vêtement.
- **Exploration** : statistiques descriptives et analyse des correspondances multiples (ACM).
- **Modélisation** : logit multinomial avec « jeter » en référence, test de
  l'indépendance des alternatives non pertinentes (IIA), comparaison avec un logit emboîté.

## Contenu du dossier

| Fichier ou dossier | Contenu |
|---|---|
| `mémoire_final.pdf` | Mémoire rédigé |
| `mémoire final.qmd` | Code Quarto : nettoyage, statistiques, ACM et modèles |
| `note_synthese.pdf` | Note de synthèse |
| `soutenance_memoire.pptx` | Support de soutenance |
| `Formulaire de mémoire (réponses).pdf` / `.xlsx` | Questionnaire et réponses brutes |
| `parfait_bdd.xlsx` | Base de données nettoyée |
| `source_pdf/` | Articles de la revue de littérature |

## Reproduire

Ouvrir `mémoire final.qmd` dans RStudio avec `parfait_bdd.xlsx` dans le même dossier, puis
le compiler (Render).

## Outils

R (tidyverse, FactoMineR, factoextra, mlogit, lmtest), Stata, Quarto, PowerPoint.
