-- Création des tables de la base de donnés -- 

use zoneamadb;

-- Creation de la table Fournisseurs avec les contraintes d'intégrités --
CREATE TABLE Fournisseurs(
   id_fournisseurs INT,
   Nom_fournisseur VARCHAR(50),
   Prix_fournisseurs INT,
   email_fournisseur VARCHAR(50),
   Numero_fournisseur INT,
   PRIMARY KEY(id_fournisseurs)
);

-- Creation de la table Commande avec les contraintes d'intégrités --
CREATE TABLE Commande(
   id_commmande INT,
   Nombre_lignes_commandes VARCHAR(50) NOT NULL,
   Date_commande DATE,
   PRIMARY KEY(id_commmande)
);

-- Creation de la table entreprise avec les contraintes d'intégrités --
CREATE TABLE entreprise(
   id_entreprise INT,
   Nom_entreprise_ VARCHAR(50),
   Nombre_heure_main_doeuvre TIME NOT NULL,
   PRIMARY KEY(id_entreprise)
);

-- Creation de la table Produits avec les contraintes d'intégrités --
CREATE TABLE Produits(
   id_produit INT,
   Nom_Produits VARCHAR(50),
   Type_produits VARCHAR(50),
   Prix_produit INT,
   id_entreprise INT NOT NULL,
   PRIMARY KEY(id_produit),
   FOREIGN KEY(id_entreprise) REFERENCES entreprise(id_entreprise)
   -- Ajout d'une contrainte d'intégrité réferentielle afin de mettre à jour les clés dans les autres tables -- 
   on delete cascade
   on update cascade
);

-- Creation de la table Fournir avec les contraintes d'intégrités --
CREATE TABLE fournir(
   id_fournisseurs INT,
   id_produit INT,
   PRIMARY KEY(id_fournisseurs, id_produit),
   FOREIGN KEY(id_fournisseurs) REFERENCES Fournisseurs(id_fournisseurs)
   on delete cascade
   on update cascade,
   FOREIGN KEY(id_produit) REFERENCES Produits(id_produit)
   on delete cascade
   on update cascade
);

-- Creation de la table fabriquer avec les contraintes d'intégrités --
CREATE TABLE fabriquer(
   id_produit INT,
   id_entreprise INT,
   Nombre_heure_main_doeuvre TIME NOT NULL,
   PRIMARY KEY(id_produit, id_entreprise),
   FOREIGN KEY(id_produit) REFERENCES Produits(id_produit)
   on delete cascade
   on update cascade,
   FOREIGN KEY(id_entreprise) REFERENCES entreprise(id_entreprise)
   on delete cascade 
   on update cascade
);

-- Creation de la table ligne_commande avec les contraintes d'intégrités --
CREATE TABLE ligne_commande(
   id_fournisseurs INT,
   id_commmande INT,
   id_entreprise INT,
   Quantité INT,
   PRIMARY KEY(id_fournisseurs, id_commmande, id_entreprise),
   FOREIGN KEY(id_fournisseurs) REFERENCES Fournisseurs(id_fournisseurs)
   on delete cascade
   on update cascade,
   FOREIGN KEY(id_commmande) REFERENCES Commande(id_commmande)
   on delete cascade
   on update cascade,
   FOREIGN KEY(id_entreprise) REFERENCES entreprise(id_entreprise)
   on delete cascade
   on update cascade
);
