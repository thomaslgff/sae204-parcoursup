set schema 'parcoursup2';

-- ============================================================
-- 0) VIDAGE DES TABLES AVANT REPEUPLEMENT
-- ============================================================

drop table if exists import_data cascade;

truncate table
    _rang_dernier_appele_selon_regroupement,
    _effectif_selon_mention,
    _admissions_selon_type_neo_bac,
    _admissions_generalites,
    _regroupement,
    _type_bac,
    _mention_bac,
    _session,
    _formation,
    _filiere,
    _etablissement,
    _commune,
    _departement,
    _academie,
    _region
restart identity cascade;

-- ============================================================
-- 1) TABLE TEMPORAIRE D'IMPORT
-- ============================================================

drop table if exists import_data;

create table import_data(
  session_annee                                                                   numeric(4)    not null,
  etablissement_statut                                                            varchar(40)   not null,
  etablissement_code_uai                                                          varchar(10)   not null,
  etablissement_nom                                                               varchar(150)  not null,
  departement_code                                                                varchar(3)    not null,
  departement_nom                                                                 varchar(50)   not null,
  region_nom                                                                      varchar(50)   not null,
  academie_nom                                                                    varchar(50)   not null,
  commune_nom                                                                     varchar(50)   not null,
  filiere_libelle                                                                 varchar(400)  not null,
  selectivite                                                                     varchar(30)   not null,
  filiere_libelle_tres_abrege                                                     varchar(30)   not null,
  filiere_libelle_detaille                                                        varchar(400)  not null,
  filiere_libelle_abrege                                                          varchar(100)  not null,
  filiere_libelle_detaille_bis                                                    varchar(150)  not null,
  filiere_libelle_tres_detaille                                                   varchar(400),
  coordonnees_gps                                                                 varchar(30)   not null,
  capacite                                                                        integer      not null,
  effectif_total_candidats                                                        integer      not null,
  effectif_total_candidates                                                       integer      not null,
  effectif_candidat_neo_bac_classes_type_general                                  integer      not null,
  effectif_candidat_neo_bac_classes_type_techno                                   integer      not null,
  effectif_candidat_neo_bac_classes_type_pro                                      integer      not null,
  effectif_candidat_classes_type_autres                                           integer      not null,
  effectif_admis_neo_bac_type_general                                             integer      not null,
  effectif_admis_neo_bac_type_techno                                              integer      not null,
  effectif_admis_neo_bac_type_pro                                                 integer      not null,
  effectif_admis_neo_bac_type_autres                                              integer      not null,
  effectif_admis_neo_bac_selon_mention_type_mention_sans_info                     integer      not null,
  effectif_admis_neo_bac_selon_mention_type_mention_sans_mention                  integer      not null,
  effectif_admis_neo_bac_selon_mention_type_mention_assez_bien                    integer      not null,
  effectif_admis_neo_bac_selon_mention_type_mention_bien                          integer      not null,
  effectif_admis_neo_bac_selon_mention_type_mention_tres_bien                     integer      not null,
  effectif_admis_neo_bac_selon_mention_type_mention_tres_bien_fel                 integer      not null,
  effectif_admis_neo_bac_avec_mention_type_bac_general                            integer      not null,
  effectif_admis_neo_bac_avec_mention_type_bac_techno                             integer      not null,
  effectif_admis_neo_bac_avec_mention_type_bac_pro                                integer      not null,
  regroupement_1                                                                  varchar(100),
  rang_dernier_appele_groupe1                                                     integer,
  regroupement_2                                                                  varchar(100),
  rang_dernier_appele_groupe2                                                     integer,
  regroupement_3                                                                  varchar(100),
  rang_dernier_appele_groupe3                                                     integer,
  list_com                                                                        varchar(60),
  tri                                                                             varchar(20)   not null,
  cod_aff_form                                                                    varchar(20)   not null,
  concours_communs_banques_epreuves                                               varchar(100),
  url_formation                                                                   varchar(150)
);

-- ============================================================
-- 2) IMPORT DU CSV DANS LA TABLE TEMPORAIRE
-- ============================================================

WbImport -file=./fr-esr-parcoursup_2022.csv
         -header=true
         -delimiter=';'
         -quoteChar='"'
         -table=import_data
         -schema=parcoursup2
         -mode=insert
         -filecolumns=session_annee, etablissement_statut, etablissement_code_uai, etablissement_nom,
                      departement_code, departement_nom, region_nom, academie_nom, commune_nom,
                      filiere_libelle, selectivite, filiere_libelle_tres_abrege, filiere_libelle_detaille,
                      filiere_libelle_abrege, filiere_libelle_detaille_bis, filiere_libelle_tres_detaille,
                      coordonnees_gps, capacite, effectif_total_candidats, effectif_total_candidates,
                      effectif_total_phase_principale, effectif_internat_phase_principale,
                      effectif_neo_bac_general_phase_principale, effectif_neo_bac_general_phase_principale_boursier,
                      effectif_neo_bac_techno_phase_principale, effectif_neo_bac_techno_principale_boursier,
                      effectif_neo_bac_pro_phase_principale, effectif_neo_bac_pro_phase_principale_boursier,
                      effectif_total_autres_phase_principale, effectif_total_phase_complementaire,
                      effectif_neo_bac_general_phase_complementaire, effectif_neo_bac_techno_phase_complementaire,
                      effectif_neo_bac_pro_phase_complementaire, effectif_total_autres_phase_complementaire,
                      effectif_total_classes_phase_principale, effectif_total_classes_phase_complementaire,
                      effectif_total_classes_internat_cpge, effectif_total_classes_hors_internat_cpge,
                      effectif_candidat_neo_bac_classes_type_general,
                      effectif_candidat_neo_bac_boursiers_classes_type_general,
                      effectif_candidat_neo_bac_classes_type_techno,
                      effectif_candidat_neo_bac_boursiers_classes_type_techno,
                      effectif_candidat_neo_bac_classes_type_pro,
                      effectif_candidat_neo_bac_boursiers_classes_type_pro, effectif_candidat_classes_type_autres,
                      effectif_total_proposition_admission, effectif_total_admis, effectif_total_admises,
                      effectif_total_admis_phase_principale, effectif_total_admis_phase_complementaire,
                      effectif_proposition_admis_ouverture_procedure_principale, effectif_proposition_admis_avant_bac,
                      effectif_proposition_admis_avant_fin_procedure_principale, effectif_admis_en_internat,
                      effectif_total_admis_boursiers_neo_bac, effectif_total_admis_neo_bac,
                      effectif_admis_neo_bac_type_general, effectif_admis_neo_bac_type_techno,
                      effectif_admis_neo_bac_type_pro, effectif_admis_neo_bac_type_autres,
                      effectif_admis_neo_bac_selon_mention_type_mention_sans_info,
                      effectif_admis_neo_bac_selon_mention_type_mention_sans_mention,
                      effectif_admis_neo_bac_selon_mention_type_mention_assez_bien,
                      effectif_admis_neo_bac_selon_mention_type_mention_bien,
                      effectif_admis_neo_bac_selon_mention_type_mention_tres_bien,
                      effectif_admis_neo_bac_selon_mention_type_mention_tres_bien_fel,
                      effectif_admis_neo_bac_avec_mention_type_bac_general,
                      effectif_admis_neo_bac_avec_mention_type_bac_techno,
                      effectif_admis_neo_bac_avec_mention_type_bac_pro,
                      effectif_admis_meme_etablissement, effectif_admises_meme_etablissement,
                      effectif_admis_meme_academie, effectif_admis_meme_academie_pcv,
                      pourcent_proposition_admis_ouverture_procedure_principale, pourcent_proposition_avant_bac,
                      pourcent_proposition_admis_avant_fin_procedure_principale, pourcent_admises,
                      pourcent_neo_bac_admis_meme_academie, pourcent_neo_bac_admis_meme_academie_pcv,
                      pourcent_neo_bac_admis_meme_etablissement_bts_cpge, pourcent_neo_bac_admis_boursiers,
                      pourcent_neo_bac, pourcent_neo_bac_mention_sans_info, pourcent_neo_bac_mention_sans,
                      pourcent_neo_bac_mention_assez_bien, pourcent_neo_bac_mention_bien,
                      pourcent_neo_bac_mention_très_bien, pourcent_neo_bac_mention_très_bien_felicitations,
                      pourcent_neo_bac_general, pourcent_neo_bac_general_avec_mention, pourcent_neo_bac_techno,
                      pourcent_neo_bac_techno_avec_mention, pourcent_neo_bac_pro, pourcent_neo_bac_pro_avec_mention,
                      effectif_candidats_terminale_generale_avec_proposition_admis,
                      effectif_candidats_terminale_generale_boursiers_avec_proposition_admis,
                      effectif_candidats_terminale_techno_avec_proposition_admis,
                      effectif_candidats_terminale_techno_boursiers_avec_proposition_admis,
                      effectif_candidats_terminale_pro_avec_proposition_admis,
                      effectif_candidats_terminale_pro_boursiers_avec_proposition_admis,
                      effectif_autres_candidats_avec_proposition_admis, regroupement_1, rang_dernier_appele_groupe1,
                      regroupement_2, rang_dernier_appele_groupe2, regroupement_3, rang_dernier_appele_groupe3,
                      list_com, tri, cod_aff_form, concours_communs_banques_epreuves, url_formation, taux_acces,
                      part_terminale_generale_en_position_admis_phase_principale,
                      part_terminale_techno_en_position_admis_phase_principale,
                      part_terminale_pro_en_position_admis_phase_principale,
                      etablissement_id_paysage, composante_id_paysage
         -importColumns=session_annee, etablissement_statut, etablissement_code_uai, etablissement_nom,
                      departement_code, departement_nom, region_nom, academie_nom, commune_nom, filiere_libelle,
                      selectivite, filiere_libelle_tres_abrege, filiere_libelle_detaille, filiere_libelle_abrege,
                      filiere_libelle_detaille_bis, filiere_libelle_tres_detaille, coordonnees_gps, capacite,
                      effectif_total_candidats, effectif_total_candidates,
                      effectif_candidat_neo_bac_classes_type_general,
                      effectif_candidat_neo_bac_classes_type_techno,
                      effectif_candidat_neo_bac_classes_type_pro,
                      effectif_candidat_classes_type_autres,
                      effectif_admis_neo_bac_type_general, effectif_admis_neo_bac_type_techno,
                      effectif_admis_neo_bac_type_pro, effectif_admis_neo_bac_type_autres,
                      effectif_admis_neo_bac_selon_mention_type_mention_sans_info,
                      effectif_admis_neo_bac_selon_mention_type_mention_sans_mention,
                      effectif_admis_neo_bac_selon_mention_type_mention_assez_bien,
                      effectif_admis_neo_bac_selon_mention_type_mention_bien,
                      effectif_admis_neo_bac_selon_mention_type_mention_tres_bien,
                      effectif_admis_neo_bac_selon_mention_type_mention_tres_bien_fel,
                      effectif_admis_neo_bac_avec_mention_type_bac_general,
                      effectif_admis_neo_bac_avec_mention_type_bac_techno,
                      effectif_admis_neo_bac_avec_mention_type_bac_pro,
                      regroupement_1, rang_dernier_appele_groupe1, regroupement_2, rang_dernier_appele_groupe2,
                      regroupement_3, rang_dernier_appele_groupe3,
                      list_com, tri, cod_aff_form, concours_communs_banques_epreuves, url_formation;

-- ============================================================
-- 3) PEUPLEMENT DES TABLES
-- ============================================================

-- REGION
insert into _region (region_nom)
select distinct region_nom
from import_data;

-- ACADEMIE
insert into _academie (academie_nom)
select distinct academie_nom
from import_data;

-- DEPARTEMENT
insert into _departement (departement_code, departement_nom, region_nom)
select distinct departement_code, departement_nom, region_nom
from import_data;

-- COMMUNE
insert into _commune (commune_nom, departement_code)
select distinct commune_nom, departement_code
from import_data;

-- ETABLISSEMENT
insert into _etablissement (etablissement_code_uai, etablissement_nom, etablissement_statut)
select distinct etablissement_code_uai, etablissement_nom, etablissement_statut
from import_data;

-- FILIERE
insert into _filiere (filiere_libelle, filiere_libelle_tres_abrege, filiere_libelle_abrege, filiere_libelle_detaille_bis)
select distinct filiere_libelle, filiere_libelle_tres_abrege, filiere_libelle_abrege, filiere_libelle_detaille_bis
from import_data;

-- FORMATION
insert into _formation (
    filiere_libelle_detaille,
    coordonnees_gps,
    list_com,
    cod_aff_form,
    tri,
    concours_communs_banques_epreuves,
    url_formation,
    filiere_id,
    etablissement_code_uai,
    commune_nom,
    departement_code,
    academie_nom
)
select distinct
    d.filiere_libelle_detaille,
    d.coordonnees_gps,
    d.list_com,
    d.cod_aff_form,
    d.tri,
    d.concours_communs_banques_epreuves,
    d.url_formation,
    f.filiere_id,
    d.etablissement_code_uai,
    d.commune_nom,
    d.departement_code,
    d.academie_nom
from import_data d
join _filiere f on f.filiere_libelle = d.filiere_libelle
               and f.filiere_libelle_tres_abrege = d.filiere_libelle_tres_abrege
               and f.filiere_libelle_abrege = d.filiere_libelle_abrege
               and f.filiere_libelle_detaille_bis = d.filiere_libelle_detaille_bis;

-- SESSION
insert into _session (session_annee)
select distinct session_annee
from import_data;

-- MENTION BAC
insert into _mention_bac (libelle_mention)
values
('sans information'),
('sans mention'),
('assez bien'),
('bien'),
('très bien'),
('très bien avec félicitations');

-- TYPE BAC
insert into _type_bac (type_bac)
values
('general'),
('techno'),
('pro'),
('autres');

-- REGROUPEMENT
insert into _regroupement (libelle_regroupement)
select distinct regroupement_1
from import_data
where regroupement_1 is not null
  and regroupement_1 <> ''
union
select distinct regroupement_2
from import_data
where regroupement_2 is not null
  and regroupement_2 <> ''
union
select distinct regroupement_3
from import_data
where regroupement_3 is not null
  and regroupement_3 <> '';


-- ADMISSIONS GENERALITES
insert into _admissions_generalites (
    cod_aff_form,
    session_annee,
    selectivite,
    capacite,
    effectif_total_candidats,
    effectif_total_candidates
)
select distinct
    cod_aff_form,
    session_annee,
    selectivite,
    capacite,
    effectif_total_candidats,
    effectif_total_candidates
from import_data;

-- ADMISSIONS SELON TYPE NEO BAC
insert into _admissions_selon_type_neo_bac (
    cod_aff_form,
    session_annee,
    type_bac,
    effectif_candidat_neo_bac_classes
)
select distinct cod_aff_form, session_annee, 'general', effectif_candidat_neo_bac_classes_type_general
from import_data
union
select distinct cod_aff_form, session_annee, 'techno', effectif_candidat_neo_bac_classes_type_techno
from import_data
union
select distinct cod_aff_form, session_annee, 'pro', effectif_candidat_neo_bac_classes_type_pro
from import_data
union
select distinct cod_aff_form, session_annee, 'autres', effectif_candidat_classes_type_autres
from import_data;

-- EFFECTIF SELON MENTION
insert into _effectif_selon_mention (
    cod_aff_form,
    session_annee,
    libelle_mention,
    effectif_admis_neo_bac_selon_mention
)
select distinct cod_aff_form, session_annee, 'sans information', effectif_admis_neo_bac_selon_mention_type_mention_sans_info
from import_data
union
select distinct cod_aff_form, session_annee, 'sans mention', effectif_admis_neo_bac_selon_mention_type_mention_sans_mention
from import_data
union
select distinct cod_aff_form, session_annee, 'assez bien', effectif_admis_neo_bac_selon_mention_type_mention_assez_bien
from import_data
union
select distinct cod_aff_form, session_annee, 'bien', effectif_admis_neo_bac_selon_mention_type_mention_bien
from import_data
union
select distinct cod_aff_form, session_annee, 'très bien', effectif_admis_neo_bac_selon_mention_type_mention_tres_bien
from import_data
union
select distinct cod_aff_form, session_annee, 'très bien avec félicitations', effectif_admis_neo_bac_selon_mention_type_mention_tres_bien_fel
from import_data;

-- RANG DERNIER APPELE SELON REGROUPEMENT
insert into _rang_dernier_appele_selon_regroupement (
    cod_aff_form,
    session_annee,
    libelle_regroupement,
    rang_dernier_appele
)
select distinct cod_aff_form, session_annee, regroupement_1, rang_dernier_appele_groupe1
from import_data
where regroupement_1 is not null
  and regroupement_1 <> ''
  and rang_dernier_appele_groupe1 is not null
union
select distinct cod_aff_form, session_annee, regroupement_2, rang_dernier_appele_groupe2
from import_data
where regroupement_2 is not null
  and regroupement_2 <> ''
  and rang_dernier_appele_groupe2 is not null
union
select distinct cod_aff_form, session_annee, regroupement_3, rang_dernier_appele_groupe3
from import_data
where regroupement_3 is not null
  and regroupement_3 <> ''
  and rang_dernier_appele_groupe3 is not null;

-- ============================================================
-- 5) NETTOYAGE ET VALIDATION
-- ============================================================

drop table if exists import_data;

commit;
