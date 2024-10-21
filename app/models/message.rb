class Message < ApplicationRecord
  belongs_to :mailbox, optional: true
  belongs_to :chat, optional: true
  belongs_to :user, polymorphic: true, optional: true

  validates :body, length: { maximum: 1000 }
end
