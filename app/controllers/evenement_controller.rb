class EvenementController < ApplicationController

  # Vue; Affiche la vue permettant de tirer un evenement a la fois
  def index
    @partie = Partie.find(params[:partie_id])

    render :update do |page| 
      page.replace_html 'div_contenu_gestion_partie', :partial => 'index'
      page << "document.getElementById('div_loading_area').hide()"
    end
  end

  # Fonction; Tire aleatoirement un evenement pour l'equipe et la categorie choisie
  def tirer
    @partie = Partie.find(params[:partie_id])
    @equipe = params[:equipe]

    @categorie = CategorieActionEvenement.find(params[:evenement_id])

    liste_evenement = @categorie.action_evenements
    logger.info "NB event: #{@categorie.action_evenements.size}"
    choix_random = rand(liste_evenement.size)
    @evenement = liste_evenement[choix_random]

    @pdf = false

    render :update do |page| 
      page.replace_html 'div_afficher_evenement', :partial => 'show'
      page << "document.getElementById('div_loading_area').hide()"
    end   
  end




  # Fonction; Enregistre l'evenement
  def accepter
    @partie = Partie.find(params[:partie_id])
    self.sauver_evenement @partie, params[:equipe], params[:evenement_id], false

    render :update do |page| 
      page.replace_html 'div_afficher_evenement', ''
      page << "document.getElementById('div_loading_area').hide()"
    end   
  end

  # Fonction; Enregistre l'evenement et l'imprime
  def accepter_imprimer
    @partie = Partie.find(params[:partie_id])
    @evenement = ActionEvenement.find params[:evenement_id]
    @categorie = @evenement.categorie_action_evenement
    @equipe = params[:equipe]

    self.sauver_evenement @partie, params[:equipe], params[:evenement_id], true

    render :partial => 'show', :layout => 'layout_pdf'
  end

  # Fonction; Enregistre l'evenement
  def sauver_evenement partie, nom_equipe, id_evenement, a_imprimer
    # on cree un nouveau historique
    historique = HistoriqueActionEvenement.new :partie_id => partie.id, :nom_equipe => nom_equipe, :annee => @partie.annee_en_cours, :trimestre => @partie.trimestre_en_cours
    historique.save

    evenement = ActionEvenement.find id_evenement

    # on cree aussi un nouvel conactionevenhistoriqueactionevens
    con_even_historiqueeven = Conactionevenhistoriqueactioneven.new :action_evenement_id => id_evenement, :historique_action_evenement_id => historique.id
    con_even_historiqueeven.save
  end
end
