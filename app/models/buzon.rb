class Buzon < ApplicationRecord
    has_one :curso
    has_many :mensajes, dependent: :destroy
end
