class Question < ApplicationRecord
  belongs_to :test

  validates :body, presence: true, length: { maximum: 500 }
end
