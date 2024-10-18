require 'open-uri'

class Student < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable
  has_many :reviews, dependent: :destroy
  has_many :requests, dependent: :destroy
  has_many :messagges, as: :user, dependent: :destroy
  has_many :course_students, dependent: :destroy
  has_many :test_historials, dependent: :destroy
  has_many :courses, through: :course_students
  has_one_attached :profile_image

  has_many :answers, dependent: :destroy

  validates :name, presence: true
  validates :description, length: { maximum: 500 }
  validates :phone, presence: true, uniqueness: true, length: { is: 11 }
  validates :email, presence: true, uniqueness: true
  # validates :password, presence: true
  
  before_create :set_default_profile_image
  
  private
  
  def set_default_profile_image
    unless self.profile_image.attached?
      # default_pimg_path = Rails.root.join("public/images/default_profile_image.png")
      # self.profile_image.attach(io: File.open(default_pimg_path), filename: "default_profile_image.png", content_type: "image/png")
      self.profile_image.attach(
        io: URI.open("https://res.cloudinary.com/dwmphsbyd/image/upload/v1729282831/default_profile_image_godtxc.png"),
        filename: "default_profile_image_godtxc.png",
        content_type: "image/png"
      )
    end
  end
end
