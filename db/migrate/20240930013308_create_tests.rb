class CreateTests < ActiveRecord::Migration[7.0]
  def change
    create_table :tests do |t|
      t.references :course_id
      t.string :name
      t.integer :questions_amount

      t.timestamps
    end
  end
end
