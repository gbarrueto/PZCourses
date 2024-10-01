class CourseStudentsController < ApplicationController

  # GET /course_students
  def index
    @course_students = CourseStudent.all
  end
  
  # GET /course_students/:id
  def show
  end

  # GET /course_students/new
  def new
  end

  # POST /course_students
  def create
  end

  # GET /course_students/:id/edit
  def edit
  end

  # PATCH/PUT /course_students/:id
  def update
  end

  # DELETE /course_students/:id
  def destroy
    # @course_student = CourseStudent.find_by( student_id: params[:student_id], course_id: params[:course_id] )
    @course_student = CourseStudent.find(params[:id])

    if @course_student
      @course_student.destroy
      # redirect_to course_students_url, notice: "CourseStudent destroyed"
    # else
    #   redirect_to course_students_url, notice: "CourseStudent not found"
    end
  end

  
  private
  def course_student_params
    params.require(:course_student).permit(:student_id, :course_id)
  end
  
end
