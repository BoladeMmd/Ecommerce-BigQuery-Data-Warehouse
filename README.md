# E-Commerce BigQuery Data Warehouse

## 1. Présentation du projet

Ce projet consiste à concevoir et développer un entrepôt de données décisionnel dédié à l'analyse des activités d'une plateforme e-commerce, en utilisant Google BigQuery et SQL.

L'objectif est de transformer des données brutes issues du commerce électronique en données fiables, structurées et exploitables pour faciliter la prise de décision.

Le projet s'appuie sur le jeu de données public Brazilian E-Commerce de l'entreprise Olist.

## 2. Architecture du projet

Le projet repose sur une architecture Medallion composée de trois couches :

**Dataset Kaggle (CSV) → Bronze → Silver → Gold → Looker Studio**

- **Bronze :** ingestion des données brutes dans BigQuery.
- **Silver :** nettoyage, standardisation et contrôle de la qualité des données.
- **Gold :** création de tables analytiques orientées métier et calcul des indicateurs clés de performance (KPI).
- **Visualisation :** création d'un tableau de bord interactif avec Looker Studio.

## 3. Technologies utilisées

- Google BigQuery
- SQL standard (GoogleSQL)
- Google Cloud BigQuery Sandbox
- Looker Studio
- Git et GitHub

## 4. Source des données

**Source :** [Brazilian E-Commerce Public Dataset by Olist – Kaggle](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)

Le jeu de données contient des informations relatives aux clients, commandes, produits, vendeurs, paiements, avis clients et données de géolocalisation.

## 5. Architecture des données

### 5.1 Couche Bronze

Les données brutes ont été importées dans BigQuery à partir de fichiers CSV.

Les neuf tables créées sont :

- `bronze_customers`
- `bronze_orders`
- `bronze_order_items`
- `bronze_order_payments`
- `bronze_order_reviews`
- `bronze_products`
- `bronze_sellers`
- `bronze_geolocation`
- `bronze_product_category`

### 5.2 Couche Silver

Cette couche contient les données nettoyées et standardisées.

Les transformations réalisées comprennent :

- Normalisation des valeurs textuelles.
- Standardisation des noms de villes et des états.
- Harmonisation des catégories de produits.
- Nettoyage des données de commandes et de paiements.
- Vérification des clés primaires et des doublons.
- Contrôle de l'intégrité référentielle entre les tables.

### 5.3 Couche Gold

Cette couche regroupe six tables analytiques destinées aux analyses métier :

| Table | Description |
|---|---|
| `gold_daily_sales` | Analyse quotidienne des ventes et du chiffre d'affaires |
| `gold_product_performance` | Performance des produits et catégories |
| `gold_customer_performance` | Analyse du comportement et des dépenses clients |
| `gold_payment_analysis` | Analyse des moyens de paiement |
| `gold_delivery_performance` | Analyse des performances de livraison |
| `gold_review_analysis` | Analyse des avis et de la satisfaction clients |

## 6. Analyses métier

Les données préparées permettent notamment d'analyser :

- L'évolution quotidienne du chiffre d'affaires.
- Les performances des produits et catégories.
- Le comportement d'achat des clients.
- La répartition des commandes par moyen de paiement.
- Les délais et performances de livraison.
- La satisfaction des clients.

## 7. Tableau de bord

Un tableau de bord interactif a été développé avec Looker Studio afin de visualiser les principaux indicateurs de performance du commerce électronique.

Les indicateurs suivis comprennent notamment :

- Chiffre d'affaires total.
- Panier moyen.
- Nombre total de commandes.
- Nombre total de clients.
- Évolution quotidienne des ventes.
- Performance des catégories de produits.
- Modes de paiement.
- Taux de livraison à temps.
- Satisfaction des clients.

*Les captures d'écran du tableau de bord seront ajoutées dans ce dépôt.*

## 8. Contraintes du projet

Le projet a été conçu pour fonctionner avec BigQuery Sandbox et les quotas gratuits disponibles, sans recours à des services de traitement payants.

Les traitements sont réalisés directement en SQL dans BigQuery, sans utilisation de PySpark ni de Google Colab.

## 9. Auteur

Projet réalisé dans le cadre de la mise en pratique des compétences en Data Engineering, modélisation décisionnelle, SQL et Business Intelligence.

**E-Commerce BigQuery Data Warehouse – Data Engineering & Analytics Portfolio Project.**
