class Locacao < ApplicationRecord
  self.table_name = "locacoes"

  MENSAGEM_FILME_INDISPONIVEL = "já está alugado. Registre a devolução antes de alugar novamente.".freeze

  belongs_to :cliente
  belongs_to :filme

  before_validation :definir_data_retirada, on: :create
  validate :filme_deve_estar_disponivel, on: :create

  scope :abertas, -> { where(data_devolucao: nil) }
  scope :fechadas, -> { where.not(data_devolucao: nil) }

  def aberta?
    data_devolucao.nil?
  end

  def fechada?
    !aberta?
  end

  def devolver!
    return false unless aberta?

    update(data_devolucao: Time.current)
  end

  private

  def definir_data_retirada
    self.data_retirada ||= Time.current
  end

  def filme_deve_estar_disponivel
    return if filme_id.blank?
    return unless Locacao.abertas.where(filme_id: filme_id).exists?

    errors.add(:filme, MENSAGEM_FILME_INDISPONIVEL)
  end
end
