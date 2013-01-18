class CreateActionEvenements < ActiveRecord::Migration
  def self.up
    create_table :action_evenements do |t|
      t.string :nom
      t.text :description
      
      t.references :categorie_action_evenement

      t.timestamps
    end
  end

  def self.down
    drop_table :action_evenements
  end
end
