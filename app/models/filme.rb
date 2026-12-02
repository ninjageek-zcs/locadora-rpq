class Filme < ApplicationRecord
  has_many :locacoes, class_name: "Locacao", dependent: :restrict_with_error
  has_one :locacao_aberta, -> { where(data_devolucao: nil) }, class_name: "Locacao"

  validates :titulo, presence: true
  validates :ano,
            numericality: {
              only_integer: true,
              greater_than_or_equal_to: 1888,
              less_than_or_equal_to: -> { Date.current.year + 5 }
            },
            allow_nil: true

  # A disponibilidade é sempre derivada das locações em aberto.
  def disponivel?
    locacao_aberta.nil?
  end

  def status
    disponivel? ? "Disponível" : "Alugado"
  end
end
