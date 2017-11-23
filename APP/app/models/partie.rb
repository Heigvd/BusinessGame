class Partie < Script
  has_many :historiques, :dependent => :destroy
  has_many :impact_animateur, :dependent => :destroy

  #/** validations */
  validates_presence_of :annee_en_cours
  validates_presence_of :trimestre_en_cours
  validates_presence_of :coefficient_quantite_marche
  validates_presence_of :coefficient_prix

  validates_numericality_of :annee_en_cours, :only_integer => true
  validates_numericality_of :trimestre_en_cours, :only_integer => true
  
  # Fonction de classe; rend l'IMAGE LOGICIEL sur 1 marche, pour 1 annee et 1 trimestre, pour 1 partie et pour 1 equipe
  def rend_image_image_logiciel marche_id, nom_equipe, annee, trimestre
    return rend_image_choix marche_id, nom_equipe, annee, trimestre, I18n.t('donnees_partie.image_logicielle')
  end
  
  # Fonction de classe; rend l'IMAGE ANIMATEUR sur 1 marche, pour 1 annee et 1 trimestre, pour 1 partie et pour 1 equipe
  def rend_image_animateur marche_id, nom_equipe, annee, trimestre
    liste_unique_impact = ImpactAnimateur.where :partie_id => self.id, :marche_id => marche_id, :equipe => nom_equipe, :annee => annee, :trimestre => trimestre
    retour = liste_unique_impact[0].valeur
  end
  
  # Fonction de classe; rend l'IMAGE QUALITE PRODUIT sur 1 marche, pour 1 annee et 1 trimestre, pour 1 partie et pour 1 equipe
  def rend_image_qualite_produit marche_id, nom_equipe, annee, trimestre
    return rend_image_choix marche_id, nom_equipe, annee, trimestre, I18n.t('donnees_partie.qualite_produit')
  end
  
  # Fonction de classe; rend l'IMAGE INNOVATION PRODUIT sur 1 marche, pour 1 annee et 1 trimestre, pour 1 partie et pour 1 equipe
  def rend_image_innovation_produit marche_id, nom_equipe, annee, trimestre
    return rend_image_choix marche_id, nom_equipe, annee, trimestre, I18n.t('donnees_partie.degre_d_innovation')
  end
  
   
  # Fonction de classe; Rend l'image actuelle de l'entreprise sur 1 marche, pour 1 annee et 1 trimestre, pour 1 partie et pour 1 equipe
  def rend_image_actuelle_sur_marche marche_id, nom_equipe, annee, trimestre
    # note : nom_equipe == t('equipe.rouge')
    retour = 0
    retour += rend_image_image_logiciel marche_id, nom_equipe, annee, trimestre
    retour += rend_image_animateur marche_id, nom_equipe, annee, trimestre
    retour += rend_image_qualite_produit marche_id, nom_equipe, annee, trimestre
    retour += rend_image_innovation_produit marche_id, nom_equipe, annee, trimestre
    
    return retour
  end
  
  # Fonction de classe; rend l'image actuelle du domaine choisi sur 1 marche, pour 1 annee et 1 trimestre, pour 1 partie et pour 1 equipe
  def rend_image_choix marche_id, nom_equipe, annee, trimestre, domaine
    retour = 0

    # on verifie tous les effets pour la partie, le marche, l'annee et le trimestre
    # en premier, on liste tous les historique_action_evenement

    liste_historique_action_evenement = HistoriqueActionEvenement.where :partie_id => self.id, :nom_equipe => nom_equipe #, :annee => annee, :trimestre => trimestre
    for historique_action_evenement in liste_historique_action_evenement

      # Si l'historique est dans le futur, alors on passe au suivant
      if historique_action_evenement.annee > annee or (historique_action_evenement.annee == annee and historique_action_evenement.trimestre > trimestre) then
        next
      end

      liste_conactionevenhistoriqueactioneven = Conactionevenhistoriqueactioneven.where :historique_action_evenement_id => historique_action_evenement.id

      for conactionevenhistoriqueactioneven in liste_conactionevenhistoriqueactioneven
        liste_effet = Effet.where :action_evenement_id => conactionevenhistoriqueactioneven.action_evenement_id, :domaine => domaine
        # on parcourt les effets
        for effet in liste_effet

          # Determine le dernier annee/trimestre auquel s'applique l'effet
	  trimestre_e =  historique_action_evenement.trimestre + effet.nombre_de_trimestre
	  annee_e = historique_action_evenement.annee

          # Si trimestre effectif > 4 alors on change d'annee !
	  if trimestre_e > 4 then
	    annee_e = annee_e + trimestre_e / 4
	    trimestre_e = trimestre_e % 4
	  end

          # on check si l'effet est deja valide
	  if ((annee == historique_action_evenement.annee and trimestre > historique_action_evenement.trimestre) or annee > historique_action_evenement.annee) then
	    # on verifie que l'effet est encore valide
            if (annee < annee_e ) or (annee_e == annee and trimestre_e >= trimestre) then
              # pour chaque effet, on verifie qu'il impact le bon marche
              liste_unique = Conmarcheeffet.where :marche_id => marche_id, :effet_id => effet.id
              if liste_unique[0].nil? == false then
                retour += effet.valeur
              end
	    end
          end
        end
      end
    end
    
    return retour
  end
  
  # Fonction; permet d'avancer d'un trimestre
  def avancer_trimestre
    # on verifie si on est au trimestre 4, dans ce cas on avance d'une annee et on revient au trimestre 1
    if self.trimestre_en_cours == 4
      self.trimestre_en_cours = 1
      self.annee_en_cours = annee_en_cours + 1
      self.save
      # on s'occupe des renouvellements de commande, si on avance d'une annee
      # Pour chaque marche et equipe: Somme_vente_equipe (durant l'annee precedente) * taux de renouvellement de commande.
      for marche in self.marches
        for nom_equipe in [I18n.t('equipe.rouge'), I18n.t('equipe.jaune'), I18n.t('equipe.bleu'), I18n.t('equipe.noir')]
          total_vente = HistoriqueActionCommerciale.rend_total_vente self, marche.id, nom_equipe
          # si la somme des ventes est plus grand que 0...
          if total_vente > 0
            # on recupere le taux de renouvellement de commande pour le marche et l'annee en cours
            # si on a depasse le nb d'annee du scenario, alors on prend la derniere annee possible
            if self.annee_en_cours > self.nombre_annee
              annee_taux_de_r = self.nombre_annee
            else
              annee_taux_de_r = self.annee_en_cours
            end

            taux_r = Parametre.where :annee => annee_taux_de_r ,:marche_id => marche.id, :script_id => self.id, :nom => I18n.t('default_scenario.model_parametre_marche_annee.taux_de_renouvellement_de_commandes')
            # on cree le renouvellement de commande
            # tout d'abord on verifie que le taux ne soit pas a 0
            if taux_r[0].valeur != 0
              # on recupere la moyenne du marche (le prix)
              # si on a depasse le nb d'annee du scenario, alors on prend la derniere annee possible
              if self.annee_en_cours > self.nombre_annee
                annee_moyenne_du_m = self.nombre_annee
              else
                annee_moyenne_du_m = self.annee_en_cours
              end

	      delai_paiement = ParametreMarcheAnnee.where(:annee => annee_moyenne_du_m, :marche_id => marche.id, :script_id => self.id, :nom => I18n.t('default_scenario.model_parametre_marche_annee.delai_de_paiement_moyen'))[0].valeur

              liste_unique_inf = Parametre.where :annee => annee_moyenne_du_m, :marche_id => marche.id, :script_id => self.id, :nom => I18n.t('default_scenario.model_parametre_marche_annee.prix_inferieur')
              liste_unique_sup = Parametre.where :annee => annee_moyenne_du_m, :marche_id => marche.id, :script_id => self.id, :nom => I18n.t('default_scenario.model_parametre_marche_annee.prix_superieur')

              coeff_prix = self.coefficient_prix

	      prix_inf = liste_unique_inf[0].valeur * coeff_prix / 100.0
	      prix_sup = liste_unique_sup[0].valeur * coeff_prix / 100.0

              # note: on divise par 1'000 car prix unitaire
              moyenne_du_marche = ((prix_inf + prix_sup) / 2) / 1000
              # on retranche 10%, car pas de cout de pub/prosp
              moyenne_du_marche = moyenne_du_marche * 0.95

              quantite_vente_r = (taux_r[0].valeur * total_vente) / 100

              # on arrondit au millier
              quantite_vente_r = (((quantite_vente_r / 1000) + 0.5).to_i) * 1000

              # logger
              logger.info ' '
              logger.info 'moyenne_du_marche: ' + moyenne_du_marche.to_s
              #logger.info 'partie.coefficient_prix: ' + partie.coefficient_prix.to_s
	      logger.info "Prix [inf / sup] : #{prix_inf} / #{prix_sup}"
              logger.info 'total_vente: ' + total_vente.to_s
              logger.info 'taux_r[0].valeur: ' + taux_r[0].valeur.to_s
              logger.info 'quantite_vente_r: ' + quantite_vente_r.to_s
              logger.info ' '
              # on cree un nouvel historique_renouvellement, le prix_unitaire est la moyenne du marche
              # uniquement si la quantite_vente_r > 0
              if quantite_vente_r > 0
                h = HistoriqueRenouvellement.new :delai_de_livraison => 1.to_i, :delai_de_paiement => delai_paiement.to_i, :quantite => quantite_vente_r.to_i, :prix_unitaire => moyenne_du_marche.to_f, :nom_equipe => nom_equipe, :annee => self.annee_en_cours, :trimestre => self.trimestre_en_cours, :marche_id => marche.id, :partie_id => self.id
                h.save
              end
            end
          end
        end
      end
    else
      self.trimestre_en_cours = self.trimestre_en_cours + 1
      self.save
    end
  end
  
  # Fonction; permet de reculer d'un trimestre
  def reculer_trimestre
    # on verifie si on est au trimestre 1 an 1, dans ce cas on ne fait rien
    if self.trimestre_en_cours == 1 and self.annee_en_cours == 1
      # on ne fait rien
    else
      # on charge la liste des marches
      #liste_marche = Marche.where :script_id => partie.id
      # on verifie si on est au trimestre 1, dans ce cas on recule d'une annee et on passe au trimestre 4
      if self.trimestre_en_cours == 1
        self.trimestre_en_cours = 4
        self.annee_en_cours = self.annee_en_cours - 1
        self.save
        # on supprime les eventuels renouvellement de commande
        liste_historique_r = HistoriqueRenouvellement.where :partie_id => self.id, :annee => self.annee_en_cours + 1
        for historique_r in liste_historique_r
          HistoriqueRenouvellement.destroy historique_r.id
        end
      else
        self.trimestre_en_cours = self.trimestre_en_cours - 1
        self.save
      end
    end
  end
  
end # fin de Partie
