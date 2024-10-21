class AddUserToMessages < ActiveRecord::Migration[7.0]
  def change
    add_reference :messages, :user, polymorphic: true, null: true
  end
end
