require 'date'

class CoursesController < ApplicationController

  before_action :authenticate_professor! , only: [:new, :create, :edit, :update]
  before_action :authorize_professor, only: [:edit, :update]
  # GET /courses
  def index
    @courses = Course.all
  end

  # GET /courses/1
  def show
    @course = Course.find(params[:id])
    @chat = Chat.find_by(course: @course)
    @messages = Message.where(chat: @chat)
    if current_student && Request.where(student_id: current_student.id, requested_course_id: @course.id).exists?
      @request = Request.find_by(student_id: current_student.id, requested_course_id: @course.id)
    end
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
      Chat.new(course_id: @course.id).save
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
      redirect_to course_url(@course), notice: "El curso fue actualizado satisfactoriamente."
    else
      render :edit, status: :unprocessable_entity 
    end
  end

  # DELETE /courses/1
  def destroy
    @course = Course.find(params[:id])
    @course.destroy
  end


  private

  def authorize_professor
    @course = Course.find(params[:id])
    unless current_professor == @course.professor
      redirect_to course_url(@course), alert: "Sólo puedes editar tus propios cursos."
    end
  end



  def course_params
    params.require(:course).permit(:professor_id, :description, :title, :people_amount, :date, :class_type, :questions_quizz, 
                                   tests_attributes: [:id, :name, :contents, :questions_amount, :_destroy, 
                                                      questions_attributes: [:id, :body, :feedback, :_destroy, 
                                                                             alternatives_attributes: [:id, :body, :correct, :_destroy]
                                                      ]
                                   ]
    )
  end

end