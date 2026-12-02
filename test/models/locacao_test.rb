require "test_helper"

class LocacaoTest < ActiveSupport::TestCase
  setup do
    @cliente = Cliente.create!(nome: "Ana Souza")
    @filme = Filme.create!(titulo: "Matrix", genero: "Ficção", ano: 1999)
    @locacao = Locacao.create!(cliente: @cliente, filme: @filme)
  end

  test "preenche a data de retirada automaticamente" do
    assert_not_nil @locacao.data_retirada
    assert @locacao.aberta?
  end

  test "não permite alugar um filme que já está com locação em aberto" do
    nova_locacao = Locacao.new(cliente: @cliente, filme: @filme)

    assert_not nova_locacao.valid?
    assert_includes nova_locacao.errors[:filme], Locacao::MENSAGEM_FILME_INDISPONIVEL

    assert_no_difference("Locacao.count") do
      nova_locacao.save
    end
  end

  test "libera o filme para uma nova locação após a devolução" do
    @locacao.update!(data_devolucao: Time.current)

    assert @locacao.reload.fechada?
    assert @filme.reload.disponivel?

    nova_locacao = Locacao.create!(cliente: @cliente, filme: @filme)

    assert nova_locacao.aberta?
    assert_not @filme.reload.disponivel?
  end

  test "o índice único parcial do banco impede duas locações abertas para o mesmo filme" do
    assert_raises(ActiveRecord::RecordNotUnique) do
      Locacao.insert_all!([
        {
          cliente_id: @cliente.id,
          filme_id: @filme.id,
          data_retirada: Time.current,
          created_at: Time.current,
          updated_at: Time.current
        }
      ])
    end
  end
end
