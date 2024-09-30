class CreateAlumnoCursos < ActiveRecord::Migration[7.0]
  def change
    create_table :alumno_cursos do |t|
      t.string :id_alumno
      t.string :id_curso

      t.timestamps
    end
  end
end
