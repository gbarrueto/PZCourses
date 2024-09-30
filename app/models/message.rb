class Message < ApplicationRecord
    belongs_to :mailbox
    belongs_to :student

    validates :body, length: { maximum: 500 }
end
