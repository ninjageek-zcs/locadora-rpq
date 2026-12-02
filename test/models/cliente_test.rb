require "test_helper"

class ClienteTest < ActiveSupport::TestCase
  test "nome é obrigatório" do
    cliente = Cliente.new(nome: "")

    assert_not cliente.valid?
    assert_includes cliente.errors[:nome], "não pode ficar em branco"
  end

  test "telefone e e-mail são opcionais" do
    cliente = Cliente.new(nome: "Ana Souza")

    assert cliente.valid?
  end
end
