class CreateHistoriques < ActiveRecord::Migration
  def self.up
    create_table :historiques do |t|
      t.string :type
      
      t.string :nom_equipe
      t.integer :annee
      t.integer :trimestre
      
      t.references :partie
      
      # historique_vente (contient historique_action_commerciale et historique_renouvellement)
      t.integer :delai_de_livraison
      t.integer :delai_de_paiement
      t.integer :quantite
      t.float :prix_unitaire
      
      t.references :marche
      
      # historique_action_commerciale
      t.integer :publicite
      t.integer :prospection
      
      t.timestamps
    end
  end

  def self.down
    drop_table :historiques
  end
end
