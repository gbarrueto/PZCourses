class CreateBuzons < ActiveRecord::Migration[7.0]
  def change
    create_table :buzons do |t|
      t.integer :cantidad_mensajes

      t.timestamps
    end
  end
end
