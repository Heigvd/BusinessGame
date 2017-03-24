class ActionCommercialeController < ApplicationController

   #before_filter :charge_partie, :only => [:index_ac, :proposition_1_ac, :proposition_2_ac, :proposition_3_ac, :accepter_ac]

  layout "layout_action_commerciale" # definition du layout par defaut

  #@partie
  #@equipe
  #@action_commerciale # utilise sur la page proposition_2_ac, puis eventuellement proposition_3_ac
  #@negociation # utilise pour proposition_2_ac
  
  # Vue; Permet d'afficher le choix de l'equipe
  def index_ac
    @partie = Partie.find(params[:partie_id])
  end

  # Vue; maquette d.j. 1
  def proposition_1_ac
    @partie = Partie.find(params[:partie_id])
    @equipe = params[:equipe]

    @temps = Parametre.where(:script_id => @partie.id, :nom => t('default_scenario.model_parametre_annee.temps_de_decision'), :annee => @partie.annee_en_cours)[0].valeur
  end

  # Vue; maquette d.j. 2
  def proposition_2_ac
    @partie = Partie.find(params[:partie_id])
    @equipe = params[:equipe]
    @negociation = true #autorise a negocier
      
    a = "proposition_1_ac"
    # on verifie que les parametres recus soient valide
    if params[:marche].nil? == false and params[:marche] != ""
      if params[:pub].nil? == false and params[:pub] != ""
        if params[:prosp].nil? == false and params[:prosp] != ""
          if params[:prix].nil? == false and params[:prix] != ""
            if params[:delai].nil? == false and params[:delai] != ""
              # c'est ok
              a = "pas_de_redirection"
              # on charge les parametres de l'action commerciale
              marche = Marche.find params[:marche].to_i
              
              montant_pub = params[:pub].to_i
              # le montant_pub peut etre a 0, mais pas negatif
              if montant_pub < 0
                msg_error = t('action_commerciale_controller.action_commerciale_views.proposition_1_ac.montant_pub_negatif')
                a = "proposition_1_ac"
              end
              montant_prosp = params[:prosp].to_i
              # le montant_prosp peut etre a 0, mais pas negatif
              if montant_prosp < 0
                msg_error = t('action_commerciale_controller.action_commerciale_views.proposition_1_ac.montant_prosp_negatif')
                a = "proposition_1_ac"
              end
              montant_prix = params[:prix].to_i
              # le montant_prix doit etre superieur a 0
              if montant_prix < 10 or montant_prix > 10000 then
                msg_error = t('action_commerciale_controller.action_commerciale_views.proposition_1_ac.montant_prix_zero')
                a = "proposition_1_ac"
              end
              montant_delai = params[:delai].to_i
              # le montant_delai peut etre a 0, mais pas negatif
              if montant_delai < 0 or montant_delai > 9 then
                msg_error = t('action_commerciale_controller.action_commerciale_views.proposition_1_ac.montant_delai_negatif')
                a = "proposition_1_ac"
              end
              # si on est tjs bon, on s'occupe de l'action commerciale
              if a != "proposition_1_ac"
                # tout d'abord on verifie que l'annee en cours existe en parametre
                # on verifie l'existence d'un parametre choisi au hasard
                if ParametreMarcheAnnee.where(:script_id => @partie.id, :marche_id => marche.id, :annee => @partie.annee_en_cours, :nom => I18n.t('default_scenario.model_parametre_marche_annee.delai_de_livraison_moyen')).exists?
                  # il existe, c'est ok
                  @action_commerciale = HistoriqueActionCommerciale.creer_action_commerciale @partie, @equipe, marche, montant_pub, montant_prosp, montant_prix, montant_delai
                else
                  # il n'existe pas, on cree un message d'erreur
                  msg_error = t('action_commerciale_controller.action_commerciale_views.proposition_1_ac.parametre_inexistant')
                  a = "proposition_1_ac"
                end
              end
            else # params[:delai]
              msg_error = t('action_commerciale_controller.action_commerciale_views.proposition_1_ac.champ_delai_non_rempli')
            end
          else # params[:prix]
            msg_error = t('action_commerciale_controller.action_commerciale_views.proposition_1_ac.champ_prix_non_rempli')
          end
        else # params[:prosp]
          msg_error = t('action_commerciale_controller.action_commerciale_views.proposition_1_ac.champ_prosp_non_rempli')
        end
      else # params[:pub]
        msg_error = t('action_commerciale_controller.action_commerciale_views.proposition_1_ac.champ_pub_non_rempli')
      end
    else # params[:marche]
      msg_error = t('action_commerciale_controller.action_commerciale_views.proposition_1_ac.champ_marche_non_rempli')
    end
    # si on redirige toujours sur "proposition_1_ac", alors on cree un message d'erreur
    if a == "proposition_1_ac"
      flash[:error] = msg_error
      render :update do |page|
        page.replace_html 'div_action_commerciale', :partial => 'proposition_1_ac'
        page << "document.getElementById('div_loading_area').hide()"
      end
    else
      render :update do |page|
        page.replace_html 'div_action_commerciale', :partial => 'proposition_2_ac'
        page << "document.getElementById('div_loading_area').hide()"
	page << "action_commerciale_id = #{@action_commerciale.id}"
      end
    end
  # sinon on ne redirige pas et on affiche la page normalement
  end

  # Vue; maquette d.j. 3, permet de negocier
  def proposition_3_ac
    @partie = Partie.find(params[:partie_id])
    @equipe = params[:equipe]
    @action_commerciale = HistoriqueActionCommerciale.find params[:id]

    render :update do |page|
      page.replace_html 'div_action_commerciale', :partial => 'proposition_3_ac'
      page << "document.getElementById('div_loading_area').hide()"
    end
  end

  def proposition_4_ac
    @partie = Partie.find(params[:partie_id])
    @equipe = params[:equipe]
    @action_commerciale = HistoriqueActionCommerciale.find params[:id]
    a = "proposition_2_ac"
    if params[:prix].nil? == false and params[:prix] != ""
      if params[:delai].nil? == false and params[:delai] != ""
        montant_prix = params[:prix].to_i
        # le montant_prix doit etre superieur a 0
        if montant_prix <= 0
          msg_error = t('action_commerciale_controller.action_commerciale_views.proposition_1_ac.montant_prix_zero')
          a = "proposition_3_ac"
        end
        montant_delai = params[:delai].to_i
        # le montant_delai peut etre a 0, mais pas negatif
        if montant_delai < 0
          msg_error = t('action_commerciale_controller.action_commerciale_views.proposition_1_ac.montant_delai_negatif')
          a = "proposition_3_ac"
        end
        # si on est tjs bon, on s'occupe de l'action commerciale
        if a != "proposition_3_ac"
          marche = Marche.find @action_commerciale.marche_id
          montant_pub = @action_commerciale.publicite
          montant_prosp = @action_commerciale.prospection
          @action_commerciale = HistoriqueActionCommerciale.creer_action_commerciale @partie, @equipe, marche, montant_pub, montant_prosp, montant_prix, montant_delai
          #
          @negociation = false #interdit de negocier
        end
      end
    end

    # si on redirige toujours sur "proposition_3_ac", alors on cree un message d'erreur
    if a == "proposition_3_ac" then
      flash[:error] = msg_error

      render :update do |page|
        page.replace_html 'div_action_commerciale', :partial => 'proposition_3_ac'
        page << "document.getElementById('div_loading_area').hide()"
      end
    else
      render :update do |page|
        page.replace_html 'div_action_commerciale', :partial => 'proposition_4_ac'
        page << "document.getElementById('div_loading_area').hide()"
      end
    end
  end

  # Fonction; supprime la session action_commerciale et initialise une session animateur
  def goto_animateur
    c = "action_commerciale"
    a = "index_ac"
    # on verifie que le champ password ait ete rempli
    if params[:password].nil? || params[:password] == ""
      # il n'y a pas de password
      flash[:error] = t('accueil_controller.messages.no_password')
    else
    # on verifie que le password soit correcte

      # if params[:password] == ENV["BG_PASSWORD"] then


      if params[:password] == "koala"
        # tout est ok, on s'occupe des sessions et on redirige
        session["animateur"] = 1
        session["action_commerciale"] = nil
        c = "parties"
        a = "edit"
      else
      # il y a une erreur
        flash[:error] = t('accueil_controller.messages.erreur_password')
      end
    end
    redirect_to :controller => c, :action => a, :id => params[:id]
  end

  # Fonction; permet d'accepter une action commerciale
  def accepter_ac
    @partie = Partie.find(params[:partie_id])

    @equipe = params[:equipe]

    @action_commerciale = HistoriqueActionCommerciale.find params[:id]
    @action_commerciale.annee = @partie.annee_en_cours
    @action_commerciale.save

    render :layout => 'layout_pdf', :partial => 'show'
  end


  # Fonction; refus d'une action commerciale, on la detruit
  def refuser_ac
    @partie = Partie.find(params[:partie_id])

    @equipe = params[:equipe]

    @action_commerciale = HistoriqueActionCommerciale.find params[:id]
    @action_commerciale.annee = @partie.annee_en_cours
    @action_commerciale.quantite = 0
    @action_commerciale.save

    render :layout => 'layout_pdf', :partial => 'show'
  end

  def print 
    @partie = Partie.find(params[:partie_id])
    @action_commerciale = HistoriqueActionCommerciale.find params[:id]
    @equipe = @action_commerciale.nom_equipe

    render :layout => 'layout_pdf', :partial => 'show'
  end



  def timeout
  end
end # fin du Controller
