class ScenariosController < AccueilController
  
  layout "layout_avec_double_menu_scenario" # definition du layout par defaut
  
  # Vue; Affiche la liste des scenarios
  def index
    @listeScenario = Array.new
    @listeScenario = Scenario.find :all
    render :layout => 'layout_avec_menu_scenario' # on utilise le layout avec menu sans le deuxieme menu
  end
  
  # Fonction; Cree un nouveau scenario avec les parametres de base et renvoie a la Vue edit
  def new
    @script = Scenario.new
    result = @script.creer_scenario_par_defaut
    # on passe a 4 ans
    @script.changer_nombre_annee 4
    @script.save
    #
    if result == true
      #flash[:notice] = t('gestion_scenario_controller.gestion_scenario_views.message.reussite_creation_scenario')
    elsif result == false
      flash[:error] = t('gestion_scenario_controller.gestion_scenario_views.message.erreur_creation_scenario')
    end
    redirect_to :action => "edit", :id => @script.id
  end

   def edit
    @script = Script.find params[:id].to_i
    @liste_parametre = Parametre.where :script_id => @script.id, :nom => t('default_scenario.model_parametre_annee.temps_de_decision')

    respond_to do |format|
      format.js {
        render :update do |page| 
          page.replace_html 'div_contenu_gestion_scenario', :partial =>'edit'
          page << "document.getElementById('div_loading_area').hide()"
        end 
      }
      format.html {
         render :edit
      }
    end
  end
  
  # Fonction; Copie un scenario ET TOUT CE QU'IL CONTIENT et renvoie a la Vue index
  def copier
    script_a_copier = Script.find params[:id]
    script_a_copier.me_cloner_completement
    redirect_to :action => "index"
  end

  # Fonction; Sauvegarde les nouvelles donnees et redirige sur l'edition du script en cours
  def update
    result = Array.new

    @script = Script.find params[:id].to_i
    change = false
    nom = params[:nom]

    if nom != @script.nom
      change = true
      old_nom = @script.nom
      @script.generer_nom_aleatoire
      if @script.nom_est_unique nom
        @script.nom = nom
        @script.save
      else
        flash[:notice] = t('gestion_scenario_controller.gestion_scenario_views.message.nom_deja_existant')
      end
    end

    # on verifie qu'on recoivent le nb d'annee
    if params[:nb_annee].nil? == false and params[:nb_annee] != ""
      nb_annee = params[:nb_annee].to_i
      if @script.nombre_annee != nb_annee
        change = true
        result[0] = @script.changer_nombre_annee nb_annee
      end
      # ACTUELLEMENT, SI ON DIMINUE LE NOMBRE D'ANNEE, RIEN NE SE PASSE, MSG POUR PReVENIR
      if @script.nombre_annee > nb_annee
        flash[:notice] = t('gestion_scenario_controller.gestion_scenario_views.message.diminution_nb_annee')
      end
      #
      if change
        result[1] = @script.save
      end
    end

    ok = self.decode_parametre_annee t('default_scenario.model_parametre_annee.temps_de_decision'), @script
    for r in result
      if r == false
        ok = false
      end
    end
    
    @liste_parametre = Parametre.where :script_id => @script.id, :nom => t('default_scenario.model_parametre_annee.temps_de_decision')

    render :update do |page| 
      page.replace_html 'div_contenu_gestion_scenario', :partial =>'edit'
      page << "document.getElementById('div_loading_area').hide()"
      feedback_overlay(page, ok)
    end 

    

    #redirect_to :action => "edit", :id => @script.id
  end
 
  
  # Fonction; Supprime un scenario et renvoie a la Vue index
  def destroy
    if Script.exists? params[:id]
      script = Script.find params[:id]
      script.destroy
    end

    redirect_to :action => "index"
  end
  
  # Fonction; Decode les params recu en une liste de ParametreAnnee, puis sauvegarde les changements
  def decode_parametre_annee nom_parametre, script
    # on boucle sur le nombre d'annee
    ok = true
    annee = 1
    while annee <= script.nombre_annee do
      liste_p = ParametreAnnee.where :script_id => script.id, :nom => nom_parametre, :annee => annee
      for p in liste_p
        if p.valeur != params["annee_" + annee.to_s]
          p.valeur = params["annee_" + annee.to_s]
          unless p.save then
	    ok = false
	  end
        end
      end
      annee += 1
    end
    return ok
  end
end
