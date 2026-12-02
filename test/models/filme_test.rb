require "test_helper"

class FilmeTest < ActiveSupport::TestCase
  test "título é obrigatório" do
    filme = Filme.new(titulo: "")

    assert_not filme.valid?
    assert_includes filme.errors[:titulo], "não pode ficar em branco"
  end

  test "gênero e ano são opcionais" do
    filme = Filme.new(titulo: "Matrix")

    assert filme.valid?
  end

  test "disponibilidade é derivada da locação em aberto" do
    cliente = Cliente.create!(nome: "Ana Souza")
    filme = Filme.create!(titulo: "Matrix")
    assert filme.disponivel?

    Locacao.create!(cliente: cliente, filme: filme)
    assert_not filme.reload.disponivel?

    Locacao.abertas.find_by(filme: filme).update!(data_devolucao: Time.current)
    assert filme.reload.disponivel?
  end
end
