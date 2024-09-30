class CreateEvaluacions < ActiveRecord::Migration[7.0]
  def change
    create_table :evaluacions do |t|
      t.string :id_curso
      t.string :nombre
      t.string :cantidad_preguntas

      t.timestamps
    end
  end
end
