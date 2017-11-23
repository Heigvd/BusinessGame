module Parties::GestionPartieHelper
  
  # Fonction; Rend le nombre de renouvellement de commande pour l'annee en cours
  def helper_rendre_nombre_renouvellement_cmd_annee_en_cours partie
    return HistoriqueRenouvellement.rendre_nombre_renouvellement_cmd_annee_en_cours partie
  end
  
end
