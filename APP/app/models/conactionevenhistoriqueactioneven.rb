class Conactionevenhistoriqueactioneven < ActiveRecord::Base
  belongs_to :action_evenement
  belongs_to :historique_action_evenement
end
