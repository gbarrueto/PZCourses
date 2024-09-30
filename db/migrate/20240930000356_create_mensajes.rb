class CreateMensajes < ActiveRecord::Migration[7.0]
  def change
    create_table :mensajes do |t|
      t.string :id_buzon
      t.string :id_alumno
      t.string :contenido
      t.string :fecha

      t.timestamps
    end
  end
end
