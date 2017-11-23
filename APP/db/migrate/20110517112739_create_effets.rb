class CreateEffets < ActiveRecord::Migration
  def self.up
    create_table :effets do |t|
      t.string :nom
      t.integer :valeur
      t.string :domaine
      t.integer :nombre_de_trimestre
      
      t.references :action_evenement

      t.timestamps
    end
  end

  def self.down
    drop_table :effets
  end
end
