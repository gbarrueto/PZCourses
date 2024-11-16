require 'date'

class CoursesController < ApplicationController
  layout 'courses'

  before_action :authenticate_professor! , only: [:new, :create, :edit, :update]
  before_action :authorize_professor, only: [:edit, :update]

  def index
    @professors = Professor.all # Para desplegar los nombres en el filtro
    @ratings = [1, 2, 3, 4, 5] # Supón que las calificaciones van del 1 al 5
    @courses = Course.all

    # Filtrar por nombre del profesor
    if params[:professor_id].present?
      @courses = @courses.where(professor_id: params[:professor_id])
    end

    # Filtrar por calificación promedio del curso o cursos sin calificación
    if params[:rating].present?
      if params[:rating] == "none"
        # Seleccionar cursos que no tengan reviews asociados
        @courses = @courses.left_outer_joins(:reviews).where(reviews: { id: nil })
      else
        # Filtrar por calificación promedio del curso
        @courses = @courses
                   .joins(:reviews)
                   .select("courses.*, AVG(reviews.calification) as average_rating")
                   .group("courses.id")
                   .having("ROUND(AVG(reviews.calification)) = ?", params[:rating].to_i)
      end
    end

    # Filtrar por rango de fechas
    if params[:start_date].present? && params[:end_date].present?
      begin
        start_date = Date.parse(params[:start_date])
        end_date = Date.parse(params[:end_date])

        @courses = @courses.where(date: start_date..end_date)
      rescue ArgumentError
        flash[:alert] = "Formato de fecha inválido."
      end
    elsif params[:start_date].present?
      begin
        start_date = Date.parse(params[:start_date])
        @courses = @courses.where('date >= ?', start_date)
      rescue ArgumentError
        flash[:alert] = "Formato de fecha inválido para la fecha de inicio."
      end
    elsif params[:end_date].present?
      begin
        end_date = Date.parse(params[:end_date])
        @courses = @courses.where('date <= ?', end_date)
      rescue ArgumentError
        flash[:alert] = "Formato de fecha inválido para la fecha de fin."
      end
    end
  end

  # GET /courses/1
  def show
    @course = Course.find(params[:id])
    @chat = Chat.find_by(course: @course)
    @messages = Message.where(chat: @chat)
    @request = student_signed_in? ? Request.find_by(student_id: current_student.id, requested_course_id: @course.id) : nil
    
    # Display variables.
    @display_edit_button = display_edit?
    @display_student_buttons = display_student_buttons?
    @display_course_buttons = display_buttons?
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
  # GET /courses/1/students
  def students
    @course = Course.find(params[:id])
    @professor = @course.professor
    @students = @course.students
  end

  private

  def authorize_professor
    @course = Course.find(params[:id])
    unless current_professor == @course.professor
      redirect_to course_url(@course), alert: "Sólo puedes editar tus propios cursos."
    end
  end

  def authorize_professor_or_student
    @course = Course.find(params[:id])
    unless current_professor == @course.professor or CourseStudent.where(student: current_student, course: @course).exists? or current_administrator
      redirect_to course_url(@course), alert: "No tienes permiso para realizar esta accion."
    end
  end

  def display_edit?
    unless !professor_signed_in?
      return current_professor == @course.professor
    end
    return false
  end

  def display_student_buttons?
    return student_signed_in? && @course.students.include?(current_student)
  end

  def display_buttons?
    if student_signed_in? or professor_signed_in? or administrator_signed_in?
      if student_signed_in?
        return CourseStudent.where(student: current_student, course_id: params[:id]).exists?
      elsif professor_signed_in?
        return @course.professor == current_professor
      else
        return true
      end
    end

    return false
  end



  def course_params
    params.require(:course).permit(:professor_id, :description, :title, :people_amount, :date, :class_type, :course_image, :questions_quizz, 
                                   tests_attributes: [:id, :name, :contents, :questions_amount, :_destroy, 
                                                      questions_attributes: [:id, :body, :feedback, :_destroy, 
                                                                             alternatives_attributes: [:id, :body, :correct, :_destroy]
                                                      ]
                                   ]
    )
  end

end