class CreateTests < ActiveRecord::Migration[7.0]
  def change
    create_table :tests do |t|
      t.string :course_id
      t.string :name
      t.string :questions_amount

      t.timestamps
    end
  end
end
