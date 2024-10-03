class TestsController < ApplicationController

  # GET /tests
  def index
    # Ya que un test pertenece a un curso.
    @course = Course.find(params[:course_id])
    @tests = @course.tests
  end

  # GET /tests/new
  def show
    @test = Test.find(params[:id])
    @questions = @test.questions.includes(:alternatives)
  end

end