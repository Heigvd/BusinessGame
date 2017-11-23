class ApplicationController < ActionController::Base
  protect_from_forgery

  before_filter :set_locale # verification de la langue
  
  # verification de l'authentification
  before_filter :check_auth, :except => [:index_libre, :login, :index_ac, :proposition_1_ac, :proposition_2_ac, :proposition_3_ac, :proposition_4_ac, :goto_animateur, :accepter_ac, :refuser_ac]

  # verification de l'authentification sur les pages actions commerciales
  before_filter :check_auth_ac, :only => [:index_ac, :proposition_1_ac, :proposition_2_ac, :proposition_3_ac, :proposition_4_ac, :goto_animateur, :accepter_ac, :refuser_ac]

  #@infomenu
  
  #/** Fonction; On charge une eventuelle langue sous la forme "lang=en" dans l'URL. */
  def set_locale
    # if params[:lang] is nil then I18n.default_locale will be used
    I18n.locale = params[:lang]
  end

  # Fonction; Verifie qu'une session :action_commerciale existe
  def check_auth_ac
    # par securite, on supprime une eventuel session animateur
    session["animateur"] = nil
    # si aucune session n'existe, on redirige l'utilisateur sur la premiere page de l'application
    if session["action_commerciale"].nil?
      redirect_to root_url #:controller => "accueil", :action => "index_libre"
    end
  end

  # Fonction; Verifie que l'utilisateur soit authentifie
  def check_auth
    # si aucune session n'existe, on redirige l'utilisateur sur la premiere page de l'application
    if session["animateur"].nil?
      redirect_to root_url #:controller => "accueil", :action => "index_libre"
    end
  end

end

