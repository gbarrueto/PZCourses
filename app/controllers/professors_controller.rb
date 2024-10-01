class ProfessorsController < ApplicationController

  # GET /professors
  def index
    @professors = Professor.all
  end

  # GET /professors/1
  def show
    @professor = Professor.find(params[:id])
  end

  # GET /professors/new
  def new 
    @professor = Professor.new
  end

  # POST /professors
  def create
    @professor = Professor.new(professor_params)
    if @professor.save
      logger.info "redirect"
      redirect_to professor_url(@professor), notice: "Professor was successfully created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  # GET /professors/1/edit
  def edit
    @professor = Professor.find(params[:id])
  end

  

  # PATCH/PUT /professors/1 
  def update
    @professor = Professor.find(params[:id])
    if @professor.update(professor_params)
      redirect_to professor_url(@professor), notice: "Professor was successfully updated."
    else
      render :edit, status: :unprocessable_entity 
    end
  end

  # DELETE /professor/1
  def destroy
    @professor = Professor.find(params[:id])
    @professor.destroy
    redirect_to professor_url, notice: "Professor was successfully destroyed."
    
  end

  private
    def professor_params
      params.require(:professor).permit(:name, :description, :profile_image, :phone, :email, :password)
    end

end
