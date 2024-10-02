class TestsController < ApplicationController

  # GET /tests
  def index
    @tests = Test.all
  end

  # GET /tests/1
  def show
    @test = Test.find(params[:id])
  end

  # GET /tests/new
  def new 
    @test = Test.new
    # Inicializamos al menos una pregunta dentro del test
    question = @test.questions.build
    # Inicializamos al menos una alternativa dentro de la pregunta
    question.alternatives.build
  end

  # POST /tests
  def create
    @test = Test.new(test_params)
    if @test.save
      logger.info "redirect"
      redirect_to test_url(@test), notice: "Test was successfully created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  # GET /tests/1/edit
  def edit
    @test = Test.find(params[:id])
  end

  # PATCH/PUT /tests/1 
  def update
    @test = Test.find(params[:id])
    if @test.update(test_params)
      redirect_to test_url(@test), notice: "Test was successfully updated."
    else
      render :edit, status: :unprocessable_entity 
    end
  end

  # DELETE /tests/1
  def destroy
    @test = Test.find(params[:id])
    @test.destroy
    redirect_to test_url, notice: "Test was successfully destroyed."
  end

  private
    def test_params
      params.require(:test).permit(:course_id, :name, :questions_amount, 
        questions_attributes: [:id, :body, :_destroy, 
        alternatives_attributes: [:id, :body, :correct, :_destroy]])
    end

end
