class CreateTestHistorials < ActiveRecord::Migration[7.0]
  def change
    create_table :test_historials do |t|
      t.references :student,  null: false, foreign_key: true
      t.references :test, null: false, foreign_key: true
      t.integer :correct_questions
      t.integer :total_questions
      t.date :initial_date
      t.date :final_date

      t.timestamps
    end
  end
end
