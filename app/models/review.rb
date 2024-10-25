class Review < ApplicationRecord
  belongs_to :course
  belongs_to :student

  validates :body, length: { maximum: 500 }
  validates :calification, presence: true, numericality: { only_integer: true, greater_than_or_equal_to: 0, less_than_or_equal_to: 5 }
end
