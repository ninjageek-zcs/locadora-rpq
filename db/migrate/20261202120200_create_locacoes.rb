class CreateLocacoes < ActiveRecord::Migration[8.1]
  def change
    create_table :locacoes do |t|
      t.references :cliente, null: false, foreign_key: true
      t.references :filme, null: false, foreign_key: true
      t.datetime :data_retirada, null: false
      t.datetime :data_devolucao

      t.timestamps
    end

    # Garantia no banco: no máximo uma locação em aberto por filme.
    add_index :locacoes,
              :filme_id,
              unique: true,
              where: "data_devolucao IS NULL",
              name: "index_locacoes_filme_aberta_unico"
  end
end
