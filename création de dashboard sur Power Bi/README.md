# Tableau de bord Power BI des ventes Contoso

Projet de **Business Intelligence** (Master 1 ECAP, IAE Nantes), réalisé individuellement par
**Patrice Kolié**.

> **Question.** Comment suivre en un coup d'œil les ventes d'un distributeur : boutiques,
> produits, marges et évolution par rapport à l'année précédente ?

## Résultat

Un rapport Power BI de quatre pages, avec navigation par boutons et segments :

| Page | Ce qu'on y voit |
|---|---|
| **Accueil** | Menu de navigation vers les trois pages d'analyse |
| **Boutiques** | Nombre de boutiques par type et par pays, carte du réseau, top 3 des ventes par boutique, ventes par catégorie |
| **Produits** | Produits vendus et chiffre d'affaires, répartition par classe, top 3 des produits, arbre de décomposition par catégorie et sous-catégorie |
| **Ventes** | Chiffre d'affaires comparé à l'année précédente, marge, ventes par pays et par classe, tableau mensuel avec écart à N-1 |

Captures dans [`aperçu du projet/`](aperçu%20du%20projet) et aperçu en ligne :
https://portfolio-patrice-k.onrender.com/demos/powerbi

## Données

| Fichier | Contenu |
|---|---|
| `dataset/Sales/` | Ventes 2020 et 2021, six fichiers trimestriels (montants, quantités, coûts, remises, retours) |
| `dataset/Boutiques.csv` | 306 boutiques |
| `dataset/Produits.csv` | 1 689 produits |
| `dataset/Categorie Produits.csv`, `Sous Categories Produits.csv` | Hiérarchie des produits |
| `dataset/Geographie.csv` | Localisation des boutiques |

Données Contoso, un distributeur fictif fourni par Microsoft pour l'apprentissage.

## Méthode

- **Power Query** : import des CSV, typage, nettoyage et ajout des fichiers trimestriels.
- **Modèle en étoile** : table de faits Ventes, dimensions Boutiques, Produits, Catégories,
  Sous-catégories, Géographie et Dates.
- **DAX** : chiffre d'affaires, marge, chiffre d'affaires N-1 et écart, classements top 3.

## Contenu du dossier

| Fichier ou dossier | Contenu |
|---|---|
| `projet_pBI2.pbix` | Rapport Power BI |
| `dataset/` | Données sources |
| `aperçu du projet/` | Captures des quatre pages |

## Reproduire

Ouvrir `projet_pBI2.pbix` dans Power BI Desktop. Si les chemins ont changé, pointer les
sources (Transformer les données, Paramètres de la source de données) vers le dossier `dataset/`.

## Outils

Power BI Desktop, Power Query, DAX.
