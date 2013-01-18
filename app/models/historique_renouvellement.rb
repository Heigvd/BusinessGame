class HistoriqueRenouvellement < HistoriqueVente
  
  # Fonction; rend le nombre de renouvellement de commande de l'annee en cours
  def HistoriqueRenouvellement.rendre_nombre_renouvellement_cmd_annee_en_cours partie
    # on recherche tous les r. de c. de la partie pour l'annee en cours
    liste_r = HistoriqueRenouvellement.where :partie_id => partie.id, :annee => partie.annee_en_cours
    return liste_r.size
  end
  
  # Fonction; rend les renouvellements de commande pour une annee et une equipe
  def HistoriqueRenouvellement.rendre_renouvellement_cmd_annee_en_cours partie, annee, nom_equipe
    # on recherche tous les r. de c. de la partie pour l'annee
    liste_r = HistoriqueRenouvellement.where :partie_id => partie.id, :annee => annee, :nom_equipe => nom_equipe
    return liste_r
  end
  
end # fin de HistoriqueRenouvellement
