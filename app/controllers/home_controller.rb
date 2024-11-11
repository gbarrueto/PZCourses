class HomeController < ApplicationController
  def index
    @best_courses = Course.all.first(4)
  end
end
