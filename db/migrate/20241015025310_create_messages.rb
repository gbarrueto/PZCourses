class CreateMessages < ActiveRecord::Migration[7.0]
  def change
    create_table :messages do |t|
      t.references :mailbox, null: true, foreign_key: true
      t.references :chat, null: true, foreign_key: true
      # t.string :user
      t.string     :body
      t.date       :date

      t.timestamps
    end
  end
end
