class ReviewsController < ApplicationController
  layout 'courses'
  # Este controlador es para las reviews que los estudiantes hacen a los cursos

  # El estudiante debe estar autenticado para crear, editar o eliminar una review
  before_action :authenticate_student!, only: [:create, :edit, :update, :destroy]

  def index
    @reviews = Review.all
  end

  def show
    @review = Review.find(params[:id])
  end

  def new
    @review = Review.new
    @course = Course.find(params[:course_id])
  end

  # POST /reviews
  def create
    # @review = Review.new
    @review = current_student.reviews.build(review_params)
    @review.course_id = params[:course_id]
    @review.student_id = current_student.id

    # El estudiante debe pertenecer al curso para poder hacer una review
    if CourseStudent.where(course_id: @review.course_id, student_id: @review.student_id).empty?
      render json: { error: 'You must be enrolled in the course to review it.' }, status: :unprocessable_entity
      
    else
      if @review.save
        redirect_to course_path(@review.course_id), notice: "Review created"
      end
    end
  end

  def edit
  end

  def update
  end

  def destroy
    @review = Review.find(params[:id])
    @review.destroy
  end


  private
  def review_params
    params.require(:review).permit(:course_id, :student_id, :calification, :body)
  end
end
