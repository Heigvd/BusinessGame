class Marche < ActiveRecord::Base
  belongs_to :script
  
  has_many :conmarcheeffets, :source => 'conmarcheeffet'
  has_many :effets, :through => :conmarcheeffets, :source => 'effet'

  has_many :marche_annees
  has_many :marche_annee_trimestres
  has_many :historique_ventes
  has_many :impact_animateur

  #/** validations */
  validates_presence_of :marche_zone
  validates_presence_of :marche_clientele
end
