class TestHistorialsController < ApplicationController
  layout 'courses'

  def show
    @test_historial = TestHistorial.find(params[:id])
    @test = @test_historial.test
    @course = @test.course
  end

  def new
    @test = Test.find(params[:test_id])
    @questions = @test.questions

    # Guardar el tiempo de inicio del test en la sesión
    session[:test_start_time] = Time.now

    # Renderiza la vista new
    render :new
  end

  def create
    @test = Test.find(params[:test_id])
    student = current_student

    # Obtener el tiempo de inicio desde la sesión
    test_start_time = session[:test_start_time]
    
    # Crear el TestHistorial con fecha de inicio y preguntas totales
    @test_historial = TestHistorial.create!(
      student: student,
      test: @test,
      initial_date: test_start_time,
      total_questions: @test.questions.count
    )

    # Iterar sobre las respuestas y crear Answer para cada una
    params[:answers].each do |question_id, alternative_id|
      Answer.create!(
        student: student,
        question_id: question_id,
        alternative_id: alternative_id,
        test_historial: @test_historial
      )
    end

    # Calcular las respuestas correctas
    correct_answers = @test.correct_count(@test_historial.answers)
    
    # Actualizar el TestHistorial con las respuestas correctas y fecha de finalización
    @test_historial.update!(
      correct_questions: correct_answers,
      final_date: Time.now,
      total_time: (Time.now - @test_historial.initial_date).to_i
    )

    # Limpiar el tiempo de inicio de la sesión
    session.delete(:test_start_time)

    redirect_to test_historial_path(@test_historial), notice: 'Test completado con éxito.'
  end

  def destroy
    @test_historial = TestHistorial.find(params[:id])
    if @test_historial
      @test_historial.destroy
    end
  end

end
