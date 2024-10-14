class TestsController < ApplicationController

  # GET /tests
  def index
    # Ya que un test pertenece a un curso.
    @course = Course.find(params[:course_id])
    @tests = @course.tests

    # Si hay un estudiante conectado, verificar si está inscrito en el curso
    if current_student
      @is_enrolled = CourseStudent.exists?(student_id: current_student.id, course_id: @course.id)
    end

    # Si hay un profesor conectado, verificar si es el profesor del curso
    if current_professor
      @is_professor = @course.professor_id == current_professor.id
    end
    
  end

  # GET /tests/new
  def show
    @test = Test.find(params[:id])
    @questions = @test.questions.includes(:alternatives)

    # Si hay un estudiante conectado, verificar si está inscrito en el curso
    if current_student
      @test_historials = TestHistorial.where(test_id: @test.id, student_id: current_student.id)
    end
  end

end