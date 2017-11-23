class CreateConactionevenhistoriqueactionevens < ActiveRecord::Migration
  def self.up
    create_table :conactionevenhistoriqueactionevens do |t|
      t.references :action_evenement
      t.references :historique_action_evenement

      t.timestamps
    end
  end

  def self.down
    drop_table :conactionevenhistoriqueactionevens
  end
end
