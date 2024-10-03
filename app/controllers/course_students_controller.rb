class CourseStudentsController < ApplicationController
  # Este controlador es para estudiantes que pertenecen a un curso

  # El estudiante debe estar autenticado para ver sus cursos
  before_action :authenticate_student!, only: [:index]

  # Solo el profesor puede aceptar o rechazar a un estudiante, asi como eliminarlo

  before_action :authenticate_professor!, only: [:create, :destroy]

  # GET /course_students
  def index
    if student_signed_in?
      @course_students = CourseStudent.where(student_id: current_student.id)
    end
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
      @request = Request.find_by(student_id:@course_student.student_id, requested_course_id:@course_student.course_id)
      @professor = Professor.find(@request.professor_id)
      @student = Student.find(@request.student_id)
      @course = Course.find(@request.requested_course_id)
      RequestMailer.with(request: @request, professor: @professor, student: @student, course: @course).student_request_status.deliver_later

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

  
  private
  def course_student_params
    params.require(:course_student).permit(:student_id, :course_id)
  end
  
end
