class Mailbox < ApplicationRecord
  belongs_to :course
  has_many   :messages, dependent: :destroy
end
