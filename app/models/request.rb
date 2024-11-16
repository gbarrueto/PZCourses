class Request < ApplicationRecord
  belongs_to :student
  belongs_to :course, foreign_key: "requested_course_id"
  belongs_to :professor

  validates :description, presence: false, length: { maximum: 500 }
  validates :date_course_range, presence: true
  validates :status, presence: true , inclusion: { in: ["Accepted", "Pending", "Rejected", "Canceled"], 
                                  message: "%{value} not a valid status" }

  validates :request_type, presence: true , inclusion: { in: ["Join", "Drop"] , message: "%{value} not a valid type" }

end
