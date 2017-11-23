class ParametreMarcheAnneeTrimestre < Parametre
  belongs_to :marche

  #/** validations */
  validates_presence_of :trimestre

  validates_numericality_of :trimestre, :only_integer => true
end
