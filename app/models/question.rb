class Question < ApplicationRecord

  belongs_to :test
  has_many :alternatives, dependent: :destroy

  has_one :answer

  accepts_nested_attributes_for :alternatives, allow_destroy: true

  after_create :increment_test_questions
  after_destroy :decrement_test_questions

  validates :body, presence: true

  private

  def increment_test_questions
    test.update(questions_amount: test.questions.count)
  end

  def decrement_test_questions
    test.update(questions_amount: test.questions.count)
  end
  
end
