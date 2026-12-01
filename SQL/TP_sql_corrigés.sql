/* =============================================================================
   RECUEIL D'EXERCICES SQL : QUESTIONS ET RÉPONSES CORRIGÉES
   -----------------------------------------------------------------------------
   Auteur   : PAko
   Contenu  : PARTIE A  exercices écrits (SQL standard)
                  Exo 1  Compagnie aérienne (pilotes, avions, vols)
                  Exo 2  Étudiants et notes
                  Exo 3  Festival de musique
                  Exo 4  Départements et employés
                  Exo 5  Notes annuelles d'une promotion
                  Exo 6  Gestion de projets logiciels
                  Exo 10 Tour de France 97
                  Exo 11 SAV électroménager
                  Exo 12 Facturation
                  Exo 13 Gestion des ventes
              PARTIE B  Formula 1 sur Google BigQuery
                  Série 1  Premiers pas (SELECT, WHERE, JOIN)
                  Série 2  Agrégations, dates et chaînes
                  Série 3  Jointures avancées, UNION, HAVING

   Convention : chaque requête est précédée de sa question.
                Les lignes « -- Correction : » signalent ce qui a été corrigé
                ou complété par rapport au brouillon d'origine.
                Les variantes utiles sont laissées en commentaire.
   ============================================================================= */



/* #############################################################################
   PARTIE A : EXERCICES ÉCRITS
   ############################################################################# */


/* =============================================================================
   EXO 1 : COMPAGNIE AÉRIENNE
   -----------------------------------------------------------------------------
   PILOTE (numpil, nompil, ville, salaire)
   AVION  (numav, nomav, capacite, ville)
   VOL    (numvol, #numpil, #numav, ville_dep, ville_arr, h_dep, h_arr)
   (# = clé étrangère)
   ============================================================================= */

-- Q1. La liste des avions dont la capacité est supérieure à 350 passagers
SELECT *
FROM AVION
WHERE capacite > 350;

-- Q2. Les numéros et noms des avions localisés à Marrakech
SELECT numav, nomav
FROM AVION
WHERE ville = 'Marrakech';

-- Q3. Les numéros des pilotes en service et les villes de départ de leurs vols
-- Correction : la jointure avec PILOTE est inutile (numpil est déjà dans VOL)
--              et la colonne était mal tapée (numplil).
SELECT DISTINCT numpil, ville_dep
FROM VOL;

-- Q4. Toutes les informations sur les pilotes de la compagnie
-- Correction : nom de table (PITOTE -> PILOTE).
SELECT *
FROM PILOTE;

-- Q5. Les noms des pilotes domiciliés à Meknès dont le salaire est supérieur à 2000 DH
-- Correction : on affiche nompil (pas numpil), seuil 2000 (pas 20000),
--              et UPPER(ville) ne pouvait pas être égal à 'Meknès' (minuscules).
SELECT nompil
FROM PILOTE
WHERE ville = 'Meknès'
  AND salaire > 2000;

-- Q6. Les avions (numéros et noms) localisés à Marrakech ou dont la capacité est inférieure à 350 passagers
SELECT numav, nomav
FROM AVION
WHERE ville = 'Marrakech'
   OR capacite < 350;

-- Q7. Les numéros des pilotes qui ne sont pas en service
-- Correction : colonne qualifiée (p.numpil) pour lever l'ambiguïté.
SELECT p.numpil
FROM PILOTE AS p
    LEFT JOIN VOL AS v ON p.numpil = v.numpil
WHERE v.numvol IS NULL;
-- Variante : SELECT numpil FROM PILOTE WHERE numpil NOT IN (SELECT numpil FROM VOL);

-- Q8. Les numéros des vols effectués au départ de Marrakech par des pilotes de Meknès
-- Correction : condition de jointure (pnumpil -> p.numpil), colonne ville qualifiée.
SELECT v.numvol
FROM VOL AS v
    INNER JOIN PILOTE AS p ON p.numpil = v.numpil
WHERE p.ville = 'Meknès'
  AND v.ville_dep = 'Marrakech';

-- Q9. Les vols effectués par un avion qui n'est pas localisé à Marrakech
SELECT v.*
FROM VOL AS v
    INNER JOIN AVION AS a ON v.numav = a.numav
WHERE a.ville <> 'Marrakech';

-- Q10. Les destinations au départ de Guelmim, autres que Ouarzazate
SELECT DISTINCT ville_arr
FROM VOL
WHERE ville_dep = 'Guelmim'
  AND ville_arr <> 'Ouarzazate';



/* =============================================================================
   EXO 2 : ÉTUDIANTS ET NOTES
   -----------------------------------------------------------------------------
   ETUDIANTS (numero_carte_etudiante, nom, prenom, date_naissance, section)
   MATIERE   (code_matiere, nom_matiere, coefficient)
   NOTE      (#numero_carte_etudiante, #code_matiere, note_examen)
   ============================================================================= */

-- Q1. La liste de tous les étudiants
-- Correction : le point-virgule était placé avant le ORDER BY.
SELECT *
FROM ETUDIANTS
ORDER BY numero_carte_etudiante;

-- Q2. Le nom et le coefficient des matières
SELECT nom_matiere, coefficient
FROM MATIERE
ORDER BY nom_matiere;

-- Q3. Les numéros de carte des étudiants dont la moyenne est entre 7 et 12
-- Correction : « HAVING calculated » est propre à SAS ; en SQL on répète l'agrégat.
SELECT numero_carte_etudiante, AVG(note_examen) AS moyenne
FROM NOTE
GROUP BY numero_carte_etudiante
HAVING AVG(note_examen) BETWEEN 7 AND 12;

-- Q4. La liste des étudiants dont le nom commence par « ben »
-- Correction : FORM -> FROM.
SELECT *
FROM ETUDIANTS
WHERE UPPER(nom) LIKE 'BEN%';
-- Variante : WHERE LOWER(SUBSTR(nom, 1, 3)) = 'ben'

-- Q5. Le nombre d'étudiants qui suivent la matière « 12518 »
-- DISTINCT évite de compter deux fois un étudiant ayant plusieurs notes.
SELECT COUNT(DISTINCT numero_carte_etudiante) AS nb_etudiants
FROM NOTE
WHERE code_matiere = '12518';

-- Q6. La somme des coefficients des matières
-- Correction : coefficiet -> coefficient.
SELECT SUM(coefficient) AS somme_coefficients
FROM MATIERE;

-- Q7. Le nom des étudiants qui ont une note d'examen > 10
SELECT DISTINCT e.nom
FROM ETUDIANTS AS e
    INNER JOIN NOTE AS n ON n.numero_carte_etudiante = e.numero_carte_etudiante
WHERE n.note_examen > 10;

-- Q8. Le nom et le coefficient des matières étudiées par l'étudiant « 01234568 »
-- Correction : alias homogène (M -> m).
SELECT m.nom_matiere, m.coefficient
FROM MATIERE AS m
    INNER JOIN NOTE AS n ON m.code_matiere = n.code_matiere
WHERE n.numero_carte_etudiante = '01234568';

/* Mémo : expressions régulières (REGEXP_CONTAINS en BigQuery, REGEXP_LIKE ailleurs)
   Email       : [a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}
   Téléphone FR: 0[1-9](?:[ .-]?\d{2}){4}
   Correction : le motif téléphone d'origine « \d{2}{4} » était invalide ;
                il faut grouper (?:[ .-]?\d{2}) puis le répéter {4} fois.      */



/* =============================================================================
   EXO 3 : FESTIVAL DE MUSIQUE
   -----------------------------------------------------------------------------
   Une représentation accueille un ou plusieurs musiciens ;
   un musicien ne participe qu'à une seule représentation.
   REPRESENTATION (num_rep, titre_rep, lieu)
   MUSICIEN       (num_mus, nom, #num_rep)
   PROGRAMMER     (date, #num_rep, tarif)
   ============================================================================= */

-- Q1. La liste des titres des représentations
SELECT titre_rep
FROM REPRESENTATION;

-- Q2. La liste des titres des représentations ayant lieu au « théâtre Allissa »
-- Correction : le lieu complet est « theatre allissa », pas « allissa ».
SELECT titre_rep
FROM REPRESENTATION
WHERE lieu = 'theatre allissa';
-- Variante plus tolérante : WHERE LOWER(lieu) LIKE '%allissa%'

-- Q3. Le nombre de musiciens qui participent à la représentation n°20
-- Complété : le brouillon contenait quatre SELECT inachevés.
SELECT COUNT(*) AS nb_musiciens
FROM MUSICIEN
WHERE num_rep = 20;

-- Q4. La liste des noms des musiciens et les titres des représentations auxquelles ils participent
SELECT m.nom, r.titre_rep
FROM MUSICIEN AS m
    INNER JOIN REPRESENTATION AS r ON r.num_rep = m.num_rep;

-- Q5. La liste des titres des représentations, les lieux et les tarifs du 25/07/2008
-- Correction : p.num -> p.num_rep, p.data -> p.date, date au format ISO.
SELECT r.titre_rep, r.lieu, p.tarif
FROM REPRESENTATION AS r
    INNER JOIN PROGRAMMER AS p ON r.num_rep = p.num_rep
WHERE p.date = DATE '2008-07-25';

-- Q6. Les représentations et leur date dont le tarif ne dépasse pas 20 €
-- Correction : nom de table (REPRESE -> REPRESENTATION).
SELECT p.num_rep, r.titre_rep, p.date
FROM PROGRAMMER AS p
    INNER JOIN REPRESENTATION AS r ON p.num_rep = r.num_rep
WHERE p.tarif <= 20;



/* =============================================================================
   EXO 4 : DÉPARTEMENTS ET EMPLOYÉS
   -----------------------------------------------------------------------------
   DEPARTEMENTS (dno, dnom, dir, ville)
   EMPLOYES     (eno, enom, prof, dateemb, sal, comm, #dno)
   ============================================================================= */

-- Q1. La liste des employés ayant une commission
SELECT *
FROM EMPLOYES
WHERE comm IS NOT NULL
  AND comm > 0;

-- Q2. Les noms, emplois et salaires des employés par ordre alphabétique et par salaire décroissant
SELECT enom, prof, sal
FROM EMPLOYES
ORDER BY enom ASC, sal DESC;

-- Q3. Le salaire moyen des employés
SELECT AVG(sal) AS salaire_moyen
FROM EMPLOYES;

-- Q4. Le salaire moyen du département Production
SELECT d.dnom, AVG(e.sal) AS salaire_moyen
FROM DEPARTEMENTS AS d
    INNER JOIN EMPLOYES AS e ON d.dno = e.dno
WHERE d.dnom = 'Production'
GROUP BY d.dnom;

-- Q5. Les numéros de département et leur salaire maximum
-- Correction : d.nom n'existe pas et n'était pas dans le GROUP BY ;
--              la jointure n'est pas nécessaire (dno est dans EMPLOYES).
SELECT dno, MAX(sal) AS salaire_maximum
FROM EMPLOYES
GROUP BY dno;

-- Q6. Les différentes professions et leur salaire moyen
-- Complété : le brouillon filtrait sur un alias inexistant.
SELECT prof, AVG(sal) AS salaire_moyen_prof
FROM EMPLOYES
GROUP BY prof;

-- Q7. Le salaire moyen par profession le plus bas
-- Solution retenue : sous-requête dans le FROM.
SELECT MIN(salaire_moyen_prof) AS plus_bas_salaire_moyen
FROM (
    SELECT prof, AVG(sal) AS salaire_moyen_prof
    FROM EMPLOYES
    GROUP BY prof
) AS moyennes;

/* Variante avec CTE (WITH), qui affiche aussi la profession :
WITH moyennes AS (
    SELECT prof, AVG(sal) AS salaire_moyen_prof
    FROM EMPLOYES
    GROUP BY prof
)
SELECT prof, salaire_moyen_prof
FROM moyennes
ORDER BY salaire_moyen_prof ASC
LIMIT 1;
-- Correction : la CTE du brouillon redéfinissait EMPLOYES à partir d'une
--              table ENTREPRISES hors sujet, et lisait une CTE mal nommée.  */



/* =============================================================================
   EXO 5 : NOTES ANNUELLES D'UNE PROMOTION
   -----------------------------------------------------------------------------
   ETUDIANT (netudiant, nom, prenom)
   MATIERE  (codemat, libellemat, coeffmat)
   EVALUER  (#netudiant, #codemat, date, note)
   ============================================================================= */

-- Q1. Le nombre total d'étudiants
SELECT COUNT(*) AS nb_etudiants
FROM ETUDIANT;

-- Q2. Parmi l'ensemble des notes, la note la plus haute et la note la plus basse
SELECT MAX(note) AS note_max, MIN(note) AS note_min
FROM EVALUER;

-- Q3. Les moyennes de chaque étudiant dans chacune des matières
-- Correction : toutes les colonnes non agrégées vont dans le GROUP BY,
--              et la moyenne reçoit un alias (utilisé aux questions suivantes).
CREATE OR REPLACE TABLE QUESTION3 AS
SELECT et.netudiant, et.nom, et.prenom,
       m.codemat, m.libellemat,
       AVG(ev.note) AS moyenne
FROM ETUDIANT AS et
    INNER JOIN EVALUER AS ev ON et.netudiant = ev.netudiant
    INNER JOIN MATIERE AS m  ON m.codemat    = ev.codemat
GROUP BY et.netudiant, et.nom, et.prenom, m.codemat, m.libellemat;
-- QUESTION3 (#netudiant, nom, prenom, #codemat, libellemat, moyenne)

-- Q4. À partir de QUESTION3, les moyennes par matière
SELECT codemat, libellemat, AVG(moyenne) AS moyenne_matiere
FROM QUESTION3
GROUP BY codemat, libellemat;

-- Q5. À partir de QUESTION3, la moyenne générale de chaque étudiant
-- Correction : netudiant est conservé (deux étudiants peuvent avoir le même nom).
CREATE OR REPLACE TABLE QUESTION5 AS
SELECT netudiant, nom, prenom, AVG(moyenne) AS moyenne_generale
FROM QUESTION3
GROUP BY netudiant, nom, prenom;
-- QUESTION5 (#netudiant, nom, prenom, moyenne_generale)

-- Q6. À partir de QUESTION5, la moyenne générale de la promotion
CREATE OR REPLACE TABLE QUESTION6 AS
SELECT AVG(moyenne_generale) AS moyenne_promo
FROM QUESTION5;
-- QUESTION6 (moyenne_promo)

-- Q7. Les étudiants dont la moyenne générale est >= à la moyenne de la promotion (2 façons)
-- Façon 1 : en lisant la table QUESTION6
SELECT nom, prenom, moyenne_generale
FROM QUESTION5
WHERE moyenne_generale >= (SELECT moyenne_promo FROM QUESTION6);

-- Façon 2 : en recalculant la moyenne de la promotion dans une sous-requête
SELECT nom, prenom, moyenne_generale
FROM QUESTION5
WHERE moyenne_generale >= (SELECT AVG(moyenne_generale) FROM QUESTION5);



/* =============================================================================
   EXO 6 : GESTION DE PROJETS LOGICIELS
   -----------------------------------------------------------------------------
   DEVELOPPEUR (numdev, nomdev, adrdev, emaildev, teldev)
   PROJET      (numproj, titreproj, datedeb, datefin)
   LOGICIEL    (codlog, nomlog, prixlog, #numproj)
   REALISATION (#numproj, #numdev)
   ============================================================================= */

-- Q1. Les noms et prix des logiciels du projet « gestion de stock », triés par prix décroissant
-- Correction : OEDER -> ORDER.
SELECT l.nomlog, l.prixlog
FROM LOGICIEL AS l
    INNER JOIN PROJET AS p ON l.numproj = p.numproj
WHERE p.titreproj = 'gestion de stock'
ORDER BY l.prixlog DESC;

-- Q2. Le total des prix des logiciels du projet n°10, colonne intitulée « coût total du projet »
SELECT SUM(prixlog) AS "coût total du projet"
FROM LOGICIEL
WHERE numproj = 10;
-- En BigQuery, un alias avec espaces s'écrit entre backticks : AS `cout total du projet`

-- Q3. Le nombre de développeurs ayant participé au projet « gestion de stock »
-- Correction : REALIATION -> REALISATION, « titre proj » -> titreproj,
--              « gestion de sctock » -> « gestion de stock », DISTINCT ajouté.
SELECT COUNT(DISTINCT r.numdev) AS nb_developpeurs
FROM REALISATION AS r
    INNER JOIN PROJET AS p ON r.numproj = p.numproj
WHERE p.titreproj = 'gestion de stock';

-- Q4. Les projets qui ont plus de 5 logiciels
-- Correction : colonnes qualifiées ; on compte les codes logiciel (clé) plutôt que les noms.
SELECT p.numproj, p.titreproj, COUNT(l.codlog) AS nb_logiciels
FROM PROJET AS p
    INNER JOIN LOGICIEL AS l ON l.numproj = p.numproj
GROUP BY p.numproj, p.titreproj
HAVING COUNT(l.codlog) > 5;

-- Q5. Les numéros et noms des développeurs qui ont participé à tous les projets (division relationnelle)
-- Correction : alias d manquant, numbev -> numdev ; le total vient de PROJET
--              (un projet sans développeur doit compter).
SELECT d.numdev, d.nomdev
FROM DEVELOPPEUR AS d
    INNER JOIN REALISATION AS r ON d.numdev = r.numdev
GROUP BY d.numdev, d.nomdev
HAVING COUNT(DISTINCT r.numproj) = (SELECT COUNT(*) FROM PROJET);



/* =============================================================================
   EXO 10 : TOUR DE FRANCE 97
   -----------------------------------------------------------------------------
   EQUIPE      (codeequipe, nomequipe, directeursportif)
   COUREUR     (numerocoureur, nomcoureur, #codeequipe, #codepays)
   PAYS        (codepays, nompays)
   TYPE_ETAPE  (codetype, libelletype)
   ETAPE       (numeroetape, dateetape, villedep, villearr, nbkm, #codetype)
   PARTICIPER  (#numerocoureur, #numeroetape, tempsrealise)
   BONUS       (#numeroetape, #numerocoureur, km, rang, nbsecondes)
   ============================================================================= */

-- Q1. La composition de l'équipe Festina (numéro, nom et pays des coureurs)
-- Correction : filtre Festina manquant, codeeqiuipe/nomcoueur mal tapés,
--              codepays se trouve dans COUREUR (pas dans EQUIPE).
SELECT c.numerocoureur, c.nomcoureur, p.nompays
FROM EQUIPE AS e
    INNER JOIN COUREUR AS c ON e.codeequipe = c.codeequipe
    INNER JOIN PAYS    AS p ON p.codepays   = c.codepays
WHERE e.nomequipe = 'Festina';

-- Q2. Le nombre de kilomètres total du Tour de France 97
SELECT SUM(nbkm) AS total_km
FROM ETAPE;

-- Q3. Le nombre de kilomètres total des étapes de type « Haute Montagne »
SELECT SUM(e.nbkm) AS total_km_haute_montagne
FROM ETAPE AS e
    INNER JOIN TYPE_ETAPE AS t ON e.codetype = t.codetype
WHERE t.libelletype = 'Haute Montagne';

-- Q4. Les noms des coureurs qui n'ont pas obtenu de bonifications
-- Correction : « nom voureur » -> c.nomcoureur.
-- LEFT JOIN + IS NULL : on garde les coureurs sans correspondance dans BONUS.
SELECT c.nomcoureur
FROM COUREUR AS c
    LEFT JOIN BONUS AS b ON c.numerocoureur = b.numerocoureur
WHERE b.numerocoureur IS NULL;

-- Q5. Les noms des coureurs qui ont participé à toutes les étapes
-- HAVING filtre les groupes ; la sous-requête donne le nombre total d'étapes.
SELECT c.numerocoureur, c.nomcoureur
FROM COUREUR AS c
    INNER JOIN PARTICIPER AS p ON c.numerocoureur = p.numerocoureur
GROUP BY c.numerocoureur, c.nomcoureur
HAVING COUNT(DISTINCT p.numeroetape) = (SELECT COUNT(*) FROM ETAPE);

-- Q6. Le classement général (nom, code équipe, code pays, temps) à l'issue des 13 premières étapes
--     (les bonifications sont déjà intégrées dans les temps réalisés)
-- Correction : PATRICIPER -> PARTICIPER, coideequipe -> codeequipe.
SELECT c.nomcoureur, c.codeequipe, c.codepays, SUM(p.tempsrealise) AS temps_total
FROM COUREUR AS c
    INNER JOIN PARTICIPER AS p ON c.numerocoureur = p.numerocoureur
WHERE p.numeroetape <= 13
GROUP BY c.numerocoureur, c.nomcoureur, c.codeequipe, c.codepays
ORDER BY temps_total ASC;

-- Q7. Le classement par équipe à l'issue des 13 premières étapes (nom et temps des équipes)
-- Complété : filtre sur les 13 étapes, GROUP BY et ORDER BY manquants ;
--            numeroquipe -> nomequipe.
SELECT e.nomequipe, SUM(p.tempsrealise) AS temps_equipe
FROM EQUIPE AS e
    INNER JOIN COUREUR    AS c ON e.codeequipe    = c.codeequipe
    INNER JOIN PARTICIPER AS p ON c.numerocoureur = p.numerocoureur
WHERE p.numeroetape <= 13
GROUP BY e.codeequipe, e.nomequipe
ORDER BY temps_equipe ASC;



/* =============================================================================
   EXO 11 : SAV ÉLECTROMÉNAGER
   -----------------------------------------------------------------------------
   CLIENT       (codecl, nomcl, prenomcl, adresse, cp, ville)
   PRODUIT      (reference, designation, prix)
   TECHNICIENS  (codetec, nomtec, prenomtec, tauxhoraire)
   INTERVENTION (numero, date, raison, #codecl, #reference, #codetec)
   (le sujet écrit « nomci » : coquille pour nomcl)
   ============================================================================= */

-- Q1. La liste des références et désignations, classées du moins cher au plus cher
-- Correction : « r* » -> reference, designation.
SELECT reference, designation
FROM PRODUIT
ORDER BY prix ASC;

-- Q2. Le nombre d'interventions du technicien n°2381
SELECT COUNT(*) AS nb_interventions
FROM INTERVENTION
WHERE codetec = 2381;

-- Q3. La liste des clients ayant demandé une intervention pour un produit de plus de 300 €
-- Correction : un seul GROUP BY ; ici un DISTINCT suffit.
SELECT DISTINCT c.codecl, c.nomcl, c.prenomcl
FROM CLIENT AS c
    INNER JOIN INTERVENTION AS i ON i.codecl    = c.codecl
    INNER JOIN PRODUIT      AS p ON i.reference = p.reference
WHERE p.prix > 300;

-- Q4. Les interventions du technicien « Mestiri Mohamed » entre le 1er et le 31 août 2009
-- Correction : JOOIN -> JOIN, « MESTRI » -> « MESTIRI », « MOHAMMED » -> « MOHAMED ».
SELECT i.numero, i.date, i.raison
FROM INTERVENTION AS i
    INNER JOIN TECHNICIENS AS t ON t.codetec = i.codetec
WHERE UPPER(t.nomtec)    = 'MESTIRI'
  AND UPPER(t.prenomtec) = 'MOHAMED'
  AND i.date BETWEEN DATE '2009-08-01' AND DATE '2009-08-31';

-- Q5. Mettre à jour le prix du produit référencé 5480 (nouveau prix = 320 €)
-- Correction : la référence est 5480 (et non « 54BG »).
UPDATE PRODUIT
SET prix = 320
WHERE reference = 5480;

-- Q6. Ajouter le technicien n°3294 « El Abed Ridha », taux horaire 15 €
-- Correction : codec -> codetec, virgule manquante, nom/prénom mal orthographiés.
INSERT INTO TECHNICIENS (codetec, nomtec, prenomtec, tauxhoraire)
VALUES (3294, 'El Abed', 'Ridha', 15);



/* =============================================================================
   EXO 12 : FACTURATION
   -----------------------------------------------------------------------------
   CLIENT   (numcli, nomcli, prenomcli, adressecli, mailcli)
   PRODUIT  (numprod, designation, prix, qte_stock)
   VENDEUR  (idvendeur, nomvendeur, adresse_vend)
   COMMANDE (numcom, #numcli, #idvendeur, #numprod, date_com, qte_com)
   Contraintes : identifiants numériques ; nom, prénom, adresse obligatoires
   (clients et vendeurs) ; mail facultatif ; qte_stock vaut 0 par défaut.
   Correction : les noms « qte.stock », « date.com », « qte.com » (le point est
   interdit dans un nom de colonne) deviennent qte_stock, date_com, qte_com ;
   « mailcii » -> mailcli.
   ============================================================================= */

-- Q0 (bonus). Création des tables selon les contraintes de l'énoncé
CREATE TABLE CLIENT (
    numcli      INT          PRIMARY KEY,
    nomcli      VARCHAR(50)  NOT NULL,
    prenomcli   VARCHAR(50)  NOT NULL,
    adressecli  VARCHAR(150) NOT NULL,
    mailcli     VARCHAR(100)              -- facultatif
);

CREATE TABLE PRODUIT (
    numprod     INT           PRIMARY KEY,
    designation VARCHAR(100),
    prix        DECIMAL(10,2),
    qte_stock   INT           DEFAULT 0
);

CREATE TABLE VENDEUR (
    idvendeur    INT          PRIMARY KEY,
    nomvendeur   VARCHAR(50)  NOT NULL,
    adresse_vend VARCHAR(150) NOT NULL
);

CREATE TABLE COMMANDE (
    numcom     INT  PRIMARY KEY,
    numcli     INT  REFERENCES CLIENT(numcli),
    idvendeur  INT  REFERENCES VENDEUR(idvendeur),
    numprod    INT  REFERENCES PRODUIT(numprod),
    date_com   DATE,
    qte_com    INT
);

-- Q1. La liste des clients de Marrakech
-- Correction : UPPER(adressecli) ne peut pas valoir 'Marrakech' (casse) ;
--              la ville est contenue dans l'adresse, d'où le LIKE.
SELECT *
FROM CLIENT
WHERE UPPER(adressecli) LIKE '%MARRAKECH%';

-- Q2. La liste des produits (numprod, désignation, prix) du plus cher au moins cher
SELECT numprod, designation, prix
FROM PRODUIT
ORDER BY prix DESC;

-- Q3. Noms et adresses des vendeurs dont le nom commence par « M »
-- Correction : VE?DEUR -> VENDEUR.
SELECT nomvendeur, adresse_vend
FROM VENDEUR
WHERE nomvendeur LIKE 'M%';

-- Q4. Les commandes effectuées par le vendeur « Mohammed » entre le 1er et le 30 janvier 2020
-- Correction : alias c et mot-clé ON manquants, colonne de date, orthographe du prénom.
SELECT c.numcom, c.date_com, c.qte_com
FROM COMMANDE AS c
    INNER JOIN VENDEUR AS v ON c.idvendeur = v.idvendeur
WHERE v.nomvendeur = 'Mohammed'
  AND c.date_com BETWEEN DATE '2020-01-01' AND DATE '2020-01-30';

-- Q5. Le nombre de commandes contenant le produit n°365
-- Correction : pas de GROUP BY (il donnerait 1 par ligne) ; alias p inexistant.
SELECT COUNT(DISTINCT numcom) AS nb_commandes
FROM COMMANDE
WHERE numprod = 365;



/* =============================================================================
   EXO 13 : GESTION DES VENTES
   -----------------------------------------------------------------------------
   PRODUIT             (ref, designation, prixunitaire, dimension, #code_machine)
   VENTE               (ncom, #ref, qte, dateliv)
   COMMANDE            (ncom, datecmd, #codeclt, #code_salarie)
   PRODUIT_CONCURRENT  (ref, designation, prixunitaire, dimension, #code_machine, nom_concurrent)
   (le sujet répète « prixunitaire » deux fois dans PRODUIT_CONCURRENT : coquille)
   ============================================================================= */

-- Q1. Le chiffre d'affaires mensuel de l'année en cours
-- Correction : sSUM -> SUM ; l'année est calculée au lieu d'être codée en dur.
-- EXTRACT renvoie le mois sous forme numérique (1 à 12).
SELECT EXTRACT(MONTH FROM v.dateliv) AS mois,
       SUM(p.prixunitaire * v.qte)   AS chiffre_affaires
FROM PRODUIT AS p
    INNER JOIN VENTE AS v ON v.ref = p.ref
WHERE EXTRACT(YEAR FROM v.dateliv) = EXTRACT(YEAR FROM CURRENT_DATE)
GROUP BY EXTRACT(MONTH FROM v.dateliv)
ORDER BY mois;

-- Q2. Le taux de vente de chaque produit
--     (quantité vendue du produit / quantité totale vendue tous produits)
-- Complété : la jointure finale était inachevée ; SELEVCT -> SELECT.
WITH vente_produit AS (          -- numérateur : quantité vendue par produit
    SELECT ref, SUM(qte) AS qte_vendue
    FROM VENTE
    GROUP BY ref
),
vente_totale AS (                -- dénominateur : quantité totale
    SELECT SUM(qte) AS qte_totale
    FROM VENTE
)
SELECT vp.ref,
       vp.qte_vendue,
       vt.qte_totale,
       ROUND(100.0 * vp.qte_vendue / vt.qte_totale, 2) AS taux_vente_pct
FROM vente_produit AS vp
    CROSS JOIN vente_totale AS vt
ORDER BY taux_vente_pct DESC;
-- 100.0 force un calcul décimal (évite la division entière).

-- Q3. Le produit le plus vendu du mois en cours
-- Correction : mois et année calculés à partir de la date du jour.
SELECT p.ref, p.designation, SUM(v.qte) AS qte_vendue
FROM PRODUIT AS p
    INNER JOIN VENTE AS v ON p.ref = v.ref
WHERE EXTRACT(MONTH FROM v.dateliv) = EXTRACT(MONTH FROM CURRENT_DATE)
  AND EXTRACT(YEAR  FROM v.dateliv) = EXTRACT(YEAR  FROM CURRENT_DATE)
GROUP BY p.ref, p.designation
ORDER BY qte_vendue DESC
LIMIT 1;

-- Q4. Ajouter tous les produits du concurrent GleenAlu à la table PRODUIT
-- Complété : la réponse manquait. INSERT ... SELECT copie les lignes d'une table à l'autre.
INSERT INTO PRODUIT (ref, designation, prixunitaire, dimension, code_machine)
SELECT ref, designation, prixunitaire, dimension, code_machine
FROM PRODUIT_CONCURRENT
WHERE nom_concurrent = 'GleenAlu';



/* #############################################################################
   PARTIE B : FORMULA 1 SUR GOOGLE BIGQUERY
   -----------------------------------------------------------------------------
   Projet GCP : avisia-atelier-gcp-initiation
   Dataset    : bqd_dwh_formula1_ebd
   Tables     : drivers, constructors, circuits, races, results, qualifying,
                status, pit_stops
   Les tables sont écrites `bqd_dwh_formula1_ebd.<table>` : la requête doit être
   lancée dans le projet ci-dessus (sinon préfixer par le nom du projet).
   Les questions présentes dans les deux fichiers d'origine ont été fusionnées.
   ############################################################################# */


/* =============================================================================
   F1, SÉRIE 1 : PREMIERS PAS (SELECT, WHERE, JOIN)
   ============================================================================= */

-- Q1. Obtenir la liste des pilotes de F1
SELECT forename, surname
FROM `bqd_dwh_formula1_ebd.drivers`;

-- Q2. Obtenir la liste des nationalités des pilotes, sans doublons
SELECT DISTINCT nationality
FROM `bqd_dwh_formula1_ebd.drivers`
ORDER BY nationality;

-- Q3. Obtenir la liste des constructeurs automobiles
SELECT name AS nom_constructeur, nationality AS nationalite, url AS lien_wikipedia
FROM `bqd_dwh_formula1_ebd.constructors`;

-- Q4. Obtenir la liste des Grands Prix
SELECT raceId, year, round, date, name
FROM `bqd_dwh_formula1_ebd.races`;
-- Liste des noms uniquement : SELECT DISTINCT name FROM `bqd_dwh_formula1_ebd.races`;

-- Q5. Obtenir la liste distincte et triée des pays dans lesquels se déroulent ces Grands Prix
SELECT DISTINCT c.country
FROM `bqd_dwh_formula1_ebd.races` AS r
    INNER JOIN `bqd_dwh_formula1_ebd.circuits` AS c ON c.circuitId = r.circuitId
ORDER BY c.country;

-- Q6. Obtenir la liste des circuits en France, incluant Monaco
SELECT name, location, country
FROM `bqd_dwh_formula1_ebd.circuits`
WHERE country IN ('France', 'Monaco');

-- Q7. Obtenir la liste triée des courses de 2021 et leur ordre de passage
SELECT round, name
FROM `bqd_dwh_formula1_ebd.races`
WHERE year = 2021
ORDER BY round;

-- Q8. Qui sont les pilotes qui représentent la France ?
SELECT forename, surname
FROM `bqd_dwh_formula1_ebd.drivers`
WHERE nationality = 'French';

/* Autre lecture : les pilotes ayant couru pour une écurie française
SELECT DISTINCT d.forename, d.surname, c.name AS ecurie
FROM `bqd_dwh_formula1_ebd.drivers` AS d
    INNER JOIN `bqd_dwh_formula1_ebd.results`      AS r ON d.driverId      = r.driverId
    INNER JOIN `bqd_dwh_formula1_ebd.constructors` AS c ON c.constructorId = r.constructorId
WHERE c.nationality = 'French';                                                        */

-- Q9. Les pilotes ayant gagné un Grand Prix au XXIe siècle, et leur position sur la grille de départ
SELECT ra.year, ra.name AS grand_prix, d.forename, d.surname, r.grid AS position_depart
FROM `bqd_dwh_formula1_ebd.results` AS r
    INNER JOIN `bqd_dwh_formula1_ebd.drivers` AS d  ON r.driverId = d.driverId
    INNER JOIN `bqd_dwh_formula1_ebd.races`   AS ra ON ra.raceId  = r.raceId
WHERE r.positionOrder = 1
  AND ra.year >= 2001
ORDER BY ra.date;

-- Q10. Combien de points rapporte une course gagnée ?
-- Le barème a changé au fil des saisons : on regarde la répartition.
-- Correction : DISTINCT inutile avec GROUP BY.
SELECT points, COUNT(*) AS nb_victoires
FROM `bqd_dwh_formula1_ebd.results`
WHERE positionOrder = 1
GROUP BY points
ORDER BY points DESC;

-- Q11. Que pouvez-vous me dire sur Jean Alesi ?
-- a) Sa fiche
SELECT forename, surname, dob, nationality, url AS lien_wikipedia
FROM `bqd_dwh_formula1_ebd.drivers`
WHERE forename = 'Jean' AND surname = 'Alesi';

-- b) Sa carrière course par course
-- Correction : deux colonnes « name » sans alias ; « Loose » -> « Défaite ».
SELECT r.year, r.round, r.name AS grand_prix, c.name AS circuit, c.country,
       re.grid, re.positionOrder,
       CASE WHEN re.positionOrder = 1 THEN 'Victoire' ELSE 'Défaite' END AS resultat,
       re.points
FROM `bqd_dwh_formula1_ebd.drivers` AS d
    INNER JOIN `bqd_dwh_formula1_ebd.results`  AS re ON d.driverId  = re.driverId
    INNER JOIN `bqd_dwh_formula1_ebd.races`    AS r  ON r.raceId    = re.raceId
    INNER JOIN `bqd_dwh_formula1_ebd.circuits` AS c  ON c.circuitId = r.circuitId
WHERE d.forename = 'Jean' AND d.surname = 'Alesi'
ORDER BY r.year, r.round;

-- Q12. Comment obtenir une représentation géographique des circuits américains ?
-- ST_GEOGPOINT crée un point géographique : visualisable dans BigQuery Geo Viz / Looker Studio.
-- Correction : filtre sur les États-Unis ajouté.
SELECT name, location, country, ST_GEOGPOINT(lng, lat) AS position
FROM `bqd_dwh_formula1_ebd.circuits`
WHERE country = 'USA';

-- Q13. Qui sont les pilotes nés le même jour que vous (jour + mois) ?
SELECT forename, surname, nationality, dob
FROM `bqd_dwh_formula1_ebd.drivers`
WHERE EXTRACT(DAY   FROM dob) = 23     -- ← votre jour de naissance
  AND EXTRACT(MONTH FROM dob) = 3;     -- ← votre mois de naissance

-- Q14. Quels Grands Prix se sont déroulés la semaine de votre naissance (du lundi au dimanche) ?
-- Correction : DATE_TRUNC(..., WEEK(MONDAY)) calcule le lundi de la semaine,
--              au lieu d'un intervalle saisi à la main (qui faisait 9 jours).
SELECT name, date
FROM `bqd_dwh_formula1_ebd.races`
WHERE DATE(date) BETWEEN DATE_TRUNC(DATE '2002-09-15', WEEK(MONDAY))           -- ← votre date
                     AND DATE_ADD(DATE_TRUNC(DATE '2002-09-15', WEEK(MONDAY)), INTERVAL 6 DAY);

-- Q15. Combien de courses entre le 1er janvier et le 31 décembre 2021 ?
SELECT COUNT(raceId) AS nb_courses
FROM `bqd_dwh_formula1_ebd.races`
WHERE DATE(date) BETWEEN '2021-01-01' AND '2021-12-31';
-- Équivalents : WHERE year = 2021  /  WHERE EXTRACT(YEAR FROM date) = 2021

-- Bonus. Créer une copie de la table des courses avec une vraie colonne DATE
-- Complété : la table de destination manquait.
CREATE OR REPLACE TABLE `bqd_dtm_sql.races_clean` AS
SELECT * EXCEPT(date), DATE(date) AS date_course
FROM `bqd_dwh_formula1_ebd.races`;



/* =============================================================================
   F1, SÉRIE 2 : AGRÉGATIONS, DATES ET CHAÎNES
   ============================================================================= */

-- Q1. Combien de pilotes sont nés la même décennie que vous ?
-- Correction : la question demande un nombre -> COUNT.
SELECT COUNT(*) AS nb_pilotes
FROM `bqd_dwh_formula1_ebd.drivers`
WHERE DATE(dob) BETWEEN '1991-01-01' AND '2000-12-31';   -- ← votre décennie

-- Q2. Combien de constructeurs français et italiens ont participé à des Grands Prix ?
-- Correction : le filtre de test sur « Arzani-Volpini » est retiré, alias remis dans le bon ordre.
SELECT c.nationality, COUNT(DISTINCT c.constructorId) AS nb_constructeurs
FROM `bqd_dwh_formula1_ebd.constructors` AS c
    INNER JOIN `bqd_dwh_formula1_ebd.results` AS r ON r.constructorId = c.constructorId
WHERE c.nationality IN ('French', 'Italian')
GROUP BY c.nationality;
-- Total des deux : retirer c.nationality et le GROUP BY.
-- Attention : WHERE nationality = 'French' OR 'Italian' est faux, il faut répéter la colonne.

-- Q3. Combien de Grands Prix dans le championnat 2010 ?
SELECT COUNT(raceId) AS nb_grands_prix
FROM `bqd_dwh_formula1_ebd.races`
WHERE year = 2010;

-- Q4. Quels Grands Prix se sont déroulés l'été 2021 ?
SELECT date, name
FROM `bqd_dwh_formula1_ebd.races`
WHERE DATE(date) BETWEEN '2021-06-21' AND '2021-09-22'
ORDER BY date;

-- Q5. Depuis 2000, par GP, combien de tours font en moyenne les pilotes « accidentés », et combien sont-ils ?
--     Le résultat est enregistré pour la question suivante.
CREATE OR REPLACE TABLE `bqd_dtm_sql.result_q5` AS
SELECT ra.raceId, ra.year, ra.name,
       AVG(r.laps)                 AS nb_tours_moyen,
       COUNT(DISTINCT r.driverId)  AS nb_pilotes
FROM `bqd_dwh_formula1_ebd.results` AS r
    INNER JOIN `bqd_dwh_formula1_ebd.status` AS s  ON r.statusId = s.statusId
    INNER JOIN `bqd_dwh_formula1_ebd.races`  AS ra ON ra.raceId  = r.raceId
WHERE s.status = 'Accident'
  AND ra.year >= 2000
GROUP BY ra.raceId, ra.year, ra.name;

-- Q6. À partir du résultat précédent, sélectionner le GP le plus dangereux
SELECT *
FROM `bqd_dtm_sql.result_q5`
ORDER BY nb_pilotes DESC
LIMIT 1;

-- Q7. Combien d'arrêts au stand par course ?
SELECT p.raceId, r.year, r.name, COUNT(*) AS nb_arrets
FROM `bqd_dwh_formula1_ebd.pit_stops` AS p
    INNER JOIN `bqd_dwh_formula1_ebd.races` AS r ON p.raceId = r.raceId
GROUP BY p.raceId, r.year, r.name
ORDER BY nb_arrets DESC;

-- Q8. Quels sont la course et le pilote restés le plus longtemps au stand ?
-- Correction : un simple tri suffit (pas besoin de MAX + GROUP BY) ;
--              la version du 2e fichier avait deux alias « r ».
SELECT r.year, r.name AS grand_prix, d.forename, d.surname,
       p.milliseconds / 1000 AS duree_arret_s
FROM `bqd_dwh_formula1_ebd.pit_stops` AS p
    INNER JOIN `bqd_dwh_formula1_ebd.races`   AS r ON p.raceId   = r.raceId
    INNER JOIN `bqd_dwh_formula1_ebd.drivers` AS d ON p.driverId = d.driverId
ORDER BY p.milliseconds DESC
LIMIT 1;

-- Q9. Quelle est la course la plus rapide ?
-- Correction : on compare le temps total du vainqueur en millisecondes ;
--              trier la colonne texte « time » donnait un ordre alphabétique.
SELECT ra.year, ra.name AS grand_prix, r.time AS temps_vainqueur, r.milliseconds
FROM `bqd_dwh_formula1_ebd.results` AS r
    INNER JOIN `bqd_dwh_formula1_ebd.races` AS ra ON r.raceId = ra.raceId
WHERE r.positionOrder = 1
  AND r.milliseconds IS NOT NULL
ORDER BY r.milliseconds ASC
LIMIT 1;

-- Q10. En moyenne, combien de minutes le pilote qui finit 10e passe-t-il sur le circuit ?
SELECT ROUND(AVG(CAST(milliseconds AS NUMERIC) / 60000), 1) AS minutes_moyennes
FROM `bqd_dwh_formula1_ebd.results`
WHERE positionOrder = 10;

-- Q11. Quel âge ont les pilotes aujourd'hui ? Trier du plus âgé au plus jeune
-- Correction : la variable « annee » n'était pas déclarée.
SELECT forename, surname, dob,
       DATE_DIFF(CURRENT_DATE(), dob, YEAR)
         - IF(FORMAT_DATE('%m%d', CURRENT_DATE()) < FORMAT_DATE('%m%d', dob), 1, 0) AS age
FROM `bqd_dwh_formula1_ebd.drivers`
ORDER BY dob ASC;
-- DATE_DIFF(..., YEAR) seul compte les changements d'année : le IF retire 1
-- si l'anniversaire n'est pas encore passé cette année.

-- Q12. Obtenir la liste des pilotes dont le nom contient un « E »
SELECT surname, forename
FROM `bqd_dwh_formula1_ebd.drivers`
WHERE UPPER(surname) LIKE '%E%';
-- Finit par E : LIKE '%E'   /   Commence par E : LIKE 'E%'

-- Q13. Les pilotes dont le prénom commence par « L », avec le nombre de lettres du prénom
SELECT forename AS prenom, surname AS nom, LENGTH(forename) AS nb_lettres
FROM `bqd_dwh_formula1_ebd.drivers`
WHERE forename LIKE 'L%';

-- Q14. Les pilotes ayant dépassé 156 mph de moyenne sur un tour
-- Correction : fastestLapSpeed est en km/h ; le filtre comparait des km/h à 156.
--              156 mph ≈ 251 km/h (1 mile = 1,609 km).
SELECT d.forename, d.surname, r.year, r.name AS grand_prix, c.name AS circuit,
       ROUND(SAFE_CAST(re.fastestLapSpeed AS FLOAT64) / 1.609, 1) AS vitesse_mph
FROM `bqd_dwh_formula1_ebd.drivers` AS d
    INNER JOIN `bqd_dwh_formula1_ebd.results`  AS re ON re.driverId = d.driverId
    INNER JOIN `bqd_dwh_formula1_ebd.races`    AS r  ON re.raceId   = r.raceId
    INNER JOIN `bqd_dwh_formula1_ebd.circuits` AS c  ON r.circuitId = c.circuitId
WHERE SAFE_CAST(re.fastestLapSpeed AS FLOAT64) / 1.609 > 156
ORDER BY vitesse_mph DESC;

-- Q15. Le classement historique des constructeurs en nombre de points
SELECT c.name AS constructeur, SUM(r.points) AS total_points
FROM `bqd_dwh_formula1_ebd.results` AS r
    INNER JOIN `bqd_dwh_formula1_ebd.constructors` AS c ON r.constructorId = c.constructorId
GROUP BY c.constructorId, c.name
ORDER BY total_points DESC;

-- Q16. Par pilote, la meilleure et la pire position
SELECT d.surname, d.forename,
       MIN(r.positionOrder) AS meilleure_position,
       MAX(r.positionOrder) AS pire_position
FROM `bqd_dwh_formula1_ebd.results` AS r
    INNER JOIN `bqd_dwh_formula1_ebd.drivers` AS d ON r.driverId = d.driverId
GROUP BY d.driverId, d.surname, d.forename
ORDER BY meilleure_position, d.surname;



/* =============================================================================
   F1, SÉRIE 3 : JOINTURES AVANCÉES, UNION, HAVING
   ============================================================================= */

-- Q1. Afficher la table des résultats avec toutes ses colonnes, sauf le statut qui doit être en texte
-- Correction : « en texte » = le libellé du statut (table status), pas un CAST du code.
SELECT r.* EXCEPT(statusId), s.status
FROM `bqd_dwh_formula1_ebd.results` AS r
    INNER JOIN `bqd_dwh_formula1_ebd.status` AS s ON r.statusId = s.statusId;
-- Variante (code converti en chaîne) : SELECT * EXCEPT(statusId), CAST(statusId AS STRING) AS status_txt

-- Q2. Afficher la liste distincte des Grands Prix et leur adresse exacte
SELECT DISTINCT r.name AS grand_prix, c.name AS circuit, c.location, c.country, c.lat, c.lng
FROM `bqd_dwh_formula1_ebd.races` AS r
    INNER JOIN `bqd_dwh_formula1_ebd.circuits` AS c ON r.circuitId = c.circuitId
ORDER BY grand_prix;

-- Q3. Afficher la liste des pilotes de chaque constructeur
-- Correction : DISTINCT ajouté (sinon une ligne par course).
SELECT DISTINCT c.name AS constructeur, d.forename, d.surname
FROM `bqd_dwh_formula1_ebd.drivers` AS d
    INNER JOIN `bqd_dwh_formula1_ebd.results`      AS r ON d.driverId      = r.driverId
    INNER JOIN `bqd_dwh_formula1_ebd.constructors` AS c ON r.constructorId = c.constructorId
ORDER BY constructeur, d.surname;

-- Q4. Quel circuit permet les plus grosses pointes de vitesse ?
-- Correction : regroupement par circuit et tri sur la vitesse (le tri par nom
--              de GP renvoyait le premier GP alphabétique, pas le plus rapide).
SELECT c.name AS circuit, MAX(SAFE_CAST(re.fastestLapSpeed AS FLOAT64)) AS vitesse_max_kmh
FROM `bqd_dwh_formula1_ebd.results` AS re
    INNER JOIN `bqd_dwh_formula1_ebd.races`    AS ra ON re.raceId   = ra.raceId
    INNER JOIN `bqd_dwh_formula1_ebd.circuits` AS c  ON c.circuitId = ra.circuitId
GROUP BY c.circuitId, c.name
ORDER BY vitesse_max_kmh DESC
LIMIT 1;

-- Q5. La vitesse maximale des Grands Prix a-t-elle évolué ?
-- Une ligne par saison : se lit facilement en graphique (courbe).
SELECT ra.year, MAX(SAFE_CAST(re.fastestLapSpeed AS FLOAT64)) AS vitesse_max_kmh
FROM `bqd_dwh_formula1_ebd.results` AS re
    INNER JOIN `bqd_dwh_formula1_ebd.races` AS ra ON re.raceId = ra.raceId
WHERE re.fastestLapSpeed IS NOT NULL
GROUP BY ra.year
ORDER BY ra.year;
-- Détail par course : GROUP BY ra.date, ra.name  ORDER BY ra.date

-- Q6. Quels sont les pilotes les plus rapides en 2015 et en 1950 ?
-- Correction : la 2e partie du UNION contenait des colonnes de test ;
--              tri sur la vitesse décroissante (le tri DESC sur le temps du tour
--              donnait le plus lent).
-- Remarque : le meilleur tour n'est renseigné dans ce jeu de données que depuis
--            les années 2000 ; la partie 1950 risque donc de ne renvoyer aucune ligne.
(SELECT r.year, d.forename, d.surname, re.fastestLapTime,
        SAFE_CAST(re.fastestLapSpeed AS FLOAT64) AS vitesse_kmh
 FROM `bqd_dwh_formula1_ebd.results` AS re
     INNER JOIN `bqd_dwh_formula1_ebd.races`   AS r ON re.raceId   = r.raceId
     INNER JOIN `bqd_dwh_formula1_ebd.drivers` AS d ON re.driverId = d.driverId
 WHERE r.year = 2015 AND re.fastestLapSpeed IS NOT NULL
 ORDER BY vitesse_kmh DESC
 LIMIT 1)

UNION ALL

(SELECT r.year, d.forename, d.surname, re.fastestLapTime,
        SAFE_CAST(re.fastestLapSpeed AS FLOAT64) AS vitesse_kmh
 FROM `bqd_dwh_formula1_ebd.results` AS re
     INNER JOIN `bqd_dwh_formula1_ebd.races`   AS r ON re.raceId   = r.raceId
     INNER JOIN `bqd_dwh_formula1_ebd.drivers` AS d ON re.driverId = d.driverId
 WHERE r.year = 1950 AND re.fastestLapSpeed IS NOT NULL
 ORDER BY vitesse_kmh DESC
 LIMIT 1);

/* Variante avec une fonction de fenêtre (QUALIFY) :
SELECT r.year, d.forename, d.surname, SAFE_CAST(re.fastestLapSpeed AS FLOAT64) AS vitesse_kmh
FROM `bqd_dwh_formula1_ebd.results` AS re
    INNER JOIN `bqd_dwh_formula1_ebd.races`   AS r ON re.raceId   = r.raceId
    INNER JOIN `bqd_dwh_formula1_ebd.drivers` AS d ON re.driverId = d.driverId
WHERE r.year IN (1950, 2015)
QUALIFY ROW_NUMBER() OVER (PARTITION BY r.year
                           ORDER BY SAFE_CAST(re.fastestLapSpeed AS FLOAT64) DESC) = 1;  */

-- Q7. Les pilotes qui ont roulé pour au moins 3 écuries différentes
SELECT d.forename, d.surname, COUNT(DISTINCT r.constructorId) AS nb_ecuries
FROM `bqd_dwh_formula1_ebd.drivers` AS d
    INNER JOIN `bqd_dwh_formula1_ebd.results` AS r ON r.driverId = d.driverId
GROUP BY d.driverId, d.forename, d.surname
HAVING nb_ecuries >= 3          -- BigQuery accepte l'alias dans HAVING
ORDER BY nb_ecuries DESC;

-- Q8. Les pilotes ayant remporté un Grand Prix, avec le constructeur, le circuit et la vitesse max
SELECT d.forename, d.surname, ra.year,
       c.name  AS constructeur,
       ci.name AS circuit,
       SAFE_CAST(re.fastestLapSpeed AS FLOAT64) AS vitesse_max_kmh
FROM `bqd_dwh_formula1_ebd.drivers` AS d
    INNER JOIN `bqd_dwh_formula1_ebd.results`      AS re ON d.driverId       = re.driverId
    INNER JOIN `bqd_dwh_formula1_ebd.races`        AS ra ON ra.raceId        = re.raceId
    INNER JOIN `bqd_dwh_formula1_ebd.circuits`     AS ci ON ci.circuitId     = ra.circuitId
    INNER JOIN `bqd_dwh_formula1_ebd.constructors` AS c  ON c.constructorId  = re.constructorId
WHERE re.positionOrder = 1
ORDER BY d.surname, ra.year;

-- Q9. Réaliser un produit cartésien entre pilotes et circuits. Combien de lignes ?
SELECT COUNT(*) AS nb_lignes
FROM `bqd_dwh_formula1_ebd.drivers` AS d
    CROSS JOIN `bqd_dwh_formula1_ebd.circuits` AS c;
-- Résultat attendu : nb_pilotes × nb_circuits. Vérification :
-- SELECT (SELECT COUNT(*) FROM `bqd_dwh_formula1_ebd.drivers`)
--      * (SELECT COUNT(*) FROM `bqd_dwh_formula1_ebd.circuits`) AS nb_lignes_attendu;


/* ============================== FIN DU FICHIER ============================== */
