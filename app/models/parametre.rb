class Parametre < ActiveRecord::Base
  belongs_to :script

  #/** validations */
  validates_presence_of :nom
  validates_presence_of :annee
  validates_presence_of :valeur

  validates_numericality_of :annee, :only_integer => true
  validates_numericality_of :valeur, :only_integer => true
end
