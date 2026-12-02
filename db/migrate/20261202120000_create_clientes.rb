class CreateClientes < ActiveRecord::Migration[8.1]
  def change
    create_table :clientes do |t|
      t.string :nome, null: false
      t.string :telefone
      t.string :email

      t.timestamps
    end
  end
end
