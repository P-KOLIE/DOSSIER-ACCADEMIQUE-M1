# SQL : recueil d'exercices corrigés et analyse de la Formule 1 sur BigQuery

Travaux de **SQL** (Master 1 ECAP, IAE Nantes), réalisés et corrigés individuellement par
**Patrice Kolié**.

> **Question.** Comment interroger une base relationnelle pour répondre à des questions
> concrètes, des requêtes simples jusqu'aux jointures avancées, agrégations et fonctions
> analytiques, en SQL standard comme sur Google BigQuery ?

## Ce que contient le recueil

- **109 questions, chacune suivie de sa requête**, dans un seul script commenté.
- **49 corrections signalées** : chaque erreur du brouillon d'origine (jointure inutile,
  colonne mal nommée, `HAVING` hérité de SAS, point-virgule mal placé…) est expliquée en
  commentaire, à côté de la requête corrigée.
- **Des variantes utiles laissées en commentaire** : sous-requête ou `NOT IN`, CTE (`WITH`)
  ou sous-requête dans le `FROM`, filtre exact ou tolérant (`LIKE`, expressions régulières).

| Partie | Thème | Questions |
|---|---|---|
| **A · SQL standard** | 10 bases d'exercices : compagnie aérienne, étudiants et notes, festival de musique, départements et employés, notes d'une promotion, projets logiciels, Tour de France 97, SAV électroménager, facturation, gestion des ventes | 69 |
| **B · Formule 1 sur BigQuery** | Série 1 : premiers pas (`SELECT`, `WHERE`, `JOIN`) · Série 2 : agrégations, dates et chaînes · Série 3 : jointures avancées, `UNION`, `HAVING` | 40 |

**Exemples de questions traitées en partie B** : quel circuit permet les plus grosses
pointes de vitesse, la vitesse maximale des Grands Prix a-t-elle évolué, quels pilotes ont
roulé pour au moins trois écuries, classement historique des constructeurs en points,
meilleure et pire position de chaque pilote.

## Données

| Base | Contenu |
|---|---|
| Partie A | Schémas relationnels décrits en tête de chaque exercice (tables, clés primaires et étrangères) |
| Partie B | Jeu de données Formule 1 sur Google BigQuery (dataset `bqd_dwh_formula1_ebd`) : `drivers`, `constructors`, `circuits`, `races`, `results`, `qualifying`, `status`, `pit_stops` |

## Notions mobilisées

- **Sélection et filtres** : `SELECT`, `DISTINCT`, `WHERE`, `LIKE`, `IN`, `BETWEEN`, tri.
- **Jointures** : internes, externes (`LEFT JOIN`), produit cartésien (`CROSS JOIN`).
- **Agrégation** : `GROUP BY`, `HAVING`, `COUNT(DISTINCT …)`, moyennes, extrema.
- **Sous-requêtes et CTE** : dans le `WHERE` et le `FROM`, `NOT IN`, `WITH`.
- **Ensembles** : `UNION`.
- **Dates et chaînes** : `EXTRACT`, `DATE_DIFF`, `FORMAT_DATE`, `SUBSTR`, `REGEXP_CONTAINS`.
- **Fonctions analytiques** : `ROW_NUMBER() OVER (…)`, `CASE WHEN`.
- **Tables de travail** : `CREATE OR REPLACE TABLE … AS SELECT` pour nettoyer puis réutiliser un résultat.

## Contenu du dossier

| Fichier | Contenu |
|---|---|
| `TP_sql_corrigés.sql` | Recueil complet : questions, requêtes corrigées, commentaires et variantes |

## Exécuter les requêtes

- **Partie A** : SQL standard, à lancer sur n'importe quel SGBD (PostgreSQL, MySQL, SQLite…)
  après création des tables décrites en tête de chaque exercice.
- **Partie B** : dans la console Google BigQuery, depuis le projet qui héberge le dataset
  Formule 1 (sinon préfixer les tables par le nom du projet).

## Outils

SQL, Google BigQuery.
