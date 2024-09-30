class CreateResenas < ActiveRecord::Migration[7.0]
  def change
    create_table :resenas do |t|
      t.string :id_curso
      t.string :id_alumno
      t.string :calificacion
      t.string :contenido

      t.timestamps
    end
  end
end
