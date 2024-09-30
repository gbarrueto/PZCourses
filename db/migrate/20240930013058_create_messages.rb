class CreateMessages < ActiveRecord::Migration[7.0]
  def change
    create_table :messages do |t|
      t.string :mailbox_id
      t.string :student_id
      t.string :body
      t.string :date

      t.timestamps
    end
  end
end
