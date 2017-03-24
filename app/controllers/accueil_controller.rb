class AccueilController < ApplicationController
  
  layout "layout_avec_menu_scenario" # definition du layout par defaut
  
  #/** Vue; Permet de se loguer, premiere page du programme */
  def index_libre
    render :layout => 'layout_sans_menu' # on utilise le layout sans menu
  end

  #/** Fonction; Verifie l'authenticite du mot de passe, redirige soit sur la Vue index, soit accueil */
  def login
    estValide = false
    # on vide toute precedente session
    session["animateur"] = nil
    # on verifie que le champ password ait ete rempli
    if params[:password].nil? || params[:password] == ""
      # il n'y a pas de password
      flash[:error] = t('accueil_controller.messages.no_password')
    else
      # on verifie que le password soit correcte

      # if params[:password] == ENV["BG_PASSWORD"] then


      if params[:password] == "koala"
        estValide = true
        session["animateur"] = "1" # on cree une session, mais comme il n'existe qu'un animateur, on n'a rien a stocke
      else
        # il y a une erreur
        flash[:error] = t('accueil_controller.messages.erreur_password')
      end
    end

    # on verifie que la connexion soit valide
    if estValide == true then
      redirect_to :controller => 'parties', :action => 'index'
    else
      redirect_to :action => 'index_libre'
    end
  end

  #/** Vue; Permet de choisir entre Scenarios et Parties, racine de l'application */
  def accueil
  end
  
  #/** Fonction; Supprime la session en cours et renvoie au Controller accueil, Vue index */
  def se_deconnecter
    # on detruit la session
    session["animateur"] = nil
    # on redirige sur la page d'accueil
    #redirect_to :controller => "accueil", :action => "index_libre"
    redirect_to root_url
  end
end
