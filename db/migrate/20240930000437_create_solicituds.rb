class CreateSolicituds < ActiveRecord::Migration[7.0]
  def change
    create_table :solicituds do |t|
      t.string :id_alumno
      t.string :curso_solicitado
      t.string :id_profesor
      t.string :descripcion
      t.string :rango_de_fecha_de_curso
      t.string :estado
      t.string :tipo

      t.timestamps
    end
  end
end
