class Message < ApplicationRecord
  belongs_to :mailbox
  belongs_to :user, polymorphic: true

  validates :body, length: { maximum: 1000 }
end
