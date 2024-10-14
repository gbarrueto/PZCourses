class TestHistorialsController < ApplicationController

  def show
    @test_historial = TestHistorial.find(params[:id])
  end

  def new
    @test = Test.find(params[:test_id])
    
    # Encuentra un TestHistorial existente o crea uno nuevo si no existe
    @test_historial = TestHistorial.find_or_create_by(student: current_student, test: @test) do |th|
      th.initial_date = Time.now
      th.total_questions = @test.questions.count
    end

    redirect_to edit_test_historial_path(@test_historial)
  end

  def edit
    @test_historial = TestHistorial.find(params[:id])
    @test = @test_historial.test
    @questions = @test.questions
  end

  def update
    @test_historial = TestHistorial.find(params[:id])
    
    # Actualiza las respuestas del estudiante en cada intento
    params[:answers].each do |question_id, alternative_id|
      # Encuentra o crea una respuesta (Answer) para cada pregunta del historial del test
      answer = Answer.find_or_initialize_by(
        student_id: @test_historial.student_id,
        question_id: question_id,
        test_historial_id: @test_historial.id
      )
      answer.update(alternative_id: alternative_id)
    end

    # Lógica para calcular las respuestas correctas en cada intento
    correct_answers = @test_historial.test.correct_count(@test_historial.student.answers)

    # Actualiza el historial del test con los nuevos datos
    @test_historial.update(
      correct_questions: correct_answers, 
      final_date: Time.now, 
      initial_date: @test_historial.initial_date || Time.now # Mantén la fecha inicial si ya existe
    )

    redirect_to test_historial_path(@test_historial), notice: 'Test actualizado con éxito.'
  end

end
