class ActioneventsController < ScenariosController
  
  #layout "layout_avec_menu_trois_niveaux" # utilise le layout a trois niveaux pour ce Controller
    
  # Vue; Affiche la liste des actions ou evenements d'une categorie
  def index
    @script = Script.find params[:scenario_id].to_i
    @categorie = CategorieActionEvenement.find params[:cat_id]

    @est_une_action = @categorie.est_une_action

    # on charge les actions ou evenements de la categorie
    #@liste_action_evenement = ActionEvenement.where :categorie_action_evenement_id => @categorie.id
    @liste_action_evenement = @categorie.action_evenements

    # on charge la liste des categories d'actions ou evenements du script
    #@liste_categorie = CategorieActionEvenement.where :script_id => @script.id, :est_une_action => @est_une_action

    render :update do |page|
      page.replace_html 'div_niveau_deux', :partial => 'index'
      page << "document.getElementById('div_loading_area').hide()"
    end
  end
 
  # Fonction; Cree une nouvelle action ou un nouvel evenement par default, puis va en mode edition
  def new
    @script = Script.find(params[:scenario_id])
    @categorie = CategorieActionEvenement.find(params[:cat_id])

    @action_event = ActionEvenement.new :nom => I18n.t('default_action_evenement.nom'), :description => I18n.t('default_action_evenement.description'), :categorie_action_evenement_id => params[:cat_id]
    @action_event.save

    @est_une_action = @categorie.est_une_action

    #@liste_action_evenement = ActionEvenement.where :categorie_action_evenement_id => @categorie.id
    @liste_action_evenement = @categorie.action_evenements

    render :update do |page|
      page.replace_html 'div_niveau_deux', :partial => 'index'
      page.replace_html 'div_niveau_trois', :partial => 'edit'
    end
  end
  
  # Vue; Permet d'editer une action ou un evenement
  def edit
    @script = Script.find params[:scenario_id]
    @categorie = CategorieActionEvenement.find params[:cat_id]
    @action_event = ActionEvenement.find params[:id]

    @est_une_action = @categorie.est_une_action
    
    render :update do |page|
      page.replace_html 'div_niveau_trois', :partial => 'edit'
    end
  end
   
  # Fonction; Supprimer une action ou un evenement et renvoie a l'index
  def destroy
    if ActionEvenement.exists? params[:id]
      action = ActionEvenement.find params[:id]
      @categorie = CategorieActionEvenement.find action.categorie_action_evenement

      action.destroy

      render :update do |page|
        page.replace "ae_#{params[:id]}" ""
	page.replace_html "div_niveau_trois", ""
        feedback_overlay(page, true)
      end
    end
  end
 
  # Fonction; Supprime un effet
  def destroy_effet
    # on verifie que l'effet existe
    if Effet.exists?(params[:effect_id])
      Effet.destroy params[:effect_id]
    end

    render :update do |page|
      page.replace "effect_#{params[:effect_id]}", ''
    end
  end
  
  # Fonction; Permet d'ajouter un effet
  def ajouter_effet
    @action_event = ActionEvenement.find params[:id]
    
    #@liste_action_evenement = ActionEvenement.where :categorie_action_evenement_id => @action_event.categorie_action_evenement_id
    
    @categorie = CategorieActionEvenement.find @action_event.categorie_action_evenement_id

    @liste_action_evenement = @categorie.action_evenements

    @est_une_action = @categorie.est_une_action
    @script = Script.find @categorie.script_id
    @liste_categorie = CategorieActionEvenement.where :script_id => @script.id, :est_une_action => @est_une_action
    @effect = Effet.new :nom => I18n.t('default_scenario.divers.nouveau_effet.nom'), :valeur => 0, :domaine => I18n.t('donnees_partie.qualite_produit'), :nombre_de_trimestre => 99, :action_evenement_id => @action_event.id
    ok = @effect.save
    #
    render :update do |page|
      page.insert_html :bottom, "effects_#{@action_event.id}", :partial => 'effect'
      feedback_overlay(page, ok)
    end
  end
  
  # Fonction; Sauvegarde l'action ou l'evenement
  def update
    @script = Script.find params[:scenario_id]

    @action_event = ActionEvenement.find params[:id]
    @categorie = @action_event.categorie_action_evenement

    #@liste_action_evenement = ActionEvenement.where :categorie_action_evenement_id => @action_event.categorie_action_evenement_id
    @liste_action_evenement = @categorie.action_evenements

    @est_une_action = @categorie.est_une_action
    @liste_categorie = CategorieActionEvenement.where :script_id => @script.id, :est_une_action => @est_une_action


    ok = true

    # on sauvegarde les eventuels changements, on verifie d'abord l'ActionEvenement
    nom_a_e = params[:nom]
    categorie = params[:categorie]
    categorie_action_evenement = CategorieActionEvenement.where :script_id => @script.id, :nom => categorie
    description = params[:description]
    if @action_event.nom != nom_a_e or @action_event.categorie_action_evenement_id != categorie_action_evenement[0].id or @action_event.description != description
      @action_event.nom = nom_a_e
      @action_event.categorie_action_evenement_id = categorie_action_evenement[0].id
      @action_event.description = description
      unless @action_event.save then
        ok = false
      end
    end


    # on verifie ensuite les effets
    for effet in @action_event.effets
      sauver = false
      effet_domaine = params["effet_domaine_#{effet.id}"]
      logger.info "Domaine: #{effet_domaine} <-> #{effet.domaine}"
      if effet.domaine != effet_domaine
        effet.domaine = effet_domaine
        sauver = true
      end
      
      effet_valeur = params["effet_valeur_#{effet.id}"]
      logger.info "Domaine: #{effet_valeur} <-> #{effet.valeur}"
      if effet.valeur != effet_valeur
        effet.valeur = effet_valeur
        sauver = true
      end
      
      effet_trimestre = params["effet_trimestre_#{effet.id}"]
      logger.info "Domaine: #{effet_valeur} <-> #{effet.valeur}"
      if effet.nombre_de_trimestre != effet_trimestre then
        logger.info "val: #{effet_trimestre} #{effet_trimestre.class}"
        effet.nombre_de_trimestre = effet_trimestre
        sauver = true
      end

      for marche in @script.marches
	box = params["effet_marche_#{effet.id.to_s}_#{marche.id.to_s}"]
	logger.info " BOX: >#{box}< & #{box.class}"
        #p_checked = (box == "checked") or (box == "1")
	p_checked = box == '1'
        checked = effet.marches.exists?(marche.id)
       
        logger.info "effet_marche_#{effet.id.to_s}_#{marche.id.to_s}"
        logger.info "Param: #{params["effet_marche_#{effet.id.to_s}_#{marche.id.to_s}"]}"

        logger.info "#{p_checked} / #{checked}"

        # on verifie si ca a change
        if p_checked != checked then
          # on verifie si ca n'existe pas, et si c'est le cas on le cree
          if p_checked then 
            new_conmarcheeffet = Conmarcheeffet.new :effet_id => effet.id, :marche_id => marche.id
            unless new_conmarcheeffet.save then
	      ok = false
	    end
          else 
            list = Conmarcheeffet.find(:all, ['marche_id = ? and effet_id = ?', marche.id, effet.id])
	    list.each{|i| i.destroy}
          end
        end
      end

      if sauver then
        unless s = effet.save then
	  ok = false
	end
	logger.info "GO sauver : #{s}"
      end
    end
        
    @categorie = @action_event.categorie_action_evenement
    @liste_action_evenement = @categorie.action_evenements

    @action_e = @action_event

    render :update do |page|
      page.replace_html "ae_#{@action_event.id}", :partial => 'entry'
      page.replace_html 'div_niveau_deux', :partial => 'index'
      page.replace_html "div_niveau_trois", :partial => 'edit'
      feedback_overlay(page, ok)
    end
  end
end
