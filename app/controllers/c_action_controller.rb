class CActionController < ApplicationController
  def index
    @partie = Partie.find(params[:partie_id])

    @liste_categorie_action = CategorieActionEvenement.where :script_id => @partie.id, :est_une_action => true

    # si on arrive pour la premiere fois, alors on donne une valeur a equipe
    if params[:equipe].nil? or params[:equipe] == ""
      @equipe = t('equipe.rouge')
    else
      @equipe = params[:equipe]
    end

    render :update do |page| 
      page.replace_html 'div_contenu_gestion_partie', :partial => 'index'
      page << "document.getElementById('div_loading_area').hide()"
    end
  end
end
