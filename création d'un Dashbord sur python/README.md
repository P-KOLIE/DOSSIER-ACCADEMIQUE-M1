# Tableau de bord des ventes d'un supermarché

Projet de **programmation Python** (Master 1 ECAP, IAE Nantes), réalisé individuellement par
**Patrice Kolié**.

> **Question.** Comment permettre à un gérant d'explorer lui-même ses ventes par ville et par
> client, sans écrire de code ?

## Résultat

Une application web Dash qui recalcule ses indicateurs et ses graphiques selon la ville et le
sexe choisis :

- **Indicateurs** : note moyenne des clients et montant total des achats ;
- **Nombre d'achats** par ville et par sexe ;
- **Répartition** des ventes par catégorie de produits ;
- **Évolution hebdomadaire** du montant total.

Sur l'ensemble des données : 1 000 tickets, 6 lignes de produits, une note moyenne de
6,97 / 10. Démo en ligne : https://portfolio-patrice-k.onrender.com/demos/supermarche

## Données

| Base | Source | Contenu |
|---|---|---|
| `supermarket_sales.csv` | Jeu de données public « Supermarket sales » (Kaggle) | 1 000 ventes d'une chaîne de supermarchés à Yangon, Mandalay et Naypyitaw, janvier à mars 2019 : client, sexe, catégorie, paiement, montant, note |

## Méthode

- **pandas** : renommage des colonnes, conversion des dates, agrégations par ville, sexe,
  catégorie et semaine.
- **Plotly Express** : diagramme en barres, anneau et courbe.
- **Dash et Dash Bootstrap Components** : mise en page, listes déroulantes et callbacks qui
  relient les filtres aux indicateurs et aux graphiques.

## Contenu du dossier

| Fichier | Contenu |
|---|---|
| `app.py` | Application Dash |
| `supermarket_sales.csv` | Données |
| `requirements.txt` | Dépendances Python |

## Lancer l'application

```bash
pip install -r requirements.txt
python app.py
```

Puis ouvrir http://127.0.0.1:8050 dans le navigateur.

## Outils

Python (Dash, Plotly, pandas, Dash Bootstrap Components).
