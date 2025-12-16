-- Peuplement de la base de données --

-- Insertion des données dans la table entreprise --
INSERT INTO entreprise VALUES 
(1, 'ZoneAma'),
(0, 'Produit approvisionné');

-- Insertion des données dans la table Produits --
INSERT INTO Produits  VALUES 
(101, 'Laptop Gamer X', 'fabriqué', 1500,1),
(102, 'Casque Bluetooth', 'approvisionné', 120,0),
(103, 'Souris Ergonomique', 'approvisionné', 45,0),
(104, 'Clavier Mécanique', 'fabriqué', 80,1),
(105, 'Écran 27 pouces', 'approvisionné', 250,0),
(106, 'Chargeur Universel', 'approvisionné', 30,0),
(107, 'PC Portable UltraFin', 'fabriqué', 1100,1);

-- Insertion des données dans la table Fournisseurs --
INSERT INTO Fournisseurs VALUES 
(201, 'Fournitech', 100, 'contact@fournitech.com', 123456789),
(202, 'DistribElectro', 90, 'sales@distribelectro.com', 987654321),
(203, 'TechSupply', 110, 'info@techsupply.com', 741852963),
(204, 'MegaStock', 95, 'service@megastock.com', 369258147);

-- Insertion des données dans la table Fournir --
INSERT INTO fournir VALUES 
(201, 102),  
(201, 103),  
(202, 102),  
(202, 105),  
(203, 106),  
(204, 103),  
(204, 105),  
(203, 102);

-- Insertion des données dans la table Fabriquer --
INSERT INTO fabriquer VALUES 
(101, 1, '05:30:00'),
(104, 1, '03:45:00'),
(107, 1, '06:15:00');

-- Insertion des données dans la table Commande --
INSERT INTO Commande VALUES 
(301, '3', '2024-03-10'),
(302, '2', '2024-03-12'),
(303, '1', '2024-03-15'),
(304, '4', '2024-03-18');

-- Insertion des données dans la table Ligne_commande --
INSERT INTO ligne_commande VALUES 
(201, 301, 1, 50), 
(202, 301, 1, 30), 
(204, 301, 1, 20), 
(203, 302, 1, 25), 
(201, 302, 1, 40), 
(204, 303, 1, 15), 
(202, 304, 1, 60), 
(204, 304, 1, 35), 
(203, 304, 1, 10), 
(201, 304, 1, 50);





/*
Requêtes testes pour voir les données dans les différentes tables et s'sassurer que l'insertion s'est bien passée

show tables;
select * from entreprise;
select * from commande;
select * from fabriquer;
select * from fournir;
select * from fournisseurs;
select * from lignes_commande;
select * from produits ;
*/

