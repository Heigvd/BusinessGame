class CreateConmarcheeffets < ActiveRecord::Migration
  def self.up
    create_table :conmarcheeffets do |t|
      t.references :marche
      t.references :effet

      t.timestamps
    end
  end

  def self.down
    drop_table :conmarcheeffets
  end
end
