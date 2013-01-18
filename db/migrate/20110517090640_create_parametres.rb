class CreateParametres < ActiveRecord::Migration
  def self.up
    create_table :parametres do |t|
      t.string :nom
      t.integer :annee
      t.integer :valeur
      t.integer :trimestre
      
      t.string :type
      
      t.references :marche
      t.references :script

      t.timestamps
    end
  end

  def self.down
    drop_table :parametres
  end
end
