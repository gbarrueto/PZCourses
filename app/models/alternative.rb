class Alternative < ApplicationRecord

  belongs_to :question

  has_one :answer


  validate :only_one_correct_answer
  validates :body, presence: true

  private

  def only_one_correct_answer
    if correct && question.alternatives.where(correct: true).exists?
      errors.add(:correct, 'Solo una alternativa puede ser correcta.')
    end
  end

end