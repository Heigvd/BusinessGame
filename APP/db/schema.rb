# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# Note that this schema.rb definition is the authoritative source for your
# database schema. If you need to create the application database on another
# system, you should be using db:schema:load, not running all the migrations
# from scratch. The latter is a flawed and unsustainable approach (the more migrations
# you'll amass, the slower it'll run and the greater likelihood for issues).
#
# It's strongly recommended to check this file into your version control system.

ActiveRecord::Schema.define(:version => 20110622124301) do

  create_table "action_evenements", :force => true do |t|
    t.string   "nom"
    t.text     "description"
    t.integer  "categorie_action_evenement_id"
    t.datetime "created_at"
    t.datetime "updated_at"
  end

  create_table "categorie_action_evenements", :force => true do |t|
    t.string   "nom"
    t.boolean  "est_une_action"
    t.integer  "script_id"
    t.datetime "created_at"
    t.datetime "updated_at"
  end

  create_table "conactionevenhistoriqueactionevens", :force => true do |t|
    t.integer  "action_evenement_id"
    t.integer  "historique_action_evenement_id"
    t.datetime "created_at"
    t.datetime "updated_at"
  end

  create_table "conmarcheeffets", :force => true do |t|
    t.integer  "marche_id"
    t.integer  "effet_id"
    t.datetime "created_at"
    t.datetime "updated_at"
  end

  create_table "effets", :force => true do |t|
    t.string   "nom"
    t.integer  "valeur"
    t.string   "domaine"
    t.integer  "nombre_de_trimestre"
    t.integer  "action_evenement_id"
    t.datetime "created_at"
    t.datetime "updated_at"
  end

  create_table "historiques", :force => true do |t|
    t.string   "type"
    t.string   "nom_equipe"
    t.integer  "annee"
    t.integer  "trimestre"
    t.integer  "partie_id"
    t.integer  "delai_de_livraison"
    t.integer  "delai_de_paiement"
    t.integer  "quantite"
    t.float    "prix_unitaire"
    t.integer  "marche_id"
    t.integer  "publicite"
    t.integer  "prospection"
    t.datetime "created_at"
    t.datetime "updated_at"
  end

  create_table "impact_animateurs", :force => true do |t|
    t.string   "equipe"
    t.integer  "annee"
    t.integer  "trimestre"
    t.integer  "valeur"
    t.integer  "marche_id"
    t.integer  "partie_id"
    t.datetime "created_at"
    t.datetime "updated_at"
  end

  create_table "marches", :force => true do |t|
    t.string   "marche_zone"
    t.string   "marche_clientele"
    t.integer  "script_id"
    t.datetime "created_at"
    t.datetime "updated_at"
  end

  create_table "parametres", :force => true do |t|
    t.string   "nom"
    t.integer  "annee"
    t.integer  "valeur"
    t.integer  "trimestre"
    t.string   "type"
    t.integer  "marche_id"
    t.integer  "script_id"
    t.datetime "created_at"
    t.datetime "updated_at"
  end

  create_table "scripts", :force => true do |t|
    t.string   "nom"
    t.integer  "nombre_annee"
    t.integer  "annee_en_cours"
    t.integer  "trimestre_en_cours"
    t.integer  "coefficient_quantite_marche"
    t.integer  "coefficient_prix"
    t.string   "type"
    t.datetime "created_at"
    t.datetime "updated_at"
  end

end
