class CreateScripts < ActiveRecord::Migration
  def self.up
    create_table :scripts do |t|
      t.string :nom
      t.integer :nombre_annee
      t.integer :annee_en_cours
      t.integer :trimestre_en_cours
      t.integer :coefficient_quantite_marche
      t.integer :coefficient_prix
      
      t.string :type

      t.timestamps
    end
  end

  def self.down
    drop_table :scripts
  end
end
