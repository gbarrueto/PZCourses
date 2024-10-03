class Request < ApplicationRecord
  belongs_to :student
  belongs_to :course, foreign_key: "requested_course_id"
  belongs_to :professor

  validates :description, presence: false, length: { maximum: 500 }
  validates :date_course_range, presence: true
  validates :status, presence: true , inclusion: { in: ["Accepted", "Pending", "Rejected"], 
                                  message: "%{value} not a valid status" }

  validates :request_type, presence: true , inclusion: { in: ["Join", "Drop"] , message: "%{value} not a valid type" }


  before_destroy :send_student_email

  private

  def send_student_email
    professor = Professor.find(self.professor_id)
    student = Student.find(self.student_id)
    course = Course.find(self.requested_course_id)
    RequestMailer.with(request: self, professor: professor, student: student, course: course).student_request_status.deliver_later
  end
end
