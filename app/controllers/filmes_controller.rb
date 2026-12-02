class FilmesController < ApplicationController
  before_action :set_filme, only: %i[edit update destroy]

  def index
    @filmes = Filme.includes(:locacao_aberta).order(:titulo)
  end

  def new
    @filme = Filme.new
  end

  def create
    @filme = Filme.new(filme_params)

    if @filme.save
      redirect_to filmes_path, notice: "Filme cadastrado com sucesso."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @filme.update(filme_params)
      redirect_to filmes_path, notice: "Filme atualizado com sucesso."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    if @filme.destroy
      redirect_to filmes_path, notice: "Filme removido com sucesso."
    else
      redirect_to filmes_path, alert: @filme.errors.full_messages.to_sentence
    end
  end

  private

  def set_filme
    @filme = Filme.find(params[:id])
  end

  def filme_params
    params.require(:filme).permit(:titulo, :genero, :ano)
  end
end
