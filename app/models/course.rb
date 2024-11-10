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

  has_one_attached :course_image

  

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

  before_create :set_default_course_image

  private

  def create_mailbox_and_chat
    Mailbox.create(course: self)
    Chat.create(course: self)
  end
  
  def set_default_course_image
    unless self.course_image.attached?
      default_img_path = Rails.root.join("app/assets/images/default_course_image.png")
      self.profile_image.attach(io: File.open(default_img_path), filename: "default_course_image.png", content_type: "image/png")
      # self.profile_image.attach(
      #   io: URI.open("https://res.cloudinary.com/dwmphsbyd/image/upload/v1729282831/default_profile_image_godtxc.png"),
      #   filename: "default_profile_image_godtxc.png",
      #   content_type: "image/png"
      # )
    end
  end

end
