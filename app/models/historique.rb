class Historique < ActiveRecord::Base
  belongs_to :partie

  #/** validations */
  validates_presence_of :nom_equipe
  validates_presence_of :annee
  validates_presence_of :trimestre

  validates_numericality_of :annee, :only_integer => true
  validates_numericality_of :trimestre, :only_integer => true
end
