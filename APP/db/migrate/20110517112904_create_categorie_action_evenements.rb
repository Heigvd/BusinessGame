class CreateCategorieActionEvenements < ActiveRecord::Migration
  def self.up
    create_table :categorie_action_evenements do |t|
      t.string :nom
      t.boolean :est_une_action
      
      t.references :script

      t.timestamps
    end
  end

  def self.down
    drop_table :categorie_action_evenements
  end
end
