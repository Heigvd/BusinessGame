class HistoriqueActionEvenement < Historique
  has_many :conactionevenhistoriqueactionevens, :source => 'conactionevenhistoriqueactioneven', :dependent => :destroy
  has_many :action_evenements, :through => :conactionevenhistoriqueactionevens, :source => 'action_evenement'
end
