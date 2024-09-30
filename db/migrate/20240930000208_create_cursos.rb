class CreateCursos < ActiveRecord::Migration[7.0]
  def change
    create_table :cursos do |t|
      t.references :id_profesor
      t.references :id_buzon
      t.string :descripcion
      t.string :titulo
      t.integer :cantidad_de_personas
      t.string :fecha
      t.string :tipo_de_clases
      t.string :quiz_de_preguntas

      t.timestamps
    end
  end
end
