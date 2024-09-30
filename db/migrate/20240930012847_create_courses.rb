class CreateCourses < ActiveRecord::Migration[7.0]
  def change
    create_table :courses do |t|
      t.references :professor, null: false, foreign_key: true
      t.references :mailbox, null: false, foreign_key: true
      t.string :description
      t.string :title
      t.integer :people_amount
      t.date :date
      t.string :class_type
      t.string :questions_quizz

      t.timestamps
    end
  end
end
