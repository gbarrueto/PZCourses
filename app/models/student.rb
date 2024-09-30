class Student < ApplicationRecord
    has_many :resenas, dependent: :destroy
    has_many :solicitudes, dependent: :destroy
    has_many :mensajes, dependent: :destroy
    has_many :alumno_cursos, dependent: :destroy
    has_many :cursos, through: :alumno_cursos

    validates :nombre, presence: true
    validates :descripcion, length: { maximum: 500 }
    validates :numero_de_telefono, presence: true, uniqueness: true, length: { is: 11 }
    validates :correo, presence: true, uniqueness: true
    validates :contrasena, presence: true
end
