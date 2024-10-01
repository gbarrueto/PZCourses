class RequestsController < ApplicationController

  # GET /requests
  def index
    @requests = Request.all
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
      render json: { message: 'Request created', resource: @request }
    else
      render json: { errors: @request.errors.full_messages }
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
  end

  
  private
  def request_params
    params.require(:request).permit(:student_id, :requested_course_id, :professor_id, :description, :date_course_range, :status, :request_type)
  end

end
