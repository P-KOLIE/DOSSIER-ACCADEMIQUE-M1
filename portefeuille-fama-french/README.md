# Analyse de portefeuille avec le modèle Fama-French

Projet de **finance empirique** (Master 1 ECAP, IAE Nantes), réalisé individuellement par
**Patrice Kolié**.

> **Question.** Le CAPM et les modèles de Fama-French à 3 et 5 facteurs expliquent-ils les
> rendements des industries **Livres** (Books) et **Restauration** (Meals), et leurs
> expositions sont-elles stables dans le temps ?

## Résultats principaux

- **Deux industries un peu plus risquées que le marché** : bêta de 1,094 pour les livres et
  1,041 pour la restauration.
- **Le modèle à 5 facteurs explique mieux**, surtout la restauration (R² de 0,587 avec le
  CAPM à 0,671 avec FF5). Pour les livres, l'alpha du modèle à 5 facteurs est négatif et
  significatif (t = −2,87).
- **Les expositions ne sont pas stables.** Les bêtas estimés sur une fenêtre glissante de
  30 ans évoluent nettement, et le test de Chow détecte une rupture en mars 2000 : pour les
  deux industries avec FF3, pour la restauration seulement avec FF5.

| Modèle | R² Livres | R² Restauration |
|---|---|---|
| CAPM | 0,661 | 0,587 |
| Fama-French 3 facteurs | 0,695 | 0,603 |
| **Fama-French 5 facteurs** | **0,715** | **0,671** |

| Test de Chow (rupture en mars 2000) | Livres | Restauration |
|---|---|---|
| FF3 | rupture (F = 4,03) | rupture (F = 21,17) |
| FF5 | pas de rupture (F = 1,87, p = 0,084) | rupture (F = 8,56) |

## Données

| Base | Source | Contenu |
|---|---|---|
| `Portefeuilles_Industries_49.csv` | Kenneth French Data Library | Rendements mensuels des 49 portefeuilles industriels |
| `FamaFrench_5F.csv` | Kenneth French Data Library | Facteurs marché, taille (SMB), valeur (HML), rentabilité (RMW), investissement (CMA) et taux sans risque |

Période étudiée : juillet 1963 à octobre 2025 (748 mois).

## Méthode

- Rendements excédentaires, régressions MCO du CAPM, de FF3 et de FF5.
- Fenêtre glissante de 360 mois pour suivre l'évolution des bêtas.
- Test de Chow de rupture structurelle, au point de coupure de mars 2000.

## Contenu du dossier

| Fichier | Contenu |
|---|---|
| `Projet_Patrice_Kolie.ipynb` | Notebook : préparation, CAPM, FF3, FF5, fenêtres glissantes, tests de Chow |
| `Présentation des résultats.docx` | Présentation des résultats |
| `Portefeuilles_Industries_49.csv`, `FamaFrench_5F.csv` | Données |

## Reproduire

Ouvrir le notebook dans Jupyter avec les deux fichiers CSV dans le même dossier, puis
exécuter toutes les cellules.

## Outils

Python (pandas, NumPy, SciPy, Matplotlib), Jupyter.
