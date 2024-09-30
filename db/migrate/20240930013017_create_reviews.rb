class CreateReviews < ActiveRecord::Migration[7.0]
  def change
    create_table :reviews do |t|
      t.references :course_id, foreign_key: { to_table: courses }
      t.references :student_id, foreign_key: { to_table: students }
      t.integer    :calification
      t.string     :body

      t.timestamps
    end
  end
end
