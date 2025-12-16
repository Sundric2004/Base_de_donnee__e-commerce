-- Ajout des contraintes --
/*
-- Requêtes pour avoir en visuel les tables et leurs attributs --
 show tables;
 describe entreprise;
*/ 

-- Ajout de la contrainte ck_h_main_doeuvre afin que nombre_heure_main_doeuvre n'ai que des valeurs positives --
 alter table fabriquer add constraint ck_h_main_doeuvre check (nombre_heure_main_doeuvre > 0);
 
-- Ajout de la contrainte ck_quantite afin que ck_quantite n'ai que des valeurs positives --
 alter table ligne_commande add constraint ck_quantite check (quantité > 0);
 
-- Modification des propriétés de l'attribut quantité afin qu'elle ait obligatoirement une valeur --
 alter table ligne_commande modify quantité int Not Null;
 
-- Ajout de la contrainte ck_prix_produit afin que prix_produit n'ai que des valeurs positives --
 alter table produits add constraint ck_prix_produit check (prix_produit > 0);
 
-- Ajout de la contrainte ck_prix_fournisseurs afin que prix_fournisseurs n'ai que des valeurs positives --
 alter table fournisseurs add constraint ck_prix_fournisseurs check (prix_fournisseurs > 0);
 
-- Ajoute une contrainte CHECK pour s'assurer que nombre_lignes_commandes est toujours supérieur à 0  
ALTER TABLE commande MODIFY nombre_lignes_commandes INT CHECK (nombre_lignes_commandes > 0);


-- Modifie la colonne Nom_fournisseur pour qu'elle soit UNIQUE afin d'éviter les doublons  
ALTER TABLE fournisseurs MODIFY Nom_fournisseur VARCHAR(50) UNIQUE;

-- Rend la colonne nom_produits obligatoire (NOT NULL)  
ALTER TABLE produits MODIFY nom_produits VARCHAR(50) NOT NULL;

-- Rend la colonne type_produits obligatoire (NOT NULL)  
ALTER TABLE produits MODIFY type_produits VARCHAR(50) NOT NULL;

-- Rend la colonne prix_produit obligatoire (NOT NULL)  
ALTER TABLE produits MODIFY prix_produit INT NOT NULL;

-- Rend la colonne Nom_fournisseur obligatoire (NOT NULL)  
ALTER TABLE fournisseurs MODIFY Nom_fournisseur VARCHAR(50) NOT NULL;

-- Rend la colonne Numero_fournisseur obligatoire (NOT NULL)  
ALTER TABLE fournisseurs MODIFY Numero_fournisseur INT NOT NULL;

-- Rend la colonne Date_commande obligatoire (NOT NULL)  
ALTER TABLE commande MODIFY Date_commande DATE NOT NULL;

-- Ajoute une contrainte CHECK pour restreindre les valeurs possibles de type_produits  
ALTER TABLE produits ADD CONSTRAINT ck_type_prod CHECK (type_produits IN ('Approvisionné', 'Fabriqué'));

-- Crée un index sur la colonne nom_produits pour améliorer les performances des recherches  
CREATE INDEX idxNomProduits ON produits(nom_produits);

-- Ajoute une contrainte CHECK pour s'assurer que le numéro de téléphone des fournisseurs contient exactement 9 chiffres  
ALTER TABLE fournisseurs ADD CONSTRAINT ck_numero_fournisseur_t CHECK (LENGTH(CAST(Numero_fournisseur AS CHAR)) = 9);



