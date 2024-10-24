class TestsController < ApplicationController

  before_action :authorize_student_or_professor, only: [:show, :index]
  before_action :authorize_professor_edit, only: [:new, :create, :edit, :update]

  # GET /tests
  def index
    # Ya que un test pertenece a un curso.
    @course = Course.find(params[:course_id])
    @tests = @course.tests
    if current_student
      @is_enrolled = is_enrolled(params[:course_id], current_student.id)
    elsif current_professor
      @is_professor = is_professor(@course, current_professor.id)
    end
  end

  # GET /tests/:id
  def show
    @test = Test.find(params[:id])
    @questions = @test.questions.includes(:alternatives)

    # Si hay un estudiante conectado, verificar si está inscrito en el curso
    if current_student
      @test_historials = TestHistorial.where(test_id: @test.id, student_id: current_student.id)
    end
  end

  private

  def is_enrolled(course_id, student_id)
    CourseStudent.exists?(student_id: student_id, course_id: course_id)
  end

  def is_professor(course, professor_id)
    return course.professor_id == professor_id
  end
  def authorize_student_or_professor
    if current_student
      unless is_enrolled(params[:course_id], current_student.id)
        flash[:alert] = "No estás inscrito en este curso."
        redirect_to course_path(params[:course_id])
      end
    elsif current_professor
      unless Course.exists?(professor_id: current_professor.id, id: params[:course_id])
        flash[:alert] = "Solo puedes ver las evaluaciones de tus cursos."
        redirect_to course_path(params[:course_id])
      end
    else
      unless current_administrator
        flash[:alert] = "No estás autorizado para realizar esta acción."
        redirect_to root_path
      end
    end
  end

  def authorize_professor_edit
    if current_professor
      unless Course.exists?(professor_id: current_professor.id, id: params[:course_id])
        flash[:alert] = "Solo puedes editar las evaluaciones de tus cursos."
        redirect_to course_path(params[:course_id])
      end
    else
      flash[:alert] = "You are not authorized to perform this action."
      redirect_to root_path
    end
  end
end