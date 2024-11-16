class HomeController < ApplicationController
  def index
    courses = Course
              .left_joins(:reviews)
              .select("courses.*, COALESCE(AVG(reviews.calification), 0) AS average_calification")
              .group("courses.id")
              .order("average_calification DESC")
    @best_courses = courses.first(4)
  end
end
