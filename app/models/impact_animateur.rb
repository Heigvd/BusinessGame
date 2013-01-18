class ImpactAnimateur < ActiveRecord::Base
  belongs_to :partie
  belongs_to :marche
  
  # Validations
  validates_presence_of :equipe
  validates_presence_of :annee
  validates_presence_of :trimestre
  validates_presence_of :valeur
  
  validates_numericality_of :annee, :only_integer => true
  validates_numericality_of :trimestre, :only_integer => true
  validates_numericality_of :valeur, :only_integer => true
end
