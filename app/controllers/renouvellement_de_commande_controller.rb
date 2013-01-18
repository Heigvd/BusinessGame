class RenouvellementDeCommandeController < ApplicationController
  
  # Vue; Affiche la liste des renouvellements de commande
  def index
    @partie = Partie.find(params[:partie_id])
    render :update do |page| 
      page.replace_html 'div_contenu_gestion_partie', :partial => 'index'
      page << "document.getElementById('div_loading_area').hide()"
    end
  end
  
  # Vue; permet d'afficher tous les renouvellements de commandes voulu
  def show
    @partie = Partie.find(params[:partie_id])
    @liste_renouvellement_cmd = Array.new
    @liste_renouvellement_cmd[0] = HistoriqueRenouvellement.find params[:id_r]

    render :partial => 'show', :layout => 'layout_pdf'
    #render :layout => 'layout_pdf' # on utilise le layout pour les pdf
  end
  
  # Fonction; Imprimer tous les renouvellements de commande pour l'annee en cours
  def imprimer_tout_annee_en_cours
    @partie = Partie.find(params[:partie_id])
    @liste_renouvellement_cmd = HistoriqueRenouvellement.where :partie_id => @partie.id, :annee => @partie.annee_en_cours

    render :partial => 'show', :layout => 'layout_pdf'
  end
end
