# Application Shiny de pronostics football

Projet de **programmation R** (Master 1 ECAP, IAE Nantes). Co-auteurs : à préciser.

> **Question.** Comment construire une vraie application web en R, avec comptes, base de
> données et interactions entre utilisateurs ?

## Résultat

Une application Shiny de pronostics entre amis, d'environ 3 200 lignes de R :

| Partie | Fonctionnalités |
|---|---|
| **Compétitions** | Calendriers et résultats de la Ligue des champions 2025-2026 (barrages, journées, phases finales), de la Coupe du monde 2026 et de la CAN (poules, phases finales) |
| **Carte** | Carte du monde interactive (leaflet) |
| **Amis** | Demandes d'amis, invitations reçues, liste d'amis |
| **Paris** | Paris envoyés, reçus et acceptés, avec contrôle du solde avant chaque mise |
| **Portefeuille** | Solde et gains cumulés (argent fictif) |
| **Règles** | Règles du jeu et messages de prévention |

## Données

| Fichier | Contenu |
|---|---|
| `J1-Tableau 1.csv` à `J8-Tableau 1.csv`, `Barrages*.csv`, `Huitiemes*`, `Quarts*`, `Demi*`, `Finale*` | Matchs et résultats de la Ligue des champions 2025-2026 par phase |
| `Poule-Tableau 1.csv`, `Phase_de_groupes-Tableau 1.csv`, `Phases_finales-Tableau 1.csv`, `Finales-Tableau 1.csv` | Calendriers des phases de groupes et finales des compétitions internationales |
| `amis.csv` | Liste des joueurs |

Les comptes, amitiés, paris et soldes sont stockés dans une base SQLite (`app.sqlite`)
créée au premier lancement.

## Méthode

- **Interface** : bslib (navigation par onglets, cartes), tableaux interactifs DT.
- **Persistance** : base SQLite via DBI et RSQLite (tables utilisateurs, portefeuilles,
  demandes d'amis, amitiés, matchs, paris).
- **Carte** : leaflet, sf et rnaturalearth.
- **Logique** : réactivité Shiny, contrôle des soldes et des mises, import des calendriers CSV.

## Contenu du dossier

| Fichier | Contenu |
|---|---|
| `essai8.r` | Application Shiny complète (interface et serveur) |
| `*.csv` | Calendriers, résultats et liste des joueurs |

## Lancer l'application

Ouvrir `essai8.r` dans RStudio, installer les packages listés en tête du fichier, puis
cliquer sur « Run App » (les CSV doivent être dans le même dossier).

## Outils

R, R Shiny et Quarto sous RStudio (bslib, DT, DBI, RSQLite, leaflet, sf, rnaturalearth, tidyverse).
