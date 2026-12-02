class Cliente < ApplicationRecord
  has_many :locacoes, class_name: "Locacao", dependent: :restrict_with_error

  validates :nome, presence: true

  normalizes :email, with: ->(email) { email.strip.downcase }
  normalizes :telefone, with: ->(telefone) { telefone.strip }
end
