# 📦 ZoneAma DB : Système de Gestion des Stocks et des Commandes

## 🚀 Description du Projet

Ce projet implémente une base de données relationnelle complète pour l'entreprise **ZoneAma**, gérant à la fois les produits **fabriqués** en interne et les produits **approvisionnés** auprès de fournisseurs.

Développé en SQL, il couvre l'intégralité du cycle de vie de la base de données : de la modélisation à l'interrogation avancée, en passant par l'application de règles d'intégrité strictes.

## 🎯 Objectifs et Fonctionnalités Clés

* **Modélisation Relationnelle :** Création des tables (`Produits`, `Fournisseurs`, `Commande`, etc.) et définition des relations (clés primaires/étrangères).
* **Intégrité des Données :** Application de contraintes `CHECK` (valeurs positives, types de produits), contraintes `NOT NULL`, contraintes d'unicité, et gestion des actions en cascade (`ON DELETE/UPDATE CASCADE`).
* **Peuplement :** Insertion d'un jeu de données riche et cohérent pour simuler l'activité de l'entreprise.
* **Exploration et Analyse :** Utilisation de requêtes SQL complexes incluant des **jointures**, des **agrégations** (`AVG`, `SUM`, `MAX`, `COUNT`) et des filtres conditionnels pour extraire des informations stratégiques (ex: prix d'achat moyen, produit nécessitant le plus d'heures de main-d'œuvre).

## 🗃️ Structure du Dépôt

Le projet est organisé autour de fichiers SQL représentant les étapes successives du développement de la base de données.

| Fichier SQL | Description |
| :--- | :--- |
| `zoneamadb_creation.sql` | Scripts de création de toutes les tables avec les définitions des clés primaires et des clés étrangères (y compris les clauses `ON DELETE/UPDATE CASCADE`). |
| `zoneamadb_contraintes.sql` | Ajout des contraintes d'intégrité (CHECK, NOT NULL, UNIQUE, INDEX, vérification de la longueur des numéros). |
| `zoneamadb_JeuxDonnees.sql` | Scripts d'insertion des données de test (`INSERT INTO`) pour peupler toutes les tables de la base. |
| `zoneamadb_explaration.sql` | Ensemble de requêtes d'interrogation et d'analyse : requêtes simples, requêtes avec jointures (`JOIN USING`), et requêtes d'agrégation. |
| `ZoneAma_Db.loo` | (Fichier de modélisation ou de log, non exécutable SQL). |

## 🛠️ Comment Utiliser la Base de Données

Pour recréer et explorer cette base de données :

1.  **Préparation :** Assurez-vous d'avoir un système de gestion de base de données (SGBD) tel que MySQL, PostgreSQL ou similaire.
2.  **Création :** Exécutez le script `zoneamadb_creation.sql` pour définir la structure des tables.
3.  **Contraintes :** Exécutez `zoneamadb_contraintes.sql` pour appliquer les règles d'intégrité.
4.  **Peuplement :** Exécutez `zoneamadb_JeuxDonnees.sql` pour insérer les données.
5.  **Exploration :** Exécutez `zoneamadb_explaration.sql` pour tester les requêtes d'analyse et extraire les informations.
