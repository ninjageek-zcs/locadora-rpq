class CreateFilmes < ActiveRecord::Migration[8.1]
  def change
    create_table :filmes do |t|
      t.string :titulo, null: false
      t.string :genero
      t.integer :ano

      t.timestamps
    end
  end
end
