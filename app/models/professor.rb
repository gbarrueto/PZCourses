class Professor < ApplicationRecord
    has_many :courses, dependent: :destroy
    has_many :requests, dependent: :destroy

    validates :nombre, presence: true
    validates :descripcion, length: { maximum: 500 }
    validates :numero_de_telefono, presence: true, uniqueness: true, length: { is: 11 }
    validates :correo, presence: true, uniqueness: true
    validates :contrasena, presence: true
end
