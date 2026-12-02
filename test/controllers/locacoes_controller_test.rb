require "test_helper"

class LocacoesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @cliente = Cliente.create!(nome: "Ana Souza")
    @filme = Filme.create!(titulo: "Matrix", genero: "Ficção", ano: 1999)
  end

  test "bloqueia alugar novamente um filme já alugado, sem criar nova locação" do
    post locacoes_path, params: { locacao: { cliente_id: @cliente.id, filme_id: @filme.id } }
    assert_equal 1, Locacao.count

    assert_no_difference("Locacao.count") do
      post locacoes_path, params: { locacao: { cliente_id: @cliente.id, filme_id: @filme.id } }
    end

    assert_response :unprocessable_entity
    assert_match(/já está alugado/, response.body)
    assert_equal 1, Locacao.abertas.count
  end

  test "registrar devolução fecha a locação e libera o filme" do
    locacao = Locacao.create!(cliente: @cliente, filme: @filme)
    assert_not @filme.reload.disponivel?

    patch devolver_locacao_path(locacao)

    assert_redirected_to locacoes_path
    assert locacao.reload.data_devolucao.present?
    assert @filme.reload.disponivel?
    assert_equal 0, Locacao.abertas.count
  end
end
