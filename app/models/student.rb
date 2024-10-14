class Student < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable
  has_many :reviews, dependent: :destroy
  has_many :requests, dependent: :destroy
  has_many :messagges, dependent: :destroy
  has_many :course_students, dependent: :destroy
  has_many :test_historials, dependent: :destroy
  has_many :courses, through: :course_students

  has_many :answers, dependent: :destroy

  validates :name, presence: true
  validates :description, length: { maximum: 500 }
  validates :phone, presence: true, uniqueness: true, length: { is: 11 }
  validates :email, presence: true, uniqueness: true
  # validates :password, presence: true
end
