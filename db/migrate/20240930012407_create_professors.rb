class CreateProfessors < ActiveRecord::Migration[7.0]
  def change
    create_table :professors do |t|
      t.string :name
      t.string :description
      t.attachment :profile_image
      t.string :phone
      # t.string :email
      # t.string :password

      t.timestamps
    end
  end
end
