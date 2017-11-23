class PartiesController < AccueilController

  layout "layout_avec_double_menu_partie" # definition du layout par defaut

  @liste_partie
  @liste_scenario
  
  # Vue; Affiche la liste des parties
  def index
    @liste_partie = Partie.find :all
    render :layout => 'layout_avec_menu_partie' # on utilise le layout avec menu sans le deuxieme menu
  end
  
  # Vue; Racine d'une partie
  def edit
    @partie = Partie.find(params[:id])
  end

  # Fonction; permet d'avancer d'un trimestre
  def avancer_trimestre
    @partie = Partie.find(params[:id])
    @partie.avancer_trimestre
    # on redirige sur l'index
    redirect_to :action => "edit", :id => params[:id]
  end

  # Fonction; permet de reculer d'un trimestre
  def reculer_trimestre
    @partie = Partie.find(params[:id])
    @partie.reculer_trimestre
    # on redirige sur l'index
    redirect_to :action => "edit", :id => params[:id]
  end
  
  # Fonction; supprime la session animateur et initialise une session action_commerciale
  def goto_action_commerciale
    session["animateur"] = nil
    session["action_commerciale"] = 1
    
    redirect_to index_ac_partie_action_commerciale_index_path(params[:partie_id])
    #redirect_to :controller => "action_commerciale", :action => "index_ac", :id => params[:id]
  end


  # Vue; Permet de creer une nouvelle partie
  def new
    @liste_scenario = Scenario.find :all
    if @liste_scenario.nil? or @liste_scenario.empty?
      # s'il n'existe aucun scenario, alors on redirige sur le controller parties avec un message d'erreur
      flash[:error] = t('gestion_partie_controller.gestion_partie_views.index_view.pas_de_scenario')
    end
    render :layout => 'layout_avec_menu_partie' # on utilise le layout avec menu sans le deuxieme menu
  end

  def create
    # on charge le nom  de la partie, sinon par defaut
    nom = params[:nom]
    if nom.nil? == true or nom == ""
      nom = t('parties_controller.parties_views.new_view.nom_par_defaut')
    end
    # on verifie qu'il y ait un scenario
    if params[:scenario].nil? or params[:scenario] == ""
      flash[:error] = t('gestion_partie_controller.gestion_partie_views.index_view.pas_de_scenario')
      redirige = "index"
    else
    # on charge le scenario
      id_scenario = params[:scenario]
      if Scenario.exists? id_scenario
        # tout est ok, on fait une copie du scenario et on le transforme en partie
        scenario = Scenario.find id_scenario

        partie = scenario.me_cloner_completement

        if partie.nom_partie_est_unique nom
          partie.nom = nom
        else
          partie.generer_nom_partie_aleatoire
        end

        partie.type = "Partie"
        partie.annee_en_cours = 1
        partie.trimestre_en_cours = 1
        partie.coefficient_quantite_marche = 100
        partie.coefficient_prix = 100
        partie.save
        partie.creer_impacts_animateur
        redirige = root_url + "parties/" + partie.id.to_s + "/edit"
      else
      # pas le bon scenario, on redirige sur l'index du controller actuel
        redirige = "index"
      end
    end
    # on redirige
    redirect_to redirige
  end

  # Fonction; Supprime une partie et renvoie a la Vue index
  def destroy
    if Partie.exists? params[:id]
      partie = Partie.find params[:id]
      partie.destroy
    end

    redirect_to :controller => "parties", :action => "index"
  end

  # Fonction; Envoie au Controller accueil, Fonction se_deconnecter
  def se_deconnecter
    redirect_to :controller => "accueil", :action => "se_deconnecter"
  end


  def edit_coeff
    @partie = Partie.find(params[:partie_id])
    render :update do |page| 
      page.replace_html 'div_contenu_gestion_partie', :partial => 'edit_coeff'
      page << "document.getElementById('div_loading_area').hide()"
    end
  end

  def update_coeff
    @partie = Partie.find(params[:partie_id])

    id_partie = params[:id]
    coefficient_quantite_marche = params[:coef_quantite]
    coefficient_prix = params[:coef_prix]

    @partie.coefficient_quantite_marche = coefficient_quantite_marche
    @partie.coefficient_prix = coefficient_prix

    ok = @partie.save

    render :update do |page| 
      page.replace_html 'div_contenu_gestion_partie', :partial => 'edit_coeff'
      page << "document.getElementById('div_loading_area').hide()"
      feedback_overlay(page, ok)
    end
  end
  

  
end # fin du Controller
