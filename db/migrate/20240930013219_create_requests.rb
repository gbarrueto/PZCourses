class CreateRequests < ActiveRecord::Migration[7.0]
  def change
    create_table :requests do |t|
      t.string :student_id
      t.string :requested_course
      t.string :professor_id
      t.string :description
      t.string :date_course_range
      t.string :status
      t.string :type

      t.timestamps
    end
  end
end
