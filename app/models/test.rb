class Test < ApplicationRecord
  belongs_to :course

  validates :name, presence: true, length: { maximum: 50 }
  validates :questions_amount, presence: true, numericality: { only_integer: true, greater_than: 0 }
  
end
