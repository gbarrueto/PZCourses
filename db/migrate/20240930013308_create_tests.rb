class CreateTests < ActiveRecord::Migration[7.0]
  def change
    create_table :tests do |t|
      t.references :course, null: false, foreign_key: true
      t.string :name
      t.string :contents
      t.integer :questions_amount

      t.timestamps
    end
  end
end
