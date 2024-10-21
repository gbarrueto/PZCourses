class CreateAdministrators < ActiveRecord::Migration[7.0]
  def change
    create_table :administrators do |t|
      t.string :name
      t.string :description
      #t.string :profile_image
      t.string :phone
      #t.string :email
      #t.string :password

      t.timestamps
    end
  end
end
