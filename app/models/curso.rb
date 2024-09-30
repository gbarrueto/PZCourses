class Curso < ApplicationRecord
    belongs_to :buzon

    has_many :resenas, dependent: :destroy
    has_many :alumnos_cursos, dependent: :destroy
    has_many :alumnos, through: :alumno_cursos
    has_many :evaluaciones, dependent: :destroy
end
