class CourseStudentsController < ApplicationController
  # Este controlador es para estudiantes que pertenecen a un curso

  # El estudiante debe estar autenticado para ver sus cursos o abandonar un curso
  before_action :authenticate_student!, only: [:index]

  # Solo el profesor puede aceptar o rechazar a un estudiante

  before_action :authenticate_professor!, only: [:create]

  before_action :authorize_professor, only: [:destroy]

  # GET /course_students
  def index
    @courses_user = CourseStudent.where(student_id: current_student.id)
    @display_request = false
    @display_abandon = false
    @display_add_review = false
    @display_info = false
    render 'layouts/my_courses'
  end
  
  # GET /course_students/:id
  def show
  end

  # GET /course_students/new
  def new
  end

  # POST /course_students
  def create
    @course_student = CourseStudent.new(course_student_params)

    if @course_student.save
      render json: @course_student
    else
      render json: @course_student.errors
    end
  end

  # GET /course_students/:id/edit
  def edit
  end

  # PATCH/PUT /course_students/:id
  def update
  end

  # DELETE /course_students/:id
  def destroy
    @course_student = CourseStudent.find(params[:id])

    if @course_student
      @course_student.destroy
      redirect_to request.referer || root_path, notice: "El estudiante fue eliminado exitosamente del curso."
    end
  end
  
  private
  def course_student_params
    params.require(:course_student).permit(:student_id, :course_id)
  end
  
  def authorize_professor
    @course_student = CourseStudent.find(params[:id])
    @course = Course.find(@course_student.course_id)
    @professor = @course.professor
    if @professor.id != current_professor.id
      redirect_to root_path, alert: "No tienes permiso para realizar esta acción."
    end
  end
end
