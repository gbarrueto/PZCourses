class CreateCourses < ActiveRecord::Migration[7.0]
  def change
    create_table :courses do |t|
      t.references :professor_id, foreign_key: { to_table: :professors }
      t.references :mailbox_id, foreign_key: { to_table: :mailboxes }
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
