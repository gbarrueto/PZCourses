class CreateMessages < ActiveRecord::Migration[7.0]
  def change
    create_table :messages do |t|
      t.references :mailbox, null: false, foreign_key: true
      t.references :student, null: false, foreign_key: true
      t.string     :body
      t.date       :date

      t.timestamps
    end
  end
end
