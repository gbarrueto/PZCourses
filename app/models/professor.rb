class Professor < ApplicationRecord
    has_many :courses, dependent: :destroy
    has_many :requests, dependent: :destroy

    validates :name, presence: true
    validates :description, length: { maximum: 500 }
    validates :phone, presence: true, uniqueness: true, length: { is: 11 }
    validates :email, presence: true, uniqueness: true
    validates :password, presence: true
end
