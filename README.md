# SAÉ 2.04 – Exploitation d'une base de données Parcoursup

Projet de BUT Informatique (1re année) : modélisation, création et exploitation d'une base de données à partir des données ouvertes Parcoursup 2022, puis analyse statistique des BUT Informatique en France.

## Contenu

| Dossier | Fichiers | Description |
|---|---|---|
| `sql/` | `create_parcoursup2_db.sql` | Création du schéma PostgreSQL `parcoursup2` (tables, clés, contraintes) |
| `sql/` | `populate_parcoursup2_db.sql` | Peuplement des tables à partir du CSV Parcoursup |
| `analyse/` | `vue_BUT_informatique.csv` | Vue extraite de la base : tous les BUT Informatique |
| `analyse/` | `analyse_vue.py` | Analyse statistique (pandas, numpy, matplotlib) |
| `docs/` | `diaporama_sae204.pdf` | Présentation des résultats |

## Schéma de la base (`parcoursup2`)

15 tables, de la géographie jusqu'aux résultats d'admission :

- **Géographie :** `_region`, `_academie`, `_departement`, `_commune`
- **Offre de formation :** `_etablissement`, `_filiere`, `_formation`, `_session`
- **Profils des candidats :** `_type_bac`, `_mention_bac`, `_regroupement`
- **Admissions :** `_admissions_generalites`, `_admissions_selon_type_neo_bac`, `_effectif_selon_mention`, `_rang_dernier_appele_selon_regroupement`

## Analyse statistique

- **Variable à expliquer :** pourcentage de filles admises
- **Variables explicatives :** effectif des candidats, taux d'accès, pourcentage d'admis boursiers
- Boîtes à moustaches et nuages de points
- Régression linéaire multiple par calcul matriciel, coefficient de détermination et de corrélation multiple

## Lancer le projet

**Base de données** (PostgreSQL + [SQL Workbench/J](https://www.sql-workbench.eu/)) :

1. Télécharger le CSV Parcoursup 2022 (voir *Données*) et le placer dans `sql/` sous le nom `fr-esr-parcoursup_2022.csv`
2. Dans SQL Workbench/J, connecté à PostgreSQL, exécuter `create_parcoursup2_db.sql` puis `populate_parcoursup2_db.sql` (l'import utilise la commande `WbImport`, propre à SQL Workbench/J)

**Analyse** (fonctionne seule, la vue extraite est fournie) :

```bash
cd analyse
pip install numpy pandas matplotlib
python analyse_vue.py
```

## Données

Jeu de données ouvert « Parcoursup 2022 – vœux de poursuite d'études et de réorientation » (data.enseignementsup-recherche.gouv.fr), non inclus ici à cause de sa taille (~11 Mo).

## Technologies

PostgreSQL · SQL · Python · pandas · NumPy · Matplotlib

## Auteurs

Thomas Le Goff et un coéquipier – BUT Informatique
