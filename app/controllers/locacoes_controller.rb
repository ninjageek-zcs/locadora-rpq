class LocacoesController < ApplicationController
  before_action :set_locacao, only: :devolver

  def index
    @locacoes = Locacao.abertas.includes(:cliente, :filme).order(data_retirada: :asc)
  end

  def new
    @locacao = Locacao.new
    carregar_opcoes
  end

  def create
    @locacao = Locacao.new(locacao_params)

    if @locacao.save
      redirect_to locacoes_path,
                  notice: "Locação registrada. O filme \"#{@locacao.filme.titulo}\" está alugado até a devolução."
    else
      carregar_opcoes
      render :new, status: :unprocessable_entity
    end
  rescue ActiveRecord::RecordNotUnique
    @locacao.errors.add(:filme, Locacao::MENSAGEM_FILME_INDISPONIVEL)
    carregar_opcoes
    render :new, status: :unprocessable_entity
  end

  def devolver
    if @locacao.aberta?
      @locacao.update!(data_devolucao: Time.current)
      redirect_to locacoes_path,
                  notice: "Devolução registrada. O filme \"#{@locacao.filme.titulo}\" voltou a ficar disponível."
    else
      redirect_to locacoes_path, alert: "Esta locação já foi devolvida."
    end
  end

  private

  def set_locacao
    @locacao = Locacao.find(params[:id])
  end

  def locacao_params
    params.require(:locacao).permit(:cliente_id, :filme_id)
  end

  def carregar_opcoes
    @clientes = Cliente.order(:nome)
    @filmes = Filme.includes(:locacao_aberta).order(:titulo)
  end
end
