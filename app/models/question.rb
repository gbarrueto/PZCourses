class Question < ApplicationRecord

  belongs_to :test
  has_many :alternatives, dependent: :destroy

  accepts_nested_attributes_for :alternatives, allow_destroy: true
  
end
