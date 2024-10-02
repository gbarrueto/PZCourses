class Test < ApplicationRecord
  belongs_to :course

  has_many :questions, dependent: :destroy

  # Para que el formulario de test pueda aceptar también atributos para las preguntas.
  # accepts_nested_attributes_for :questions, allow_destroy: true

  # Al menos una pregunta esta presente.
  # validates_associated :questions
  # validates :questions, length: { minimum: 1, message: 'There must be at least one question.' }

  validates :name, presence: true, length: { maximum: 50 }
  validates :questions_amount, presence: true, numericality: { only_integer: true, greater_than: 0 }
  
end
