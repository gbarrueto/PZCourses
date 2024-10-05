class CreateRequests < ActiveRecord::Migration[7.0]
  def change
    create_table :requests do |t|
      t.references :student, null: false, foreign_key: true
      t.references :requested_course, foreign_key: { to_table: :courses }
      t.references :professor, null: false, foreign_key: true
      t.string :description
      t.date :date_course_range
      t.string :status
      t.string :request_type

      t.timestamps
    end
  end
end
