class Question < ApplicationRecord
  belongs_to :test

  has_many :alternatives, dependent: :destroy

  # Para que el formulario de pregunta pueda aceptar también atributos para las alternativas.
  # accepts_nested_attributes_for :alternatives, allow_destroy: true

  # # Al menos una alternativa esta presente.
  # validates_associated :alternatives
  # validates :alternatives, length: { minimum: 1, message: 'There must be at least one alternative.' }

  validates :body, presence: true, length: { maximum: 500 }
end
