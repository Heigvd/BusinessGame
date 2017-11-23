class ActionEvenement < ActiveRecord::Base
  belongs_to :categorie_action_evenement
  
  has_many :conactionevenhistoriqueactionevens, :source => 'conactionevenhistoriqueactioneven', :dependent => :destroy
  has_many :historique_action_evenements, :through => :conactionevenhistoriqueactionevens, :source => 'historique_action_evenement'

  has_many :effets, :dependent => :destroy

  #/** validations */
  validates_presence_of :nom
  validates_presence_of :description
end
