class Script < ActiveRecord::Base
  has_many :marches, :dependent => :destroy
  has_many :categorie_action_evenements, :dependent => :destroy
  has_many :parametres, :dependent => :destroy

  #/** validations */
  validates_presence_of :nom
  validates_presence_of :nombre_annee

  validates_numericality_of :nombre_annee, :only_integer => true

  Script::COPY_ERROR = "Error while copying scenario"
  
  # Fonction; Permet de creer et sauvegarder un parametre par marche, annee et trimestre
  # note : le nombre d'annee est fonction du nombre de tableau_valeur dans tableau_tableau_valeur
  # exemple : nom_parametre = "taux de saisonnalite"
  # exemple : tableau_marche = [objet_marche_national_particulier, objet_marche_national_entreprise, objet_marche_international_particulier ,objet_marche_international_entreprise]
  # exemple : tableau_tableau_tableau_valeur = [tableau_tableau_trimestre1, tableau_tableau_trimestre2, tableau_tableau_trimestre3, tableau_tableau_trimestre4]
  # exemple : tableau_tableau_trimestre1 = [tableau_valeur_marche1, tableau_valeur_marche2, tableau_valeur_marche3, tableau_valeur_marche4]
  # exemple : tableau_valeur_marche1 = [0.25, 0.25, 0.25]
  def creer_parametre_marche_annee_trimestre nom_parametre, tableau_marche, tableau_tableau_tableau_valeur
    trimestre = 0
    for tableau_tableau_trimestre in tableau_tableau_tableau_valeur
      result = self.creer_parametre_marche_annee nom_parametre, tableau_marche, tableau_tableau_trimestre, trimestre, false, false
      trimestre += 1
    end
    return result
  end

  # Fonction; Copie de la fonction du meme nom, version allege pour marche et annee uniquement
  def creer_parametre_marche_annee_2 nom_parametre, tableau_marche, tableau_tableau_valeur
    return self.creer_parametre_marche_annee nom_parametre, tableau_marche, tableau_tableau_valeur, nil, false, true
  end

  # Fonction; Permet de creer et sauvegarder un parametre par marche et annee
  # note : le nombre d'annee est fonction du nombre de tableau_valeur dans tableau_tableau_valeur
  # exemple : nom_parametre = "cout du transport"
  # exemple : tableau_marche = [objet_marche_national_particulier, objet_marche_national_entreprise, objet_marche_international_particulier ,objet_marche_international_entreprise]
  # exemple : tableau_tableau_valeur = [tableau_valeur_marche1, tableau_valeur_marche2, tableau_valeur_marche3, tableau_valeur_marche4]
  # exemple : tableau_valeur_marche1 = [60, 60, 60]
  def creer_parametre_marche_annee nom_parametre, tableau_marche, tableau_tableau_valeur, eventuel_trimestre, est_par_annee, est_par_annee_marche
    marche_number = 0
    for marche in tableau_marche
      result = self.creer_parametre_annee nom_parametre, tableau_tableau_valeur[marche_number], marche, eventuel_trimestre, est_par_annee, est_par_annee_marche
      marche_number += 1
    end
    return result
  end

  # Fonction; Copie de la fonction du meme nom, version allege pour annee uniquement
  def creer_parametre_annee_2 nom_parametre, tableau_valeur
    return self.creer_parametre_annee nom_parametre, tableau_valeur, nil, nil, true, false
  end

  # Fonction; Permet de creer et sauvegarder un parametre par annee, par marche/annee ou par marche/annee/trimestre
  # exemple : nom_parametre = "temps de decision"
  # exemple : tableau_valeur = [180, 180, 180]
  def creer_parametre_annee nom_parametre, tableau_valeur, eventuel_marche, eventuel_trimestre, est_par_annee, est_par_annee_marche
    annee = 1
    for valeur in tableau_valeur
      if est_par_annee
      p = ParametreAnnee.new :nom => nom_parametre, :annee => annee, :valeur => valeur, :script_id => self.id
      result = p.save
      elsif est_par_annee_marche
      p = ParametreMarcheAnnee.new :nom => nom_parametre, :annee => annee, :valeur => valeur, :marche_id => eventuel_marche.id, :script_id => self.id
      result = p.save
      else
      p = ParametreMarcheAnneeTrimestre.new :nom => nom_parametre, :annee => annee, :valeur => valeur, :trimestre => eventuel_trimestre, :marche_id => eventuel_marche.id, :script_id => self.id
      result = p.save
      end
      annee += 1
    end
    return result
  end

  # Fonction; Permet de changer le nombre d'annee d'un scenario
  def changer_nombre_annee nb_annee
    if self.nombre_annee > nb_annee
      # on enleve des annees
      self.enlever_nombre_annee(self.nombre_annee - nb_annee)
      result = "false"
    else
      # on ajoute des annees
      result = self.ajouter_nombre_annee(nb_annee - self.nombre_annee)
    end
    return result
  end

  # Fonction; Si on enleve X annees, on va supprimer des parametres du scenario pour chaque annee
  def enlever_nombre_annee nb
    # on n'enleve pas d'annee a une partie ou un scenario, c'est un non-sens
  end

  # Fonction; Si on ajoute X annees, on va dupliquer des parametres du scenario pour chaque annee
  def ajouter_nombre_annee nb
    while nb > 0 do
      # d'abord les parametres par annee
      result_a = Array.new
      boucle = 0
      liste_nom_p_a = self.obtenir_liste_nom ParametreAnnee.find_all_by_script_id self.id
      for nom in liste_nom_p_a
        result_a[boucle] = self.dupliquer_derniere_annee nom, 1, self.nombre_annee
        boucle += 1
      end
      # d'abord les parametres par marche et annee
      result_m_a = Array.new
      boucle = 0
      liste_nom_p_m_a =  self.obtenir_liste_nom ParametreMarcheAnnee.find_all_by_script_id self.id
      for nom in liste_nom_p_m_a
        result_m_a[boucle] = self.dupliquer_derniere_annee nom, 2, self.nombre_annee
        boucle += 1
      end
      # d'abord les parametres par marche, annee et trimestre
      result_m_a_t = Array.new
      boucle = 0
      liste_nom_p_m_a_t =  self.obtenir_liste_nom ParametreMarcheAnneeTrimestre.find_all_by_script_id self.id
      for nom in liste_nom_p_m_a_t
        result_m_a_t[boucle] = self.dupliquer_derniere_annee nom, 3, self.nombre_annee
        boucle += 1
      end
      #
      self.nombre_annee += 1
      nb -= 1
      # si le script est une partie, on rajoute 1 an pour le tableau Impactanimateur
      logger.info ' '
      logger.info 'self.class.name: ' + self.class.name
      logger.info ' '
      if self.class.name == "Partie"
        self.ajouter_impact_animateur_un_an self.nombre_annee
      end
    end
    # on verifie que tout se soit bien passe
    retour = true
    for r in result_a
      if r == false
        retour = false
      end
    end
    for r in result_m_a
      if r == false
        retour = false
      end
    end
    for r in result_m_a_t
      if r == false
        retour = false
      end
    end
    #
    return retour
  end

  # Fonction; Duplique la derniere annee d'un parametre dont on a donne le nom et le type
  def dupliquer_derniere_annee nom_parametre, type_parametre, nb_annee
    if type_parametre == 1
    liste_parametre_cible = ParametreAnnee.where :script_id => self.id, :nom => nom_parametre, :annee => nb_annee
    elsif type_parametre == 2
    liste_parametre_cible = ParametreMarcheAnnee.where :script_id => self.id, :nom => nom_parametre, :annee => nb_annee
    else
    liste_parametre_cible = ParametreMarcheAnneeTrimestre.where :script_id => self.id, :nom => nom_parametre, :annee => nb_annee
    end
    for parametre_cible in liste_parametre_cible
      p = parametre_cible.clone
      p.annee = nb_annee + 1
      result = p.save
    end
    return result
  end

  # Fonction; Trie un tableau de donnees brut pour en extraire tous les noms
  # recoit un tableau de donnees brut de type Parametre (ParametreAnne, ParametreMarcheAnnee, ParametreMarcheAnneeTrimestre)
  # renvoit un tableau de nom
  def obtenir_liste_nom tableau_donnees
    retour = Array.new
    #
    i = 0
    for donnees in tableau_donnees
      est_dans_retour = false
      for donnees_retour in retour
        if donnees.nom.eql? donnees_retour
        est_dans_retour = true
        end
      end
      if est_dans_retour == false
      retour[i] = donnees.nom
      i += 1
      end
    end
    #
    return retour
  end

  # Fonction; Permet de copier un script et tout ses objets (uniquement scenario, pas partie)
  def me_cloner_completement
    # on clone le script, on lui change son nom et on le sauve, ce qui nous permet d'obtenir un id
    new_scenario = self.clone
    new_scenario.generer_nom_aleatoire
    new_scenario.save


    # To map old marche id with new ones
    marches = {}
    for marche in self.marches
      new_marche = marche.clone
      new_marche.script_id = new_scenario.id
      unless new_marche.save then
        new_scenario.destroy
        raise Script::COPY_ERROR
      end
      marches[marche.id] = new_marche.id
    end

    if self.marches.length != new_scenario.marches.length then
      new_scenario.destroy
      raise "Marche fails"
    end

    for parametre in self.parametres do
      new_parametre = parametre.clone

      logger.info "parametre: #{parametre.marche_id}"

      new_parametre.marche_id = marches[parametre.marche_id]
      new_parametre.script_id = new_scenario.id

      unless new_parametre.save then
        new_scenario.destroy
        raise Script::COPY_ERROR
      end
    end

    if self.parametres.length != new_scenario.parametres.length then
      new_scenario.destroy
      raise "Parameters fails"
    end


    for categorie in self.categorie_action_evenements do
      new_cat = categorie.clone
      new_cat.script_id = new_scenario.id

      unless new_cat.save then
        new_scenario.destroy
        raise Script::COPY_ERROR
      end
      
      for action_evenement in categorie.action_evenements
        new_ae = action_evenement.clone
        new_ae.categorie_action_evenement_id = new_cat.id
        unless new_ae.save then
          new_scenario.destroy
          raise Script::COPY_ERROR
        end
        
        for effet in action_evenement.effets
          new_effet = effet.clone
          new_effet.action_evenement_id = new_ae.id
          unless new_effet.save then
            new_scenario.destroy
            raise Script::COPY_ERROR
	  end

          for conmarcheffet in effet.conmarcheeffets do
            new_lien = Conmarcheeffet.new :marche_id => marches[conmarcheffet.marche_id], :effet_id => new_effet.id
            unless new_lien.save then
              new_scenario.destroy
              raise Script::COPY_ERROR
	    end
          end

	  if effet.conmarcheeffets.length != new_effet.conmarcheeffets.length then
            new_scenario.destroy
	    raise "Connexion failed"
	  end
        end
	if action_evenement.effets.length != new_ae.effets.length then
          new_scenario.destroy
	  raise "Effects failed"
	end
      end
      if categorie.action_evenements.length != new_cat.action_evenements.length then
        new_scenario.destroy
        raise "ActionEvent failed"
      end
    end

    if self.categorie_action_evenements.length != new_scenario.categorie_action_evenements.length then
      new_scenario.destroy
      raise "Categories failed"
    end
    
    return new_scenario
  end 

  # Fonction; genere un nom aleatoire et unique pour les scenarios
  def generer_nom_aleatoire
    boucle_est_en_cours = true
    nouveau_nom = self.nom
    while boucle_est_en_cours do
      nouveau_nom = nouveau_nom.insert 0, "copy_"
      if self.nom_est_unique nouveau_nom
        boucle_est_en_cours = false
      end
    end
    return nouveau_nom
  end
  
  # Fonction; genere un nom aleatoire et unique pour les parties
  def generer_nom_partie_aleatoire
    boucle_est_en_cours = true
    nouveau_nom = self.nom
    while boucle_est_en_cours do
      nouveau_nom = nouveau_nom.insert 0, "copy_"
      if self.nom_partie_est_unique nouveau_nom
        boucle_est_en_cours = false
      end
    end
    return nouveau_nom
  end

  # Fonction; verifie si le nom donne est unique (verifie uniquement les scenarios)
  def nom_est_unique nouveau_nom
    liste_des_scenarios = Scenario.find :all
    est_unique = true
    for scenario in liste_des_scenarios
      if nouveau_nom.eql? scenario.nom
      est_unique = false
      end
    end
    return est_unique
  end
  
  # Fonction; verifie si le nom donne est unique (verifie uniquement les parties)
  def nom_partie_est_unique nouveau_nom
    liste_des_parties = Partie.find :all
    est_unique = true
    for partie in liste_des_parties
      if nouveau_nom.eql? partie.nom
      est_unique = false
      end
    end
    return est_unique
  end
  
  # Fonction; Permet de creer les impacts animateur pour une partie
  def creer_impacts_animateur
    tableau_nom_equipe = [I18n.t('equipe.rouge'), I18n.t('equipe.jaune'), I18n.t('equipe.bleu'), I18n.t('equipe.noir')]
    tableau_marche = Marche.where :script_id => self.id
    annee = 1
    valeur_par_defaut = 0
    while annee <= self.nombre_annee
      for trimestre in [1, 2, 3, 4]
        self.ajouter_impact_animateur tableau_nom_equipe, tableau_marche, annee, trimestre, valeur_par_defaut
      end
      annee += 1
    end
  end
  
  # Fonction; permet de creer les impacts animateur pour 1 an pour une partie
  def ajouter_impact_animateur_un_an annee
    tableau_nom_equipe = [I18n.t('equipe.rouge'), I18n.t('equipe.jaune'), I18n.t('equipe.bleu'), I18n.t('equipe.noir')]
    tableau_marche = Marche.where :script_id => self.id
    valeur_par_defaut = 0
    for trimestre in [1, 2, 3, 4]
        self.ajouter_impact_animateur tableau_nom_equipe, tableau_marche, annee, trimestre, valeur_par_defaut
      end
  end
  
  # Fonction; ajoute un impact animateur pour 1 trimestre d'une annee, pour toutes les equipes, tous les marches
  def ajouter_impact_animateur tableau_nom_equipe, tableau_marche, annee, trimestre, valeur
    for nom_equipe in tableau_nom_equipe
      for marche in tableau_marche
        new_imp = ImpactAnimateur.new :equipe => nom_equipe, :annee => annee, :trimestre => trimestre, :valeur => valeur, :marche_id => marche.id, :partie_id => self.id
        new_imp.save
      end
    end
  end
  
end # fin de la Class Script
