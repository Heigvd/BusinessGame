class CreateImpactAnimateurs < ActiveRecord::Migration
  def self.up
    create_table :impact_animateurs do |t|
      t.string :equipe
      t.integer :annee
      t.integer :trimestre
      t.integer :valeur
      
      t.references :marche
      t.references :partie

      t.timestamps
    end
  end

  def self.down
    drop_table :impact_animateurs
  end
end
