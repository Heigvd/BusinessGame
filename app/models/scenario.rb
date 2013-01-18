class Scenario < Script
  
  # Fonction; Cree un nouvel objet Scenario avec les valeurs de base et le sauvegarde en db
  def creer_scenario_par_defaut
    # on cree un tableau qui recencese si tout s'est bien passe
    result = Array.new
    #
    self.nom = I18n.t('default_scenario.model_scenario.default_scenario')
    self.nombre_annee = 3
    result[0] = self.save
    # creation des marches
    marche_national_particulier = Marche.new :marche_zone => I18n.t('default_scenario.divers.marche.national'), :marche_clientele => I18n.t('default_scenario.divers.marche.particulier'), :script_id => self.id
    result[1] = marche_national_particulier.save
    marche_national_entreprise = Marche.new :marche_zone => I18n.t('default_scenario.divers.marche.national'), :marche_clientele => I18n.t('default_scenario.divers.marche.entreprise'), :script_id => self.id
    result[2] = marche_national_entreprise.save
    marche_international_particulier = Marche.new :marche_zone => I18n.t('default_scenario.divers.marche.international'), :marche_clientele => I18n.t('default_scenario.divers.marche.particulier'), :script_id => self.id
    result[3] = marche_international_particulier.save
    marche_international_entreprise = Marche.new :marche_zone => I18n.t('default_scenario.divers.marche.international'), :marche_clientele => I18n.t('default_scenario.divers.marche.entreprise'), :script_id => self.id
    result[4] = marche_international_entreprise.save
    # creation des categories d'action
    categorie_qualite_produit_et_process = CategorieActionEvenement.new :nom => I18n.t('default_scenario.model_categorie_action.qualite_produit_et_process'), :est_une_action => true, :script_id => self.id
    result[5] = categorie_qualite_produit_et_process.save
    categorie_innovation_produit = CategorieActionEvenement.new :nom => I18n.t('default_scenario.model_categorie_action.innovation_produit'), :est_une_action => true, :script_id => self.id
    result[6] = categorie_innovation_produit.save
    categorie_amelioration_de_l_outil = CategorieActionEvenement.new :nom => I18n.t('default_scenario.model_categorie_action.amelioration_de_l_outil'), :est_une_action => true, :script_id => self.id
    result[7] = categorie_amelioration_de_l_outil.save
    categorie_amelioration_de_l_organisation = CategorieActionEvenement.new :nom => I18n.t('default_scenario.model_categorie_action.amelioration_de_l_organisation'), :est_une_action => true, :script_id => self.id
    result[8] = categorie_amelioration_de_l_organisation.save
    categorie_ameliorations_des_conditions_de_travail = CategorieActionEvenement.new :nom => I18n.t('default_scenario.model_categorie_action.ameliorations_des_conditions_de_travail'), :est_une_action => true, :script_id => self.id
    result[9] = categorie_ameliorations_des_conditions_de_travail.save
    categorie_formation_du_personnel = CategorieActionEvenement.new :nom => I18n.t('default_scenario.model_categorie_action.formation_du_personnel'), :est_une_action => true, :script_id => self.id
    result[10] = categorie_formation_du_personnel.save
    # creation des actions et de leur(s) effet(s) - qualite produit et process 1
    action_qualite_produit_et_process = ActionEvenement.new :nom => I18n.t('default_scenario.model_action.qualite_produit_et_process_01_nom'), :description => I18n.t('default_scenario.model_action.qualite_produit_et_process_01_description'), :categorie_action_evenement_id => categorie_qualite_produit_et_process.id
    result[11] = action_qualite_produit_et_process.save
    effet_01 = Effet.new :nom => I18n.t('default_scenario.model_effet.qualite_produit_et_process_01_nom'), :valeur => 2, :domaine => I18n.t('donnees_partie.qualite_produit'), :nombre_de_trimestre => 6, :action_evenement_id => action_qualite_produit_et_process.id
    effet_01.marches << marche_national_particulier
    effet_01.marches << marche_national_entreprise
    result[12] = effet_01.save
    # creation des actions et de leur(s) effet(s) - qualite produit et process 2
    action_qualite_produit_et_process_2 = ActionEvenement.new :nom => I18n.t('default_scenario.model_action.qualite_produit_et_process_02_nom'), :description => I18n.t('default_scenario.model_action.qualite_produit_et_process_02_description'), :categorie_action_evenement_id => categorie_qualite_produit_et_process.id
    result[13] = action_qualite_produit_et_process_2.save
    effet_02 = Effet.new :nom => I18n.t('default_scenario.model_effet.qualite_produit_et_process_02_nom'), :valeur => 5, :domaine => I18n.t('donnees_partie.qualite_produit'), :nombre_de_trimestre => 1, :action_evenement_id => action_qualite_produit_et_process_2.id
    effet_02.marches << marche_national_particulier
    result[14] = effet_02.save
    # creation des actions et de leur(s) effet(s) - innovation produit 1
    action_innovation_produit = ActionEvenement.new :nom => I18n.t('default_scenario.model_action.innovation_produit_01_nom'), :description => I18n.t('default_scenario.model_action.innovation_produit_01_description'), :categorie_action_evenement_id => categorie_innovation_produit.id
    result[15] = action_innovation_produit.save
    effet_03 = Effet.new :nom => I18n.t('default_scenario.model_effet.action_innovation_produit_nom'), :valeur => 3, :domaine => I18n.t('donnees_partie.qualite_produit'), :nombre_de_trimestre => 1, :action_evenement_id => action_innovation_produit.id
    effet_03.marches << marche_national_particulier
    effet_03.marches << marche_national_entreprise
    effet_03.marches << marche_national_particulier
    effet_03.marches << marche_international_entreprise
    result[16] = effet_03.save
    # creation des actions et de leur(s) effet(s) - innovation produit 2
    action_innovation_produit_2 = ActionEvenement.new :nom => I18n.t('default_scenario.model_action.innovation_produit_02_nom'), :description => I18n.t('default_scenario.model_action.innovation_produit_02_description'), :categorie_action_evenement_id => categorie_innovation_produit.id
    result[24] = action_innovation_produit_2.save
    effet_04 = Effet.new :nom => I18n.t('default_scenario.model_effet.action_innovation_produit_02_nom'), :valeur => 1, :domaine => I18n.t('donnees_partie.qualite_produit'), :nombre_de_trimestre => 9, :action_evenement_id => action_innovation_produit_2.id
    effet_04.marches << marche_national_particulier
    effet_04.marches << marche_international_particulier
    result[25] = effet_04.save
    # creation des actions et de leur(s) effet(s) - amelioration de l'outil 1
    action_amelioration_de_l_outil = ActionEvenement.new :nom => I18n.t('default_scenario.model_action.amelioration_de_l_outil_01_nom'), :description => I18n.t('default_scenario.model_action.amelioration_de_l_outil_01_description'), :categorie_action_evenement_id => categorie_amelioration_de_l_outil.id
    result[26] = action_amelioration_de_l_outil.save
    effet_05 = Effet.new :nom => I18n.t('default_scenario.model_effet.action_amelioration_de_l_outil_nom'), :valeur => (-2), :domaine => I18n.t('donnees_partie.image_logicielle'), :nombre_de_trimestre => 7, :action_evenement_id => action_amelioration_de_l_outil.id
    effet_05.marches << marche_national_particulier
    effet_05.marches << marche_national_entreprise
    effet_05.marches << marche_international_particulier
    effet_05.marches << marche_international_entreprise
    result[27] = effet_05.save
    # creation des actions et de leur(s) effet(s) - amelioration de l'outil 2
    action_amelioration_de_l_outil_2 = ActionEvenement.new :nom => I18n.t('default_scenario.model_action.amelioration_de_l_outil_02_nom'), :description => I18n.t('default_scenario.model_action.amelioration_de_l_outil_02_description'), :categorie_action_evenement_id => categorie_amelioration_de_l_outil.id
    result[28] = action_amelioration_de_l_outil_2.save
    effet_06 = Effet.new :nom => I18n.t('default_scenario.model_effet.action_amelioration_de_l_outil_02_nom'), :valeur => 1, :domaine => I18n.t('donnees_partie.image_logicielle'), :nombre_de_trimestre => 3, :action_evenement_id => action_amelioration_de_l_outil_2.id
    effet_06.marches << marche_national_particulier
    effet_06.marches << marche_national_entreprise
    effet_06.marches << marche_international_particulier
    effet_06.marches << marche_international_entreprise
    result[29] = effet_06.save
    # creation des actions et de leur(s) effet(s) - amelioration de l'organisation
    action_amelioration_de_l_organisation = ActionEvenement.new :nom => I18n.t('default_scenario.model_action.amelioration_de_l_organisation_01_nom'), :description => I18n.t('default_scenario.model_action.amelioration_de_l_organisation_01_description'), :categorie_action_evenement_id => categorie_amelioration_de_l_organisation.id
    result[30] = action_amelioration_de_l_organisation.save
    action_amelioration_de_l_organisation_2 = ActionEvenement.new :nom => I18n.t('default_scenario.model_action.amelioration_de_l_organisation_02_nom'), :description => I18n.t('default_scenario.model_action.amelioration_de_l_organisation_02_description'), :categorie_action_evenement_id => categorie_amelioration_de_l_organisation.id
    result[31] = action_amelioration_de_l_organisation_2.save
    # creation des actions et de leur(s) effet(s) - amelioration des conditions de travail 1
    action_ameliorations_des_conditions_de_travail = ActionEvenement.new :nom => I18n.t('default_scenario.model_action.ameliorations_des_conditions_de_travail_01_nom'), :description => I18n.t('default_scenario.model_action.ameliorations_des_conditions_de_travail_01_description'), :categorie_action_evenement_id => categorie_ameliorations_des_conditions_de_travail.id
    result[32] = action_ameliorations_des_conditions_de_travail.save
    effet_07 = Effet.new :nom => I18n.t('default_scenario.model_effet.action_ameliorations_des_conditions_de_travail_nom'), :valeur => 1, :domaine => I18n.t('donnees_partie.image_logicielle'), :nombre_de_trimestre => 3, :action_evenement_id => action_ameliorations_des_conditions_de_travail.id
    effet_07.marches << marche_national_particulier
    effet_07.marches << marche_national_entreprise
    effet_07.marches << marche_international_particulier
    effet_07.marches << marche_international_entreprise
    result[33] = effet_07.save
    # creation des actions et de leur(s) effet(s) - amelioration des conditions de travail 2
    effet_08 = Effet.new :nom => I18n.t('default_scenario.model_effet.action_ameliorations_des_conditions_de_travail_02_nom'), :valeur => 1, :domaine => I18n.t('donnees_partie.qualite_produit'), :nombre_de_trimestre => 3, :action_evenement_id => action_ameliorations_des_conditions_de_travail.id
    effet_08.marches << marche_national_particulier
    effet_08.marches << marche_national_entreprise
    effet_08.marches << marche_international_particulier
    effet_08.marches << marche_international_entreprise
    result[34] = effet_08.save
    # creation des actions et de leur(s) effet(s) - formation du personnel
    action_formation_du_personnel = ActionEvenement.new :nom => I18n.t('default_scenario.model_action.formation_du_personnel_01_nom'), :description => I18n.t('default_scenario.model_action.formation_du_personnel_01_description'), :categorie_action_evenement_id => categorie_formation_du_personnel.id
    result[35] = action_formation_du_personnel.save
    # creation des categories d'evenement
    categorie_technique_evenement = CategorieActionEvenement.new :nom => I18n.t('default_scenario.model_categorie_evenement.technique'), :est_une_action => false, :script_id => self.id
    result[36] = categorie_technique_evenement.save
    categorie_sociale_evenement = CategorieActionEvenement.new :nom => I18n.t('default_scenario.model_categorie_evenement.sociale'), :est_une_action => false, :script_id => self.id
    result[37] = categorie_sociale_evenement.save
    categorie_organisationnel_evenement = CategorieActionEvenement.new :nom => I18n.t('default_scenario.model_categorie_evenement.organisationnel'), :est_une_action => false, :script_id => self.id
    result[38] = categorie_organisationnel_evenement.save
    categorie_commerciale_evenement = CategorieActionEvenement.new :nom => I18n.t('default_scenario.model_categorie_evenement.commerciale'), :est_une_action => false, :script_id => self.id
    result[39] = categorie_commerciale_evenement.save
    # creation des evenements et de leur(s) effet(s) - evenement technique
    evenement_technique = ActionEvenement.new :nom => I18n.t('default_scenario.model_evenement.technique_01_nom'), :description => I18n.t('default_scenario.model_evenement.technique_01_description'), :categorie_action_evenement_id => categorie_technique_evenement.id
    result[40] = evenement_technique.save
    evenement_technique_2 = ActionEvenement.new :nom => I18n.t('default_scenario.model_evenement.technique_02_nom'), :description => I18n.t('default_scenario.model_evenement.technique_02_description'), :categorie_action_evenement_id => categorie_technique_evenement.id
    result[41] = evenement_technique_2.save
    # creation des evenements et de leur(s) effet(s) - evenement sociale
    evenement_sociale = ActionEvenement.new :nom => I18n.t('default_scenario.model_evenement.sociale_01_nom'), :description => I18n.t('default_scenario.model_evenement.sociale_01_description'), :categorie_action_evenement_id => categorie_sociale_evenement.id
    result[42] = evenement_sociale.save
    effet_sociale = Effet.new :nom => I18n.t('default_scenario.model_effet.sociale_01_nom'), :valeur => (-2), :domaine => I18n.t('donnees_partie.qualite_produit'), :nombre_de_trimestre => 2, :action_evenement_id => evenement_sociale.id
    effet_sociale.marches << marche_national_entreprise
    effet_sociale.marches << marche_international_entreprise
    result[43] = effet_sociale.save
    evenement_sociale_2 = ActionEvenement.new :nom => I18n.t('default_scenario.model_evenement.sociale_02_nom'), :description => I18n.t('default_scenario.model_evenement.sociale_02_description'), :categorie_action_evenement_id => categorie_sociale_evenement.id
    result[44] = evenement_sociale_2.save
    # creation des evenements et de leur(s) effet(s) - evenement organisationnel
    evenement_organisationnel = ActionEvenement.new :nom => I18n.t('default_scenario.model_evenement.organisationnel_01_nom'),  :description =>I18n.t('default_scenario.model_evenement.organisationnel_01_description'), :categorie_action_evenement_id => categorie_organisationnel_evenement.id
    result[45] = evenement_organisationnel.save
    evenement_organisationnel_2 = ActionEvenement.new :nom => I18n.t('default_scenario.model_evenement.organisationnel_02_nom'), :description => I18n.t('default_scenario.model_evenement.organisationnel_02_description'), :categorie_action_evenement_id => categorie_organisationnel_evenement.id
    result[46] = evenement_organisationnel_2.save
    # creation des evenements et de leur(s) effet(s) - evenement commerciale
    evenement_commerciale = ActionEvenement.new :nom => I18n.t('default_scenario.model_evenement.commerciale_01_nom'), :description => I18n.t('default_scenario.model_evenement.commerciale_01_description'), :categorie_action_evenement_id => categorie_commerciale_evenement.id
    result[47] = evenement_commerciale.save
    evenement_commerciale_2 = ActionEvenement.new :nom => I18n.t('default_scenario.model_evenement.commerciale_02_nom'), :description => I18n.t('default_scenario.model_evenement.commerciale_02_description'), :categorie_action_evenement_id => categorie_commerciale_evenement.id
    result[48] = evenement_commerciale_2.save
    # creation du parametre par annee - temps de decision
    result[49] = self.creer_parametre_annee_2 I18n.t('default_scenario.model_parametre_annee.temps_de_decision'), [180, 180, 180]
    # creation d'un tableau contenant les marches, utile pour plus tard
    tableau_marche = [marche_national_particulier, marche_national_entreprise, marche_international_particulier, marche_international_entreprise]
    # creation du parametre par marche et annee - cout du transport
    tableau_valeur_toute_annee = [60, 60, 60]
    tableau_tableau_valeur = [tableau_valeur_toute_annee, tableau_valeur_toute_annee, tableau_valeur_toute_annee, tableau_valeur_toute_annee]
    result[50] = self.creer_parametre_marche_annee_2 I18n.t('default_scenario.model_parametre_marche_annee.cout_du_transport'), tableau_marche, tableau_tableau_valeur
    # creation du parametre par marche et annee - delai de livraison moyen
    tableau_valeur_toute_annee = [1, 1, 1]
    tableau_tableau_valeur = [tableau_valeur_toute_annee, tableau_valeur_toute_annee, tableau_valeur_toute_annee, tableau_valeur_toute_annee]
    result[51] = self.creer_parametre_marche_annee_2 I18n.t('default_scenario.model_parametre_marche_annee.delai_de_livraison_moyen'), tableau_marche, tableau_tableau_valeur
    # creation du parametre par marche et annee - delai de paiement moyen
    tableau_valeur_toute_annee = [0, 0, 0]
    tableau_tableau_valeur = [tableau_valeur_toute_annee, tableau_valeur_toute_annee, tableau_valeur_toute_annee, tableau_valeur_toute_annee]
    result[52] = self.creer_parametre_marche_annee_2 I18n.t('default_scenario.model_parametre_marche_annee.delai_de_paiement_moyen'), tableau_marche, tableau_tableau_valeur
    # creation du parametre par marche et annee - Ecretage_surplus_pub_prosp
    tableau_valeur_toute_annee = [10, 10, 10]
    tableau_tableau_valeur = [tableau_valeur_toute_annee, tableau_valeur_toute_annee, tableau_valeur_toute_annee, tableau_valeur_toute_annee]
    result[53] = self.creer_parametre_marche_annee_2 I18n.t('default_scenario.model_parametre_marche_annee.ecretage_surplus_pub_prosp'), tableau_marche, tableau_tableau_valeur
    # creation du parametre par marche et annee - marche total possible annuel
    tableau_valeur_toute_annee = [100000, 100000, 100000]
    tableau_tableau_valeur = [tableau_valeur_toute_annee, tableau_valeur_toute_annee, tableau_valeur_toute_annee, tableau_valeur_toute_annee]
    result[54] = self.creer_parametre_marche_annee_2 I18n.t('default_scenario.model_parametre_marche_annee.marche_total_possible_annuel'), tableau_marche, tableau_tableau_valeur
    # creation du parametre par marche et annee - prix_inferieur
    tableau_valeur_toute_annee = [800, 800, 800]
    tableau_tableau_valeur = [tableau_valeur_toute_annee, tableau_valeur_toute_annee, tableau_valeur_toute_annee, tableau_valeur_toute_annee]
    result[55] = self.creer_parametre_marche_annee_2 I18n.t('default_scenario.model_parametre_marche_annee.prix_inferieur'), tableau_marche, tableau_tableau_valeur
    # creation du parametre par marche et annee - prix_superieur
    tableau_valeur_toute_annee = [1200, 1200, 1200]
    tableau_tableau_valeur = [tableau_valeur_toute_annee, tableau_valeur_toute_annee, tableau_valeur_toute_annee, tableau_valeur_toute_annee]
    result[56] = self.creer_parametre_marche_annee_2 I18n.t('default_scenario.model_parametre_marche_annee.prix_superieur'), tableau_marche, tableau_tableau_valeur
    # creation du parametre par marche et annee - quantite moyenne
    tableau_valeur_toute_annee = [10000, 10000, 10000]
    tableau_tableau_valeur = [tableau_valeur_toute_annee, tableau_valeur_toute_annee, tableau_valeur_toute_annee, tableau_valeur_toute_annee]
    result[57] = self.creer_parametre_marche_annee_2 I18n.t('default_scenario.model_parametre_marche_annee.quantite_moyenne'), tableau_marche, tableau_tableau_valeur
    # creation du parametre par marche et annee - saturation_inferieur
    tableau_valeur_toute_annee = [80, 80, 80]
    tableau_tableau_valeur = [tableau_valeur_toute_annee, tableau_valeur_toute_annee, tableau_valeur_toute_annee, tableau_valeur_toute_annee]
    result[58] = self.creer_parametre_marche_annee_2 I18n.t('default_scenario.model_parametre_marche_annee.saturation_inferieur'), tableau_marche, tableau_tableau_valeur
    # creation du parametre par marche et annee - saturation_superieur
    tableau_valeur_toute_annee = [120, 120, 120]
    tableau_tableau_valeur = [tableau_valeur_toute_annee, tableau_valeur_toute_annee, tableau_valeur_toute_annee, tableau_valeur_toute_annee]
    result[59] = self.creer_parametre_marche_annee_2 I18n.t('default_scenario.model_parametre_marche_annee.saturation_superieur'), tableau_marche, tableau_tableau_valeur
    # definition des valeurs des sensibilites
    tableau_valeur_sensibilite_toute_annee = [100, 100, 100]
    tableau_tableau_sensibilite = [tableau_valeur_sensibilite_toute_annee, tableau_valeur_sensibilite_toute_annee, tableau_valeur_sensibilite_toute_annee, tableau_valeur_sensibilite_toute_annee]
    # creation du parametre par marche et annee - sensibilite pub/prospection
    result[60] = self.creer_parametre_marche_annee_2 I18n.t('default_scenario.model_parametre_marche_annee.sensibilite_pub_prospection'), tableau_marche, tableau_tableau_sensibilite
    # creation du parametre par marche et annee - sensibilite_concurrence
    result[61] = self.creer_parametre_marche_annee_2 I18n.t('default_scenario.model_parametre_marche_annee.sensibilite_concurrence'), tableau_marche, tableau_tableau_sensibilite
    # creation du parametre par marche et annee - sensibilite_delai_paiement
    result[62] = self.creer_parametre_marche_annee_2 I18n.t('default_scenario.model_parametre_marche_annee.sensibilite_delai_paiement'), tableau_marche, tableau_tableau_sensibilite
    # creation du parametre par marche et annee - sensibilite_innovation_produit
    result[63] = self.creer_parametre_marche_annee_2 I18n.t('default_scenario.model_parametre_marche_annee.sensibilite_innovation_produit'), tableau_marche, tableau_tableau_sensibilite
    # creation du parametre par marche et annee - sensibilite_prix
    result[64] = self.creer_parametre_marche_annee_2 I18n.t('default_scenario.model_parametre_marche_annee.sensibilite_prix'), tableau_marche, tableau_tableau_sensibilite
    # creation du parametre par marche et annee - sensibilite_memoire_pub_prosp
    result[65] = self.creer_parametre_marche_annee_2 I18n.t('default_scenario.model_parametre_marche_annee.sensibilite_memoire_pub_prosp'), tableau_marche, tableau_tableau_sensibilite
    # creation du parametre par marche et annee - sensibilite_qualite_produit
    result[66] = self.creer_parametre_marche_annee_2 I18n.t('default_scenario.model_parametre_marche_annee.sensibilite_qualite_produit'), tableau_marche, tableau_tableau_sensibilite
    # creation du parametre par marche et annee - taux d'alea
    tableau_valeur_toute_annee = [0, 0, 0]
    tableau_tableau_valeur = [tableau_valeur_toute_annee, tableau_valeur_toute_annee, tableau_valeur_toute_annee, tableau_valeur_toute_annee]
    result[67] = self.creer_parametre_marche_annee_2 I18n.t('default_scenario.model_parametre_marche_annee.taux_alea'), tableau_marche, tableau_tableau_valeur
    # creation du parametre par marche et annee - Taux de renouvellement de commandes
    tableau_valeur_toute_annee = [20, 20, 20]
    tableau_tableau_valeur = [tableau_valeur_toute_annee, tableau_valeur_toute_annee, tableau_valeur_toute_annee, tableau_valeur_toute_annee]
    result[68] = self.creer_parametre_marche_annee_2 I18n.t('default_scenario.model_parametre_marche_annee.taux_de_renouvellement_de_commandes'), tableau_marche, tableau_tableau_valeur
    # creation du parametre par marche et annee - % Pub demandee
    tableau_valeur_toute_annee = [50, 50, 50]
    tableau_tableau_valeur = [tableau_valeur_toute_annee, tableau_valeur_toute_annee, tableau_valeur_toute_annee, tableau_valeur_toute_annee]
    result[69] = self.creer_parametre_marche_annee_2 I18n.t('default_scenario.model_parametre_marche_annee.pourcent_pub_demandee'), tableau_marche, tableau_tableau_valeur
    # creation du parametre par marche et annee - %_pub_prosp_moyen
    tableau_valeur_toute_annee = [15, 15, 15]
    tableau_tableau_valeur = [tableau_valeur_toute_annee, tableau_valeur_toute_annee, tableau_valeur_toute_annee, tableau_valeur_toute_annee]
    result[70] = self.creer_parametre_marche_annee_2 I18n.t('default_scenario.model_parametre_marche_annee.pourcent_pub_prosp_moyen'), tableau_marche, tableau_tableau_valeur
    # creation du parametre par marche, annee et trimestre - Taux de saisonnalite
    tableau_valeur_toute_annee = [25, 25, 25]
    tableau_tableau_tout_marche = [tableau_valeur_toute_annee, tableau_valeur_toute_annee, tableau_valeur_toute_annee, tableau_valeur_toute_annee]
    tableau_tableau_tableau_valeur = [tableau_tableau_tout_marche, tableau_tableau_tout_marche, tableau_tableau_tout_marche, tableau_tableau_tout_marche]
    result[71] = self.creer_parametre_marche_annee_trimestre I18n.t('default_scenario.model_parametre_marche_annee_trimestre.taux_de_saisonnalite'), tableau_marche, tableau_tableau_tableau_valeur
    # on verifie que tout se soit bien passe
    retour = true
    for r in result
      if r.nil? == false
        if r == false
          retour = false
        end
      end
    end
    #
    return retour
  end
  
end # fin de Scenario
