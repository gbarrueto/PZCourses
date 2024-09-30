class CreateCourses < ActiveRecord::Migration[7.0]
  def change
    create_table :courses do |t|
      t.string :professor_id
      t.string :mailbox_id
      t.string :description
      t.string :title
      t.string :people_amount
      t.string :date
      t.string :class_type
      t.string :questions_quizz

      t.timestamps
    end
  end
end
