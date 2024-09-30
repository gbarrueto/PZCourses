class CreateRequests < ActiveRecord::Migration[7.0]
  def change
    create_table :requests do |t|
      t.references :student_id
      t.references :requested_course
      t.referenes :professor_id
      t.string :description
      t.date :date_course_range
      t.string :status
      t.string :type

      t.timestamps
    end
  end
end
