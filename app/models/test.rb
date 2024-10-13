class Test < ApplicationRecord
  
  belongs_to :course
  has_many :questions, dependent: :destroy
  has_many :test_historials, dependent: :destroy

  
  accepts_nested_attributes_for :questions, allow_destroy: true

  after_create :increment_course_tests
  after_destroy :decrement_course_tests

  private

  def increment_course_tests
    course.update(questions_quizz: course.tests.count)
  end

  def decrement_course_tests
    course.update(questions_quizz: course.tests.count)
  end
  
end
