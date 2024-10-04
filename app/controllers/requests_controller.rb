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
  end

  # DELETE /requests/:id
  def destroy
    @request = Request.find(params[:id])

    if @request
      student = Student.find(@request.student_id)
      student_email = student.email
      student_name = student.name
      course = Course.find(@request.requested_course_id)
      course_title = course.title
      request_status = @request.status

      if @request.destroy
        RequestMailer.with(request_status: request_status, student_name: student_name, student_email: student_email, course_title: course_title).student_request_status.deliver_later
      end
    end
  end

  
  private
  def request_params
    params.require(:request).permit(:student_id, :requested_course_id, :professor_id, :description, :date_course_range, :status, :request_type)
  end

end
