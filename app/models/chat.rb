class Chat < ApplicationRecord
  belongs_to :course
  has_many   :messagges, dependent: :destroy, optional: true
end
