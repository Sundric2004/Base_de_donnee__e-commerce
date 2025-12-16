-- Interrogation de la base de données --

-- Requêtes d'interrogation simples --

-- Afficher de tous les produits disponibles --
SELECT * FROM Produits;

-- Afficher les fournisseurs qui ont un prix inférieur à 100 --
SELECT * FROM Fournisseurs WHERE Prix_fournisseurs < 100;

--  Afficher toutes les commandes passées après le 12 mars 2024 --
SELECT * FROM Commande WHERE Date_commande > '2024-03-12';

-- Affiher les produits dont le prix vont de 50 à 500 --
Select * from produits where prix_produit between 50 and 500; 


-- Requêtes d'interrogation avec jointure et aggregation -- 

-- Affiher les produits et leurs fournisseurs --
SELECT Nom_Produits, Nom_fournisseur
FROM Produits 
JOIN fournir USING(id_produit)
JOIN Fournisseurs USING(id_fournisseurs);

--  Afficher les commandes avec les noms des fournisseurs concernés -- 
SELECT id_commmande, Date_commande, Nom_fournisseur
FROM Commande
JOIN ligne_commande USING(id_commmande)
JOIN Fournisseurs USING(id_fournisseurs);

-- Afficher les produits approvisionnés et leurs prix d'achat moyen -- 
SELECT Nom_Produits, AVG(Prix_fournisseurs) AS Prix_Achat_Moyen
FROM Produits 
JOIN fournir USING(id_produit)
JOIN Fournisseurs USING(id_fournisseurs)
WHERE Type_produits = 'approvisionné'
GROUP BY Nom_Produits;

-- Afficher les produits fabriqués et les heures nécessaires à leur fabrication --
SELECT Nom_Produits, Nombre_heure_main_doeuvre
FROM Produits 
JOIN fabriquer USING(id_produit);

-- Afficher le nombre total de commandes -- 
SELECT COUNT(*) AS Nombre_Total_Commandes FROM Commande;

-- Afficher la quantité totale commandée par fournisseur -- 
SELECT Nom_fournisseur, SUM(Quantité) AS Total_Quantite
FROM ligne_commande 
JOIN Fournisseurs  using(id_fournisseurs)
GROUP BY Nom_fournisseur;

-- Afficher la date de la commande la plus récente -- 
SELECT MAX(Date_commande) AS Derniere_Commande FROM Commande;

-- Afficher le produit fabriqué nécessitant le plus d’heures de main-d’œuvre --
SELECT Nom_Produits, MAX(Nombre_heure_main_doeuvre) AS Temps_Max_Fabrication
FROM fabriquer 
JOIN Produits  using(id_produit) group by Nom_produits;



