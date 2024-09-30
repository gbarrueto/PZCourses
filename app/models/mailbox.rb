class Mailbox < ApplicationRecord
    has_one :curso
    has_many :mensajes, dependent: :destroy
end
