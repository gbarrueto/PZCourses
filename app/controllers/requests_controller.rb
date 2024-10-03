class RequestsController < ApplicationController

  # GET /requests
  def index
    if professor_signed_in?
      @requests = Request.where(professor_id: current_professor.id)
    end
  end
  
  # GET /requests/:id
  def show
  end

  # GET /requests/new
  def new
  end

  # POST /requests
  def create
    @request = Request.new(request_params)

    if @request.save
      render json: @request
    else
      render json: @request.errors
    end
  end

  # GET /requests/:id/edit
  def edit
  end

  # PATCH/PUT /requests/:id
  def update
  end

  # DELETE /requests/:id
  def destroy
    @request = Request.find(params[:id])

    if @request
      @request.destroy
    end
  end

  
  private
  def request_params
    params.require(:request).permit(:student_id, :requested_course_id, :professor_id, :description, :date_course_range, :status, :request_type)
  end

end
