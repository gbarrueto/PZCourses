require 'date'

class CoursesController < ApplicationController

  before_action :authenticate_professor_or_administrator! , only: [:new, :create, :edit, :update, :destroy]
  before_action :authorize_professor_or_administrator, only: [:edit, :update, :destroy]
  # GET /courses
  def index
    @courses = Course.all
  end

  # GET /courses/1
  def show
    @course = Course.find(params[:id])
  end

  # GET /courses/new
  def new 
    @course = Course.new
    test = @course.tests.build
    question = test.questions.build
    question.alternatives.build
  end

  # POST /courses
  def create
    # @course = Course.new(course_params)
    @course = current_professor.courses.build(course_params)
    @course.date = Date.today
    @course.people_amount = 0
    logger.info "Course Parameters: #{course_params.inspect}"
    if @course.save
      Mailbox.new(course_id: @course.id).save
      logger.info "redirect"

      redirect_to course_url(@course), notice: "The course and the test have been successfully created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  # GET /courses/1/edit
  def edit
    @course = Course.find(params[:id])
  end

  # PATCH/PUT /courses/1 
  def update
    @course = Course.find(params[:id])
    if @course.update(course_params)
      redirect_to course_url(@course), notice: "Course was successfully updated."
    else
      render :edit, status: :unprocessable_entity 
    end
  end

  # DELETE /courses/1
  def destroy
    @course = Course.find(params[:id])
    @course.destroy
    redirect_to course_url, notice: "Course was successfully destroyed."
  end

  def authorize_professor_or_administrator
    @course = Course.find(params[:id])
    unless current_professor == @course.professor || administrator_signed_in?
      redirect_to course_url(@course), notice: "You are not authorized to perform this action."
    end
  end
  
  def authenticate_professor_or_administrator!
    unless professor_signed_in? || administrator_signed_in?
      redirect_to root_url, notice: "You are not authorized to perform this action."

  private
  def course_params
    params.require(:course).permit(:professor_id, :description, :title, :people_amount, :date, :class_type, :questions_quizz, 
                                   tests_attributes: [:id, :name, :questions_amount, :_destroy, 
                                                      questions_attributes: [:id, :body, :_destroy, 
                                                                             alternatives_attributes: [:id, :body, :correct, :_destroy]
                                                      ]
                                   ]
    )
  end

end