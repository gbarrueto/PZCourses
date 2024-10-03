class CreateMailboxes < ActiveRecord::Migration[7.0]
  def change
    create_table :mailboxes do |t|
      t.references :course, null: false, foreign_key: true
      t.integer :message_amount

      t.timestamps
    end
  end
end
