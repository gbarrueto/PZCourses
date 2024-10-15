class Answer < ApplicationRecord

  belongs_to :student
  belongs_to :question
  belongs_to :test_historial
  belongs_to :alternative
  
end
