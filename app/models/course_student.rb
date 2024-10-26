class CourseStudent < ApplicationRecord
  belongs_to :course
  belongs_to :student

  validates :course, :uniqueness => { :scope => :student }

  after_create :increment_course_people
  after_destroy :decrement_course_people

  private

  def increment_course_people
    course.update(people_amount: course.students.count)
  end

  def decrement_course_people
    course.update(people_amount: course.students.count)
  end

end
