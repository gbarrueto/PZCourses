class Request < ApplicationRecord
  belongs_to :student
  belongs_to :course
  belongs_to :professor

  validates :description, optional: true, length: { maximum: 500 }
  validates :date_course_range, presence: true
  validates :status, presence: true , inclusion: { in: ["Accepted", "Pending", "Rejected"], 
                                  message: "%{value} not a valid status" }

  validates :type, presence: true , inclusion: { in: ["Join", "Drop"] , message: "%{value} not a valid type" }
end
