class RecapitulatifActionCommercialeController < ApplicationController
  
  
  # Vue; Affiche un historique pour chaque equipe de tout ce qui s'est deroule durant la partie
  def index
    @partie = Partie.find params[:partie_id]
    render :update do |page| 
      page.replace_html 'div_contenu_gestion_partie', :partial => 'index'
      page << "document.getElementById('div_loading_area').hide()"
    end

  end
  
  # Fonction; permet de supprime une action commerciale
  def destroy
    @partie = Partie.find params[:partie_id]
    if HistoriqueActionCommerciale.exists?(params[:id])
      HistoriqueActionCommerciale.destroy params[:id]
    end

    render :update do |page| 
      page.replace_html 'div_contenu_gestion_partie', :partial => 'index'
      page << "document.getElementById('div_loading_area').hide()"
    end
  end
end # fin du Controller
