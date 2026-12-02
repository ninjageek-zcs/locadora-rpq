class ClientesController < ApplicationController
  before_action :set_cliente, only: %i[edit update destroy]

  def index
    @clientes = Cliente.order(:nome)
  end

  def new
    @cliente = Cliente.new
  end

  def create
    @cliente = Cliente.new(cliente_params)

    if @cliente.save
      redirect_to clientes_path, notice: "Cliente cadastrado com sucesso."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @cliente.update(cliente_params)
      redirect_to clientes_path, notice: "Cliente atualizado com sucesso."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    if @cliente.destroy
      redirect_to clientes_path, notice: "Cliente removido com sucesso."
    else
      redirect_to clientes_path, alert: @cliente.errors.full_messages.to_sentence
    end
  end

  private

  def set_cliente
    @cliente = Cliente.find(params[:id])
  end

  def cliente_params
    params.require(:cliente).permit(:nome, :telefone, :email)
  end
end
