class Course < ApplicationRecord
    belongs_to :mailbox

    has_many :reviews, dependent: :destroy
    has_many :course_students, dependent: :destroy
    has_many :students, through: :course_students
    has_many :tests, dependent: :destroy
end
