class CreateMessages < ActiveRecord::Migration[7.0]
  def change
    create_table :messages do |t|
      t.references :mailbox_id
      t.references :student_id
      t.string     :body
      t.date       :date

      t.timestamps
    end
  end
end
