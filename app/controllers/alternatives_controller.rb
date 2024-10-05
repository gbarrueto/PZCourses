class AlternativesController < ApplicationController
  # # GET /alternatives
  # def index
  #   @alternatives = Alternative.all
  # end

  # # GET /alternatives/1
  # def show
  #   @alternative = Alternative.find(params[:id])
  # end

  # # GET /alternatives/new
  # def new 
  #   @alternative = Alternative.new
  # end

  # # POST /alternatives
  # def create
  #   @alternative = Alternative.new(alternative_params)
  #   if @alternative.save
  #     logger.info "redirect"
  #     redirect_to alternative_url(@alternative), notice: "alternative was successfully created."
  #   else
  #     render :new, status: :unprocessable_entity
  #   end
  # end

  # # GET /alternatives/1/edit
  # def edit
  #   @alternative = Alternative.find(params[:id])
  # end

  # # PATCH/PUT /alternatives/1 
  # def update
  #   @alternative = Alternative.find(params[:id])
  #   if @alternative.update(alternative_params)
  #     redirect_to alternative_url(@alternative), notice: "Alternative was successfully updated."
  #   else
  #     render :edit, status: :unprocessable_entity 
  #   end
  # end

  # # DELETE /alternatives/1
  # def destroy
  #   @alternative = Alternative.find(params[:id])
  #   @alternative.destroy
  #   redirect_to alternative_url, notice: "Alternative was successfully destroyed."
  # end

  # private
  #   def alternative_params
  #     params.require(:alternative).permit(:body, :correct)
  #   end
end
