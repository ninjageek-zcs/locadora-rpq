# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_12_02_120200) do
  create_table "clientes", force: :cascade do |t|
    t.string "nome", null: false
    t.string "telefone"
    t.string "email"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "filmes", force: :cascade do |t|
    t.string "titulo", null: false
    t.string "genero"
    t.integer "ano"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "locacoes", force: :cascade do |t|
    t.integer "cliente_id", null: false
    t.integer "filme_id", null: false
    t.datetime "data_retirada", null: false
    t.datetime "data_devolucao"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["cliente_id"], name: "index_locacoes_on_cliente_id"
    t.index ["filme_id"], name: "index_locacoes_filme_aberta_unico", unique: true, where: "data_devolucao IS NULL"
    t.index ["filme_id"], name: "index_locacoes_on_filme_id"
  end

  add_foreign_key "locacoes", "clientes"
  add_foreign_key "locacoes", "filmes"
end
