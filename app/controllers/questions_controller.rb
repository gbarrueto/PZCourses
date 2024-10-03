class QuestionsController < ApplicationController

  # # GET /questions
  # def index
  #   @questions = Question.all
  # end

  # # GET /questions/1
  # def show
  #   @question = Question.find(params[:id])
  # end

  # # GET /questions/new
  # def new 
  #   @question = Question.new
  # end

  # # POST /questions
  # def create
  #   @question = Question.new(question_params)
  #   if @question.save
  #     logger.info "redirect"
  #     redirect_to question_url(@question), notice: "Question was successfully created."
  #   else
  #     render :new, status: :unprocessable_entity
  #   end
  # end

  # # GET /questions/1/edit
  # def edit
  #   @question = Question.find(params[:id])
  # end

  # # PATCH/PUT /questions/1 
  # def update
  #   @question = Question.find(params[:id])
  #   if @question.update(question_params)
  #     redirect_to question_url(@question), notice: "Question was successfully updated."
  #   else
  #     render :edit, status: :unprocessable_entity 
  #   end
  # end

  # # DELETE /questions/1
  # def destroy
  #   @question = Question.find(params[:id])
  #   @question.destroy
  #   redirect_to question_url, notice: "Question was successfully destroyed."
  # end

  # private
  #   def question_params
  #     params.require(:question).permit(:body)
  #   end

end
