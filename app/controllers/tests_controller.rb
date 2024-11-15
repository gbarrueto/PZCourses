class TestsController < ApplicationController
  layout 'courses'

  before_action :authorize_student_or_professor, only: [:show, :index]
  before_action :authorize_professor_edit, only: [:new, :create, :edit, :update]

  # GET /tests
  def index
    # Ya que un test pertenece a un curso.
    @course = Course.find(params[:course_id])
    @tests = @course.tests
    # Limitar a un intento la evaluación
    if current_student
      # Tests totales realizados de todos los cursos
      @completed_tests_total = current_student ? TestHistorial.where(student_id: current_student.id).pluck(:test_id) : []
      # Tests totales realizados del curso actual
      @completed_tests = TestHistorial.where(student_id: current_student.id, test_id: @course.tests.pluck(:id)).includes(:test)
      # Obtener los nombres de los tests realizados
      @completed_tests_titles = @completed_tests.map { |test_historial| test_historial.test.contents }
      # Estudiante actual
      @student = current_student

      # Aquí se llama al método progress_in_course en la vista
      @progress_percentage = @student.progress_in_course(@course)
      # Calcular la cantidad de tests realizados y el total de tests
      @total_tests = @course.tests.count
      @completed_tests_count = @completed_tests.count
    end
    if current_student
      @is_enrolled = is_enrolled(params[:course_id], current_student.id)
    elsif current_professor
      @is_professor = is_professor(@course, current_professor.id)
    end

  end

  # GET /tests/:id
  def show
    @course = Course.find(params[:course_id])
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