class Effet < ActiveRecord::Base
  belongs_to :action_evenement
  
  has_many :conmarcheeffets, :source => 'conmarcheeffet', :dependent => :destroy
  has_many :marches, :through => :conmarcheeffets, :source => 'marche'

  #/** validations */
  validates_presence_of :nom
  validates_presence_of :valeur
  validates_presence_of :domaine
  validates_presence_of :nombre_de_trimestre

  validates_numericality_of :valeur, :only_integer => true
  validates_numericality_of :nombre_de_trimestre, :only_integer => true
end
