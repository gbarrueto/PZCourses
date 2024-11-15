class RequestsController < ApplicationController

  before_action :authenticate_student!, only: [:create]
  # before_action :authenticate_professor!, only: [:update]
  # before_action :no_one_logged!, only: [:index, :destroy, :update]


  # GET /requests
  def index
    if student_signed_in?
      @requests = Request.where(student_id: current_student.id)
    elsif professor_signed_in?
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
      @professor = Professor.find(@request.professor_id)
      @student = Student.find(@request.student_id)
      @course = Course.find(@request.requested_course_id)
      RequestMailer.with(professor: @professor, student: @student, course: @course).notify_request_to_professor.deliver_later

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
    @request = Request.find(params[:id])

    if @request.update(request_params)
      render json: @request
    else
      render json: @request.errors
    end
  end

  # DELETE /requests/:id
  def destroy
    @request = Request.find(params[:id])

    if @request
      student = Student.find(@request.student_id)
      student_email = student.email
      student_name = student.name
      professor_name = Professor.find(@request.professor_id).name
      course_title = Course.find(@request.requested_course_id).title
      request_status = @request.status

      if @request.destroy
        RequestMailer.with(request_status: request_status, professor_name: professor_name, student_name: student_name, student_email: student_email, 
                           course_title: course_title).student_request_status.deliver_later
      end
    end
  end


  private
  def request_params
    params.require(:request).permit(:student_id, :requested_course_id, :professor_id, :description, :date_course_range, :status, :request_type)
  end

end
