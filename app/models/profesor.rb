class Profesor < ApplicationRecord
    has_many :cursos, dependent: :destroy
    has_many :solicitudes, dependent: :destroy

    validates :nombre, presence: true
    validates :descripcion, length: { maximum: 500 }
    validates :numero_de_telefono, presence: true, uniqueness: true, length: { is: 11 }
    validates :correo, presence: true, uniqueness: true
    validates :contrasena, presence: true
end
