class TestHistorial < ApplicationRecord

  belongs_to :student
  belongs_to :test

  has_many :answers, dependent: :destroy
  

  # Este método devuelve las respuestas incorrectas del TestHistorial actual
  def incorrect_answers
    answers.select do |answer|
      !answer.alternative.correct?
    end
  end


end
