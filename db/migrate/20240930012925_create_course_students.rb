class CreateCourseStudents < ActiveRecord::Migration[7.0]
  def change
    create_table :course_students do |t|
      t.references :student_id, foreign_key: { to_table: students }
      t.references :course_id, foreign_key: { to_table: courses }

      t.timestamps
    end
  end
end
