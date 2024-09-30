class Mailbox < ApplicationRecord
    has_one :course
    has_many :messagges, dependent: :destroy
end
