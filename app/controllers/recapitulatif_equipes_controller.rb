class RecapitulatifEquipesController < ApplicationController
  
  @partie
  
  # Vue; Affiche un historique pour chaque equipe de tout ce qui s'est deroule durant la partie
  def index
    @partie = Partie.find params[:id]
  end
end
