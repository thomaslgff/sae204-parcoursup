"""
SAE 2.04 - Partie 3 : Analyse statistique
Population : tous les BUT Informatique de France (Parcoursup 2022)

Variable a expliquer (endogene)   : pourcentage d'admis filles
Variables explicatives            : effectif des candidats, taux d'acces,
                                     pourcentage d'admis boursiers
"""
import numpy as np
import pandas as pd
import matplotlib.pyplot as plt

# ====================================================================
# PARTIE A - Chargement et presentation des donnees
# ====================================================================
formationsDf = pd.read_csv("vue_BUT_informatique.csv")

print(formationsDf.head())
print("Nombre de formations dans la population :", len(formationsDf))

pourcentageFillesAr = formationsDf["Pct_admis_filles"].to_numpy()
effectifCandidatsAr = formationsDf["Effectif_candidats"].to_numpy()
tauxAccesAr = formationsDf["Taux_acces"].to_numpy()
pourcentageBoursiersAr = formationsDf["Pct_admis_boursiers"].to_numpy()

# ====================================================================
# PARTIE B - Representations graphiques
# ====================================================================

# Boite a moustache : comparaison des distributions
plt.figure()
plt.boxplot([pourcentageFillesAr, pourcentageBoursiersAr])
plt.xticks([1, 2], ["% admis filles", "% admis boursiers"])
plt.ylabel("Pourcentage (%)")
plt.title("Comparaison des distributions")
plt.savefig("boite_a_moustache.png")

# Nuage de points n°1 : effectif des candidats / % admis filles
plt.figure()
plt.scatter(effectifCandidatsAr, pourcentageFillesAr)
plt.xlabel("Effectif des candidats")
plt.ylabel("% admis filles")
plt.title("Effectif des candidats / % admis filles")
plt.savefig("nuage_effectif.png")

# Nuage de points n°2 : taux d'acces / % admis filles
plt.figure()
plt.scatter(tauxAccesAr, pourcentageFillesAr)
plt.xlabel("Taux d'acces (%)")
plt.ylabel("% admis filles")
plt.title("Taux d'acces / % admis filles")
plt.savefig("nuage_taux_acces.png")

# ====================================================================
# PARTIE C - Regression lineaire multiple (calcul matriciel)
# ====================================================================
# Modele : pourcentageFilles = a0 + a1*effectifCandidats + a2*tauxAcces + a3*pourcentageBoursiers

nombreFormations = len(formationsDf)
colonneDeUnAr = np.ones(nombreFormations)

matriceExplicativesAr = np.column_stack([
    colonneDeUnAr,
    effectifCandidatsAr,
    tauxAccesAr,
    pourcentageBoursiersAr,
])
vecteurEndogeneAr = pourcentageFillesAr

# Formule des moindres carres : a = (X'X)^-1 X'Y
matriceTransposeeAr = matriceExplicativesAr.T
produitAr = matriceTransposeeAr @ matriceExplicativesAr
produitInverseAr = np.linalg.inv(produitAr)
vecteurParametresAr = produitInverseAr @ matriceTransposeeAr @ vecteurEndogeneAr

print("Constante (a0)                         :", vecteurParametresAr[0])
print("Parametre effectif des candidats (a1)  :", vecteurParametresAr[1])
print("Parametre taux d'acces (a2)            :", vecteurParametresAr[2])
print("Parametre % admis boursiers (a3)       :", vecteurParametresAr[3])

# Valeurs predites par le modele et residus
valeursPrediteAr = matriceExplicativesAr @ vecteurParametresAr
residusAr = vecteurEndogeneAr - valeursPrediteAr

# ====================================================================
# PARTIE D - Coefficient de correlation multiple
# ====================================================================
moyenneEndogene = vecteurEndogeneAr.mean()

sommeCarresTotale = np.sum((vecteurEndogeneAr - moyenneEndogene) ** 2)
sommeCarresResidus = np.sum(residusAr ** 2)

coefficientDetermination = 1 - sommeCarresResidus / sommeCarresTotale
coefficientCorrelationMultiple = np.sqrt(coefficientDetermination)

print("Coefficient de determination (R2)        :", coefficientDetermination)
print("Coefficient de correlation multiple (R)   :", coefficientCorrelationMultiple)

plt.show()