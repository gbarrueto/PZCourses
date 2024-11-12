class Test < ApplicationRecord
  
  belongs_to :course
  has_many :questions, dependent: :destroy
  has_many :test_historials, dependent: :destroy

  
  accepts_nested_attributes_for :questions, allow_destroy: true

  after_create :increment_course_tests
  after_destroy :decrement_course_tests

  validates :name, presence: true, uniqueness: true
  validates :contents, presence: true

  
  # Método para contar las respuestas correctas
  def correct_count(answers)
    correct_answers = 0
    
    questions.each do |question|
      # Encuentra la respuesta del estudiante para la pregunta actual
      student_answer = answers.find_by(question_id: question.id)
      
      # Verifica si la respuesta seleccionada es la correcta
      if student_answer.present? && student_answer.alternative.correct
        correct_answers += 1
      end
    end
    
    correct_answers
  end
  
  private
  
  def increment_course_tests
    course.update(questions_quizz: course.tests.count)
  end

  def decrement_course_tests
    course.update(questions_quizz: course.tests.count)
  end
  
end
