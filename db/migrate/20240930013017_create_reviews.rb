class CreateReviews < ActiveRecord::Migration[7.0]
  def change
    create_table :reviews do |t|
      t.string :course_id
      t.string :student_id
      t.string :calification
      t.string :body

      t.timestamps
    end
  end
end
