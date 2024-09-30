class CreateAdministradors < ActiveRecord::Migration[7.0]
  def change
    create_table :administradors do |t|
      t.string :nombre
      t.string :descripcion
      t.string :imagen_de_perfil
      t.string :numero_de_telefono
      t.string :correo
      t.string :contrasena

      t.timestamps
    end
  end
end
