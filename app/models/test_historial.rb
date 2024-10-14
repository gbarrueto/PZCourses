class TestHistorial < ApplicationRecord

  belongs_to :student
  belongs_to :test

  has_many :answers
  
end
