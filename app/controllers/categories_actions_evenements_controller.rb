class CategoriesActionsEvenementsController < ScenariosController
  
  # Vue; Affiche les categories soit d'action, soit d'evenement
  def index
    @script = Script.find params[:scenario_id].to_i
    # on charge la liste des categories d'actions ou evenements du script

    @est_une_action = request.path.match('actions') != nil

    @liste_categorie_a_e = CategorieActionEvenement.where :script_id => @script.id, :est_une_action => @est_une_action

    render :update do |page|
      page.replace_html 'div_contenu_gestion_scenario', :partial => 'index'
      page << "document.getElementById('div_loading_area').hide()"
    end
  end
 
  # Fonction; Permet de creer une nouvelle categorie
  def create
    @est_une_action = params[:est_une_action] == "true"
    @script = Script.find(params[:script_id])

    nom_nouvelle_categorie = params[:nom]

    new_categorie = CategorieActionEvenement.new :nom => nom_nouvelle_categorie, :est_une_action => @est_une_action, :script_id => @script.id

    ok = new_categorie.save

    @liste_categorie_a_e = CategorieActionEvenement.where :script_id => @script.id, :est_une_action => @est_une_action

    render :update do |page|
      page.replace_html 'div_contenu_gestion_scenario', :partial => 'index'
      page << "document.getElementById('div_loading_area').hide()"
      feedback_overlay(page, ok)
    end
  end

  # Fonction; on veut editer la categorie
  def edit
    @est_une_action = request.path.match('actions') != nil
    @categorie = CategorieActionEvenement.find params[:id]
    @script = Script.find(params[:scenario_id])

    render :update do |page|
      page.replace_html 'div_niveau_deux', :partial => 'edit'
      page.replace_html 'div_niveau_trois', ''
      page << "document.getElementById('div_loading_area').hide()"
    end
  end
 
    
  # Fonction; Sauvegarde le nouveau nom et redirige sur l'index
  def update
    @est_une_action = request.path.match('actions') != nil

    @categorie = CategorieActionEvenement.find params[:id]
    @script = Script.find(params[:scenario_id])
    @categorie.nom = params[:nom]
    @categorie.save
  
    render :update do |page|
      page.replace_html "cat_#{@categorie.id}", :partial => 'category_entry'
      page.replace_html 'div_niveau_deux', :partial => 'edit'
      page << "document.getElementById('div_loading_area').hide()"
    end

  end
  

  # Fonction; permet de supprimer une categorie
  def destroy
    if CategorieActionEvenement.exists? params[:id]
      categorie = CategorieActionEvenement.find(params[:id].to_i)
      id_script = categorie.script_id

      @est_une_action = categorie.est_une_action
      # impossible de supprimer une categorie s'il elle a des elements

      length = categorie.action_evenements.length 
      logger.info "children: #{length}"

      if length == 0 then
        # sinon c'est ok
        categorie.destroy
	ok = true
      else
        # message d'erreur
        flash[:error] = t('categories_a_e_controller.categories_a_e_views.index_view.erreur_supression_categorie')
	ok = false
      end

      @script = Script.find(id_script)
      @liste_categorie_a_e = CategorieActionEvenement.where :script_id => @script.id, :est_une_action => @est_une_action

      render :update do |page|
        page.replace_html 'div_contenu_gestion_scenario', :partial => 'index'
        page << "document.getElementById('div_loading_area').hide()"
        page << "document.getElementById('div_loading_area').hide()"
        feedback_overlay(page, ok)
      end
    end
  end
 end
