class CreateMarches < ActiveRecord::Migration
  def self.up
    create_table :marches do |t|
      t.string :marche_zone
      t.string :marche_clientele
      
      t.references :script

      t.timestamps
    end
  end

  def self.down
    drop_table :marches
  end
end
