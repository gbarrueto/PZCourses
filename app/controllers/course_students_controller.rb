class CourseStudentsController < ApplicationController
  # Este controlador es para estudiantes que pertenecen a un curso

  # El estudiante debe estar autenticado para ver sus cursos o abandonar un curso
  # Un administrador también puede ver los cursos de un estudiante y eliminar sus cursos
  before_action :authenticate_student_or_admin!, only: [:index , :destroy]

  # Solo el profesor puede aceptar o rechazar a un estudiante

  before_action :authenticate_professor!, only: [:create]


  # GET /course_students
  def index
    @course_students = CourseStudent.where(student_id: current_student.id)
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
    end
  end

  def authenticate_student_or_admin!
    if student_signed_in? || administrator_signed_in?
      redirect_to root_path, alert: "Debes iniciar sesión para realizar esta acción"
  
  private
  def course_student_params
    params.require(:course_student).permit(:student_id, :course_id)
  end
  
end
