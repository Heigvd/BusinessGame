class ActionnController < ApplicationController

  # Vue; Permet de choisir une equipe, une categorie puis une action
  def index
    @partie = Partie.find(params[:partie_id])
    @categorie = CategorieActionEvenement.find(params[:c_action_id])

    @liste_action = @categorie.action_evenements

    # si on arrive pour la premiere fois, alors on donne une valeur a equipe
    if params[:equipe].nil? or params[:equipe] == ""
      @equipe = t('equipe.rouge')
    else
      @equipe = params[:equipe]
    end

    render :update do |page| 
      page.replace_html 'div_affichage_actionn', :partial => 'index'
      page << "document.getElementById('div_loading_area').hide()"
    end
  end

  def show
    @partie = Partie.find(params[:partie_id])
    @categorie = CategorieActionEvenement.find(params[:c_action_id])
    @action = ActionEvenement.find(params[:id])

    # si on arrive pour la premiere fois, alors on donne une valeur a equipe
    if params[:equipe].nil? or params[:equipe] == ""
      @equipe = t('equipe.rouge')
    else
      @equipe = params[:equipe]
    end

    @pdf = false

    render :update do |page| 
      page.replace_html 'div_affichage_texte_actionn', :partial => 'show'
      page << "document.getElementById('div_loading_area').hide()"
    end
  end



  # Fonction; Ajoute une action pour l'equipe
  def ajouter
  end

  # Fonction; Supprimer une action pour une equipe
  def destroy
  end

  # Fonction; Enregistre les actions pour toutes les equipes
  def valider
    @partie = Partie.find(params[:partie_id])
    @categorie = CategorieActionEvenement.find(params[:c_action_id])
    @action = ActionEvenement.find(params[:actionn_id])

    # si on arrive pour la premiere fois, alors on donne une valeur a equipe
    if params[:equipe].nil? or params[:equipe] == ""
      @equipe = t('equipe.rouge')
    else
      @equipe = params[:equipe]
    end

    self.sauver_actionn @partie, params[:equipe], params[:actionn_id]
    
    render :update do |page| 
      page.replace_html 'div_affichage_texte_actionn', ''
      page << "document.getElementById('div_loading_area').hide()"
    end

  end

  # Fonction; Enregistre les actions pour toutes les equipes et les impriment
  def valider_imprimer
    @partie = Partie.find(params[:partie_id])
    @categorie = CategorieActionEvenement.find(params[:c_action_id])
    @action = ActionEvenement.find(params[:actionn_id])

    # si on arrive pour la premiere fois, alors on donne une valeur a equipe
    if params[:equipe].nil? or params[:equipe] == ""
      @equipe = t('equipe.rouge')
    else
      @equipe = params[:equipe]
    end

    self.sauver_actionn @partie, params[:equipe], params[:actionn_id]
 

    action_id = self.sauver_actionn @partie, params[:equipe], params[:actionn_id]

    render :partial => 'show', :layout => 'layout_pdf'
  end

  # Fonction; permet de sauvegarder une action en historique
  def sauver_actionn partie, nom_equipe, id_action
    # on cree un nouveau historique
    historique = HistoriqueActionEvenement.new :partie_id => partie.id, :nom_equipe => nom_equipe, :annee => partie.annee_en_cours, :trimestre => partie.trimestre_en_cours
    historique.save
    #
    action = ActionEvenement.find id_action
    #
    historique.action_evenements << action
    # on cree aussi un nouvel conactionevenhistoriqueactionevens
    #con_even_historiqueeven = Conactionevenhistoriqueactioneven.new :action_evenement_id => action.id, :historique_action_evenement_id => historique.id
    #con_even_historiqueeven.save
    return historique.id
  end
end
