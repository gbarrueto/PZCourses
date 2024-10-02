class Course < ApplicationRecord
  belongs_to :mailbox
  belongs_to :professor

  has_many :reviews, dependent: :destroy
  has_many :course_students, dependent: :destroy
  has_many :students, through: :course_students
  has_many :tests, dependent: :destroy
  has_many :requests, foreign_key: "requested_course_id", dependent: :destroy

  # --------------- NEW CHANGES IN MODEL -------------------

  # Para que el formulario de curso pueda aceptar también atributos para los tests.
  accepts_nested_attributes_for :tests, allow_destroy: true

  # Al menos un test esta presente.
  validates_associated :tests
  validates :tests, length: { minimum: 1, message: 'There must be at least one test.' }

  # --------------------------------------------------------

  validates :description, length: { maximum: 500 }
  validates :title, length: { maximum: 64 }
end
