class HistoriqueActionCommerciale < HistoriqueVente
  
  # validations
  validates_presence_of :publicite
  validates_presence_of :prospection

  validates_numericality_of :publicite, :only_integer => true
  validates_numericality_of :prospection, :only_integer => true
  
  # Fonction; rend les actions commerciales pour une annee et une equipe
  def HistoriqueActionCommerciale.rendre_action_commerciale_annee_en_cours partie, annee, nom_equipe
    # on recherche tous les r. de c. de la partie pour l'annee
    liste_ac = HistoriqueActionCommerciale.where :partie_id => partie.id, :annee => annee, :nom_equipe => nom_equipe
    return liste_ac
  end
  
  # Fonction; Rend la somme des ventes pour 1 equipe, 1 marche, 1 annee
  def HistoriqueActionCommerciale.rend_somme_vente partie, marche_id, nom_equipe
    retour = 0
    # on s'occupe des actions commerciales
    liste_historique = HistoriqueActionCommerciale.where :marche_id => marche_id, :partie_id => partie.id, :nom_equipe => nom_equipe, :annee => partie.annee_en_cours - 1
    logger.info ' '
    logger.info 'liste_historique.size: ' + liste_historique.size.to_s
    logger.info ' '
    for historique in liste_historique
      retour += (historique.quantite * historique.prix_unitaire)
      logger.info ' '
      logger.info '-=avancer trimestre=-'
      logger.info 'total_quantite: ' + retour.to_s
      logger.info 'historique.quantite: ' + historique.quantite.to_s
      logger.info 'historique.prix_unitaire: ' + historique.prix_unitaire.to_s
      logger.info ' '
    end
    # on s'occupe ensuite des renouvellements de commande

    logger.info ' '
    logger.info 'quantite totale, equipe: ' + nom_equipe.to_s + ' marche: ' + marche_id.to_s + ' quantite: ' + retour.to_s
    logger.info ' '
    return retour
  end
  
  # Fonction; Rend la somme des ventes pour 1 equipe, 1 marche, 1 annee
  def HistoriqueActionCommerciale.rend_total_vente partie, marche_id, nom_equipe
    retour = 0
    # on s'occupe des actions commerciales
    liste_historique = HistoriqueActionCommerciale.where :marche_id => marche_id, :partie_id => partie.id, :nom_equipe => nom_equipe, :annee => partie.annee_en_cours - 1
    logger.info ' '
    logger.info 'liste_historique.size: ' + liste_historique.size.to_s
    logger.info ' '
    for historique in liste_historique
      if historique.annee > 0 then
        retour += historique.quantite
        logger.info ' '
        logger.info '-=avancer trimestre=-'
        logger.info 'total_quantite: ' + retour.to_s
        logger.info 'historique.quantite: ' + historique.quantite.to_s
        logger.info ' '
      end
    end
    # on s'occupe ensuite des renouvellements de commande

    logger.info ' '
    logger.info 'quantite totale, equipe: ' + nom_equipe.to_s + ' marche: ' + marche_id.to_s + ' quantite: ' + retour.to_s
    logger.info ' '
    return retour
  end
  
  # Fonction de Classe; Rend le prix de vente moyen pour le marche et la partie donnee, rend 0 si aucun vente effectue
  def HistoriqueActionCommerciale.rend_prix_de_vente_moyen partie_id, marche_id
    retour = 0

    liste_historique = HistoriqueActionCommerciale.where :marche_id => marche_id, :partie_id => partie_id
    if liste_historique.size > 0 then
      total_quantite = 0
      total_prix = 0
      for historique in liste_historique
        if historique.annee > 0 then
          total_quantite += historique.quantite
          total_prix += historique.quantite * historique.prix_unitaire
	end
      end

      if total_quantite != 0 and total_prix != 0 then
        retour = ((total_prix / total_quantite) * 1000.0)
      end
    end

    return retour
  end
  
  # Fonction; permet de creer une action commerciale...
  # Important: on la sauvegarde, et on la renvoie, mais afin d'eviter qu'elle soit valide, on la place a l'an 0
  def HistoriqueActionCommerciale.creer_action_commerciale partie, nom_equipe, marche, montant_pub, montant_prosp, montant_prix, montant_delai
    prix_unitaire = montant_prix.to_f / 1000.0
    quantite_vendue = HistoriqueActionCommerciale.rendre_quantite_vendue montant_pub, montant_prosp, prix_unitaire, montant_delai, partie, marche, nom_equipe
    
    delai_de_livraison = ParametreMarcheAnnee.where :script_id => partie.id, :marche_id => marche.id, :annee => partie.annee_en_cours, :nom => I18n.t('default_scenario.model_parametre_marche_annee.delai_de_livraison_moyen')
    delai_de_livraison = delai_de_livraison[0].valeur

    ac = HistoriqueActionCommerciale.new :partie_id => partie.id, :marche_id => marche.id, :nom_equipe => nom_equipe, :annee => 0.to_i, :trimestre => partie.trimestre_en_cours, :delai_de_livraison => delai_de_livraison.to_i, :delai_de_paiement => montant_delai.to_i, :quantite => quantite_vendue.to_i, :prix_unitaire => prix_unitaire.to_f, :publicite => montant_pub.to_i, :prospection => montant_prosp.to_i
    ac.save
 
    return ac
  end
  
  # Fonction; GROSSE FORMULE, rend la quantite vendue pour une action commerciale
  # les termes sont repris du document "formule Business Game"
  def HistoriqueActionCommerciale.rendre_quantite_vendue pub_offre, prosp_offre, prix_propose, delai_paiement, partie, marche, nom_equipe

    annee_courante = partie.annee_en_cours
    trimestre_courant = partie.trimestre_en_cours

    prix_propose = prix_propose * 1000

    quantite_moyenne = ParametreMarcheAnnee.where :script_id => partie.id, :marche_id => marche.id, :annee => annee_courante, :nom => I18n.t('default_scenario.model_parametre_marche_annee.quantite_moyenne')
    quantite_moyenne = quantite_moyenne[0].valeur


    #Effet alea
    taux_saisonnalite = ParametreMarcheAnneeTrimestre.where :script_id => partie.id, :marche_id => marche.id, :annee => annee_courante, :trimestre => trimestre_courant - 1, :nom => I18n.t('default_scenario.model_parametre_marche_annee_trimestre.taux_de_saisonnalite')
    taux_saisonnalite = taux_saisonnalite[0].valeur
    
    taux_alea = ParametreMarcheAnnee.where :script_id => partie.id, :marche_id => marche.id, :annee => annee_courante, :nom => I18n.t('default_scenario.model_parametre_marche_annee.taux_alea')
    taux_alea = taux_alea[0].valeur
    alea = 1.0 + (taux_alea.to_f * (rand(200) - 100).to_f)/100.0
    
    effet_alea = taux_saisonnalite.to_f / 25.0 * (alea.to_f)

    #effet_repartition_pub_prospection --------------------------------------------------
    
    if pub_offre + prosp_offre == 0
      effet_repartition_pub_prospection = 0.2
    else
      sensibilite_pub_prospection = ParametreMarcheAnnee.where :script_id => partie.id, :marche_id => marche.id, :annee => annee_courante, :nom => I18n.t('default_scenario.model_parametre_marche_annee.sensibilite_pub_prospection')
      sensibilite_pub_prospection = sensibilite_pub_prospection[0].valeur
      
      pourcent_pub_demandee = ParametreMarcheAnnee.where :script_id => partie.id, :marche_id => marche.id, :annee => annee_courante, :nom => I18n.t('default_scenario.model_parametre_marche_annee.pourcent_pub_demandee')
      pourcent_pub_demandee = pourcent_pub_demandee[0].valeur
      
      effet_repartition_pub_prospection = 1 - (sensibilite_pub_prospection.to_f / 100.0) * ((pourcent_pub_demandee.to_f / 100.0) - (pub_offre.to_f / (pub_offre + prosp_offre.to_f))).to_f.abs
    end

    if effet_repartition_pub_prospection < 0.2
      effet_repartition_pub_prospection = 0.2
    end

    #effet_budget_pub_prospection ------------------------------------------------------
 
    #Memoire pub prosp
    sensibilite_memoire_pub_prosp = ParametreMarcheAnnee.where :script_id => partie.id, :marche_id => marche.id, :annee => annee_courante, :nom => I18n.t('default_scenario.model_parametre_marche_annee.sensibilite_memoire_pub_prosp')
    sensibilite_memoire_pub_prosp = sensibilite_memoire_pub_prosp[0].valeur

    

    liste_historique_ac = HistoriqueActionCommerciale.where :partie_id => partie.id, :marche_id => marche.id, :nom_equipe => nom_equipe, :annee => annee_courante, :trimestre => trimestre_courant
    pub_offre_0_trimestre_avant = pub_offre
    prosp_offre_0_trimestre_avant = prosp_offre

    for historique_ac in liste_historique_ac
      if historique_ac.annee > 0 then
        pub_offre_0_trimestre_avant += historique_ac.publicite.to_f
        prosp_offre_0_trimestre_avant += historique_ac.prospection.to_f
      end
    end
    
    if trimestre_courant == 1 then 
      trim_m1 = 4
      annee_m1 = annee_courante - 1 
    else
      trim_m1 = trimestre_courant - 1
      annee_m1 = annee_courante
    end

    liste_historique_ac = HistoriqueActionCommerciale.where :partie_id => partie.id, :marche_id => marche.id, :nom_equipe => nom_equipe, :annee => annee_m1, :trimestre => trim_m1
    pub_offre_1_trimestre_avant = 0
    prosp_offre_1_trimestre_avant = 0
    for historique_ac in liste_historique_ac
      if historique_ac.annee > 0 then
        pub_offre_1_trimestre_avant += historique_ac.publicite.to_f
        prosp_offre_1_trimestre_avant += historique_ac.prospection.to_f
      end
    end


    if trim_m1 == 1 then
      trim_m2 = 4 
      annee_m2 = annee_m1 - 1
    else
      trim_m2 = trim_m1 -1 
      annee_m2 = annee_m1
    end

    liste_historique_ac = HistoriqueActionCommerciale.where :partie_id => partie.id, :marche_id => marche.id, :nom_equipe => nom_equipe, :annee => annee_m2, :trimestre => trim_m2
    pub_offre_2_trimestre_avant = 0
    prosp_offre_2_trimestre_avant = 0
    for historique_ac in liste_historique_ac
      if historique_ac.annee > 0 then
        pub_offre_2_trimestre_avant += historique_ac.publicite.to_f
        prosp_offre_2_trimestre_avant += historique_ac.prospection.to_f
      end
    end
 

    total_pub_prosp_offre_trois_derniers_trimestres = 0.06 * (pub_offre_0_trimestre_avant.to_f + prosp_offre_0_trimestre_avant.to_f) + 0.15 * (pub_offre_1_trimestre_avant.to_f + prosp_offre_1_trimestre_avant.to_f) + 0.06 * (pub_offre_2_trimestre_avant.to_f + prosp_offre_2_trimestre_avant.to_f)
    
    memoire_pub_prosp = (sensibilite_memoire_pub_prosp.to_f / 100.0) * total_pub_prosp_offre_trois_derniers_trimestres.to_f

    pourcent_pub_prosp_moyen = ParametreMarcheAnnee.where :script_id => partie.id, :marche_id => marche.id, :annee => annee_courante, :nom => I18n.t('default_scenario.model_parametre_marche_annee.pourcent_pub_prosp_moyen')
    pourcent_pub_prosp_moyen = pourcent_pub_prosp_moyen[0].valeur
    
    coeff_prix = partie.coefficient_prix.to_f / 100.0

    prix_inferieur = ParametreMarcheAnnee.where :script_id => partie.id, :marche_id => marche.id, :annee => annee_courante, :nom => I18n.t('default_scenario.model_parametre_marche_annee.prix_inferieur')
    prix_inferieur = prix_inferieur[0].valeur * coeff_prix
    
    prix_superieur = ParametreMarcheAnnee.where :script_id => partie.id, :marche_id => marche.id, :annee => annee_courante, :nom => I18n.t('default_scenario.model_parametre_marche_annee.prix_superieur')
    prix_superieur = prix_superieur[0].valeur * coeff_prix
    
    prix_moyen_accepte = (prix_inferieur.to_f + prix_superieur.to_f) / 2


    formule_1_part_1 = (pub_offre.to_f + prosp_offre.to_f + memoire_pub_prosp.to_f)
    formule_1_part_2 = (pourcent_pub_prosp_moyen.to_f / 100.0 * quantite_moyenne.to_f * prix_moyen_accepte.to_f / 1000.0).to_f
    formule_1 = formule_1_part_1 / formule_1_part_2.to_f
    
    ecretage_surplus_pub_prosp = 0

    if formule_1 > 1 then
      ecretage_surplus_pub_prosp = ParametreMarcheAnnee.where :script_id => partie.id, :marche_id => marche.id, :annee => annee_courante, :nom => I18n.t('default_scenario.model_parametre_marche_annee.ecretage_surplus_pub_prosp')
      ecretage_surplus_pub_prosp = ecretage_surplus_pub_prosp[0].valeur

      effet_budget_pub_prospection = 1 + ((1 - ecretage_surplus_pub_prosp.to_f / 100.0) * (formule_1.to_f - 1))
    else
      effet_budget_pub_prospection = formule_1.to_f

      if effet_budget_pub_prospection < 0.1
        effet_budget_pub_prospection = 0.1
      end
    end



    #effet_saturation ------------------------------------------------------------
    
    # ensemble des ventes de l’annee pour ce marche, pour toutes les equipes.
    # on charge l'ensemble des ventes de la partie, du marche et de l'annee en cours
    liste_historique_ac = HistoriqueActionCommerciale.where :partie_id => partie.id, :marche_id => marche.id, :annee => annee_courante
    total_vente = 0
    for historique_ac in liste_historique_ac
      if historique_ac.annee > 0 then
        total_vente += historique_ac.quantite.to_f
      end
    end
    
    marche_total_possible_annuel = ParametreMarcheAnnee.where :script_id => partie.id, :marche_id => marche.id, :annee => annee_courante, :nom => I18n.t('default_scenario.model_parametre_marche_annee.marche_total_possible_annuel')
    marche_total_possible_annuel = marche_total_possible_annuel[0].valeur * partie.coefficient_quantite_marche.to_f / 100.0

    # marche restant, marche_total_possible_annuel - total_vente
    marche_possible = marche_total_possible_annuel.to_f - total_vente.to_f

    # Le marche possible ne peut descendre en dessous de 10000
    marche_possible = 10000 if marche_possible < 10000

    
    saturation_inferieur = ParametreMarcheAnnee.where :script_id => partie.id, :marche_id => marche.id, :annee => annee_courante, :nom => I18n.t('default_scenario.model_parametre_marche_annee.saturation_inferieur')
    saturation_inferieur = saturation_inferieur[0].valeur
    

    
    borne_inferieur = marche_total_possible_annuel.to_f * (saturation_inferieur.to_f / 100.0)
    

    if total_vente > borne_inferieur
      saturation_superieur = ParametreMarcheAnnee.where :script_id => partie.id, :marche_id => marche.id, :annee => annee_courante, :nom => I18n.t('default_scenario.model_parametre_marche_annee.saturation_superieur')
      saturation_superieur = saturation_superieur[0].valeur
    
      borne_superieur = marche_total_possible_annuel.to_f * (saturation_superieur.to_f / 100.0)

      if (borne_superieur.to_f - borne_inferieur.to_f) != 0
        effet_saturation = (borne_superieur.to_f - total_vente.to_f) / (borne_superieur.to_f - borne_inferieur.to_f)
      else
        effet_saturation = 0.1
      end

      if effet_saturation < 0.1
        effet_saturation = 0.1
      end

    else
      effet_saturation = 1
    end



    #effet_prix --------------------------------------------------------------------------

    sensibilite_prix = ParametreMarcheAnnee.where :script_id => partie.id, :marche_id => marche.id, :annee => annee_courante, :nom => I18n.t('default_scenario.model_parametre_marche_annee.sensibilite_prix')
    sensibilite_prix = sensibilite_prix[0].valeur
    
    if prix_propose <= prix_inferieur then
      effet_prix = 1 + 0.4 * (sensibilite_prix.to_f / 100.0)
    elsif prix_propose <= prix_moyen_accepte then
      effet_prix = 1 + 0.4 * (sensibilite_prix.to_f / 100.0) * (prix_moyen_accepte.to_f - prix_propose.to_f) / (prix_moyen_accepte.to_f - prix_inferieur.to_f)
    elsif prix_propose <= prix_superieur
      effet_prix = 1 - 0.5 * (sensibilite_prix.to_f / 100.0) * (prix_propose.to_f - prix_moyen_accepte.to_f) / (prix_superieur.to_f - prix_moyen_accepte.to_f)
    else
      effet_prix = 0
    end



    #effet_delai_paiement ----------------------------------------------------------
    delai_paiement_moyen = ParametreMarcheAnnee.where :script_id => partie.id, :marche_id => marche.id, :annee => annee_courante, :nom => I18n.t('default_scenario.model_parametre_marche_annee.delai_de_paiement_moyen')
    delai_paiement_moyen = delai_paiement_moyen[0].valeur

    sensibilite_delai_paiement = ParametreMarcheAnnee.where :script_id => partie.id, :marche_id => marche.id, :annee => annee_courante, :nom => I18n.t('default_scenario.model_parametre_marche_annee.sensibilite_delai_paiement')
    sensibilite_delai_paiement = sensibilite_delai_paiement[0].valeur

    if delai_paiement > delai_paiement_moyen
      effet_delai_paiement = 1 + 0.15 * (sensibilite_delai_paiement.to_f / 100.0) * (delai_paiement.to_f - delai_paiement_moyen.to_f)
    else
      effet_delai_paiement = 1 + 0.20 * (sensibilite_delai_paiement.to_f / 100.0) * (delai_paiement.to_f - delai_paiement_moyen.to_f)
    end

    #effet_concurrence -----------------------------------------------------

    sensibilite_concurrence = ParametreMarcheAnnee.where :script_id => partie.id, :marche_id => marche.id, :annee => annee_courante, :nom => I18n.t('default_scenario.model_parametre_marche_annee.sensibilite_concurrence')
    sensibilite_concurrence = sensibilite_concurrence[0].valeur

    # le prix_moyen_marche est egale au prix moyen sur ce marche, cette annee pour toutes les equipes
    prix_moyen_marche = 0
    # on liste toutes les ventes
    liste_vente = HistoriqueActionCommerciale.where :partie_id => partie.id, :marche_id => marche.id
    quantite_total_effet_concurrence = 0

    unless liste_vente.nil? then
      for vente in liste_vente do
        if vente.annee > 0 then
          prix_moyen_marche += vente.quantite * vente.prix_unitaire
          quantite_total_effet_concurrence += vente.quantite
	  logger.info "Vente: #{vente.quantite} * #{vente.prix_unitaire}"
	end
      end

      if quantite_total_effet_concurrence != 0 then
        prix_moyen_marche = 1000*prix_moyen_marche.to_f / quantite_total_effet_concurrence.to_f
      else 
        prix_moyen_marche = 0
      end
    end
    
    if prix_moyen_marche == 0
      effet_concurrence = 1
    else
      effet_concurrence = 1 + ((sensibilite_concurrence.to_f / 100.0) * (1 - (prix_propose.to_f / prix_moyen_marche.to_f)))
       
      effet_concurrence = 2 if effet_concurrence > 2
      effet_concurrence = 0.1 if effet_concurrence < 0.1
    end

    # effet_image_logiciel  
    effet_image_logiciel = partie.rend_image_image_logiciel(marche.id, nom_equipe, annee_courante, trimestre_courant).to_f
    effet_image_logiciel_total = 1 + 0.10 * effet_image_logiciel.to_f


    effet_image_animateur = partie.rend_image_animateur(marche.id, nom_equipe, annee_courante, trimestre_courant).to_f
    effet_image_animateur_total = 1 + 0.10 * effet_image_animateur.to_f


    #effet_qualite_produit 
    sensibilite_qualite_produit = ParametreMarcheAnnee.where :script_id => partie.id, :marche_id => marche.id, :annee => annee_courante, :nom => I18n.t('default_scenario.model_parametre_marche_annee.sensibilite_qualite_produit')
    sensibilite_qualite_produit = sensibilite_qualite_produit[0].valeur

    sensibilite_innovation_produit = ParametreMarcheAnnee.where :script_id => partie.id, :marche_id => marche.id, :annee => annee_courante, :nom => I18n.t('default_scenario.model_parametre_marche_annee.sensibilite_innovation_produit')
    sensibilite_innovation_produit = sensibilite_innovation_produit[0].valeur


    #for trimestre in [1, 2, 3, 4]
    effet_qualite_produit = (partie.rend_image_qualite_produit marche.id, nom_equipe, annee_courante, trimestre_courant).to_f
    #end
    effet_qualite_produit_total = 1 + 0.05 * effet_qualite_produit.to_f * (sensibilite_innovation_produit.to_f / 100.0)

    #effet_innovation_produit     #for trimestre in [1, 2, 3, 4]
    effet_innovation_produit = partie.rend_image_innovation_produit(marche.id, nom_equipe, annee_courante, trimestre_courant).to_f
    #end

    effet_innovation_produit_total = 1 + 0.05 * effet_innovation_produit.to_f * (sensibilite_qualite_produit.to_f / 100.0)
    effet_image_equipe = effet_image_logiciel_total * effet_image_animateur_total * effet_qualite_produit_total * effet_innovation_produit_total


    # ---------------------------------------------------------------------------------------------------------------------------------
    quantite_vendue = quantite_moyenne * effet_alea.to_f * effet_repartition_pub_prospection.to_f * effet_budget_pub_prospection.to_f * effet_saturation.to_f * effet_prix.to_f * effet_delai_paiement.to_f * effet_concurrence.to_f * effet_image_equipe.to_f


    # etre sur de ne pas vendre des quantite astronomique
    if quantite_vendue > 2 * marche_possible then
      quantite_vendue = 2 * marche_possible 
    end
   

    # on passe en int et on passe en millier
    quantite_vendue = ((quantite_vendue / 1000.0).to_i) * 1000

    logger.info "Offre" 
    logger.info " pub/prospection: #{pub_offre}/#{prosp_offre}"
    logger.info " prix_propose   : #{prix_propose}"
    logger.info " delai          : #{delai_paiement}"
    logger.info ' '
    logger.info "Quantite moyenne: #{quantite_moyenne}\n"
    logger.info ' '
    logger.info "Effet Alea & Saisonalite :"
    logger.info " Saisonnalite    : #{taux_saisonnalite}"
    logger.info " Saisonnalite/25 : #{taux_saisonnalite.to_f / 25.0}"
    logger.info " Alea            : #{alea.to_f}"
    logger.info "=> #{effet_alea}"
    logger.info ' '
    logger.info "Effet repartition pub/prosp:"
    logger.info ' sensibilite_pub_prospection: ' + sensibilite_pub_prospection.to_s
    logger.info ' pourcent_pub_demandee: ' + pourcent_pub_demandee.to_s
    logger.info '=> ' + effet_repartition_pub_prospection.to_s
    logger.info ' '
    logger.info 'Effet budet publicite & prospection'
    logger.info '  pub   trimestre_courant : ' + pub_offre_1_trimestre_avant.to_s
    logger.info '  prosp trimestre_courant : ' + prosp_offre_1_trimestre_avant.to_s
    logger.info '  pub   1 trimestre avant : ' + pub_offre_1_trimestre_avant.to_s
    logger.info '  prosp 1 trimestre avant : ' + prosp_offre_1_trimestre_avant.to_s
    logger.info '  pub   2 trimestre avant : ' + pub_offre_2_trimestre_avant.to_s
    logger.info '  prosp 2 trimestre avant : ' + prosp_offre_2_trimestre_avant.to_s 
    logger.info '  total_pub_prosp_offre_trois_derniers_trimestres: ' + total_pub_prosp_offre_trois_derniers_trimestres.to_s
    logger.info '  sensibilite_memoire_pub_prosp: ' + sensibilite_memoire_pub_prosp.to_s
    logger.info '  memoire_pub_prosp: ' + memoire_pub_prosp.to_s
    logger.info '  pourcent_pub_prosp_moyen: ' + pourcent_pub_prosp_moyen.to_s
    logger.info "   (coeff prix: #{coeff_prix})"
    logger.info '  prix_inferieur: ' + prix_inferieur.to_s
    logger.info '  prix_superieur: ' + prix_superieur.to_s
    logger.info '  prix_moyen_accepte: ' + prix_moyen_accepte.to_s
    logger.info '  quantite_moyenne: ' + quantite_moyenne.to_s
    logger.info '  prix_moyen_accepte: ' + prix_moyen_accepte.to_s
    logger.info '  formule_1_part_1: ' + formule_1_part_1.to_s
    logger.info '  formule_1_part_2: ' + formule_1_part_2.to_s
    logger.info '  formule_1 (i.e. part1/part2): ' + formule_1.to_s
    logger.info '  ecretage_surplus_pub_prosp: ' + ecretage_surplus_pub_prosp.to_s
    logger.info "=> #{effet_budget_pub_prospection}"
    logger.info ' '
    logger.info 'Effet_saturation'
    logger.info '  total_vente: ' + total_vente.to_s
    logger.info '  marche_total_possible_annuel: ' + marche_total_possible_annuel.to_s
    logger.info '  saturation_inferieur: ' + saturation_inferieur.to_s
    logger.info '  borne_inferieur: ' + borne_inferieur.to_s
    logger.info '  borne_superieur: ' + borne_superieur.to_s
    logger.info '  saturation_superieur: ' + saturation_superieur.to_s
    logger.info "=> #{effet_saturation}"
    logger.info ' '
    logger.info "Effet Prix"
    logger.info "  sensibilite prix: #{sensibilite_prix}"
    logger.info '  prix_inferieur: ' + prix_inferieur.to_s
    logger.info '  prix_superieur: ' + prix_superieur.to_s
    logger.info '  prix_moyen_accepte: ' + prix_moyen_accepte.to_s
    logger.info "=> #{effet_prix}"
    logger.info ' '
    logger.info "Effet Delai"
    logger.info ' delai_paiement: ' + delai_paiement.to_s
    logger.info '  delai_paiement_moyen: ' + delai_paiement_moyen.to_s
    logger.info '  sensibilite_delai_paiement: ' + sensibilite_delai_paiement.to_s
    logger.info "=> #{effet_delai_paiement.to_s}"
    logger.info ' '
    logger.info 'Effet concurrence'
    logger.info '  sensibilite_concurrence: ' + sensibilite_concurrence.to_s
    logger.info '  prix_propose: ' + prix_propose.to_s
    logger.info '  prix_moyen_marche: ' + prix_moyen_marche.to_s
    logger.info "=>#{effet_concurrence.to_s}"
    logger.info ' '
    logger.info 'Image:'
    logger.info '  effet_image_logiciel_total: ' + effet_image_logiciel_total.to_s
    logger.info '  effet_image_animateur_total: ' + effet_image_animateur_total.to_s
    logger.info '  effet_qualite_produit_total: ' + effet_qualite_produit_total.to_s
    logger.info '  effet_innovation_produit_total: ' + effet_innovation_produit_total.to_s
    logger.info '=> ' + effet_image_equipe.to_s
    logger.info ' '
    logger.info 'FORMULE:'
    logger.info "Quantite Moyenne: #{quantite_moyenne}"
    logger.info "* effet alea & saisonnalite: #{effet_alea}"
    logger.info '* effet_repartition_pub_prospection: ' + effet_repartition_pub_prospection.to_s
    logger.info '* effet_budget_pub_prospection: ' + effet_budget_pub_prospection.to_s
    logger.info '* effet_saturation: ' + effet_saturation.to_s
    logger.info '* effet_prix: ' + effet_prix.to_s
    logger.info '* effet_delai_paiement: ' + effet_delai_paiement.to_s
    logger.info '* effet_concurrence: ' + effet_concurrence.to_s
    logger.info '* effet_image_equipe: ' + effet_image_equipe.to_s
    logger.info ' '
    logger.info '=> quantite_vendue: ' + quantite_vendue.to_s
    logger.info " (marche possible => #{marche_possible}"

    logger.info ' '

    return quantite_vendue
  end 
end 
