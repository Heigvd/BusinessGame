class HistoriqueVente < Historique
  
  belongs_to :marche

  # validations
  validates_presence_of :delai_de_livraison
  validates_presence_of :delai_de_paiement
  validates_presence_of :quantite
  validates_presence_of :prix_unitaire

  validates_numericality_of :delai_de_livraison, :only_integer => true
  validates_numericality_of :delai_de_paiement, :only_integer => true
  validates_numericality_of :quantite, :only_integer => true
  validates_numericality_of :prix_unitaire#, :only_integer => true
  
end # fin de HistoriqueVente
