class Course < ApplicationRecord

    # Define modalidades de curso.

  CLASS_TYPES = ['Presencial','Semi-presencial','Virtual'].freeze

  after_create :create_mailbox_and_chat
  
  has_one    :mailbox, dependent: :destroy
  has_one    :chat, dependent: :destroy
  belongs_to :professor

  has_many :reviews, dependent: :destroy
  has_many :course_students, dependent: :destroy
  has_many :students, through: :course_students
  has_many :tests, dependent: :destroy
  has_many :requests, foreign_key: "requested_course_id", dependent: :destroy
  has_many :sections, dependent: :destroy

  

  # Para que el formulario de curso pueda aceptar también atributos para los tests.
  accepts_nested_attributes_for :tests, allow_destroy: true

  # Al menos un test esta presente.
  validates_associated :tests
  validates :tests, length: { minimum: 0, message: 'There must be at least one test.' }

  # --------------------------------------------------------

  validates :title, presence: true, uniqueness: true
  validates :description, presence: true, length: { maximum: 500 }
  validates :title, length: { maximum: 64 }
  validates :class_type, presence: true, inclusion: { in: CLASS_TYPES }

  private

  def create_mailbox_and_chat
    Mailbox.create(course: self)
    Chat.create(course: self)
  end
end
