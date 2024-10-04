class ReviewController < ApplicationController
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
  end

  # POST /reviews
  def create
    @review = Review.new
    @review.course_id = params[:course_id]
    @review.student_id = current_student.id
    # El estudiante debe pertenecer al curso para poder hacer una review

    if CourseStudent.where(course_id: @review.course_id, student_id: @review.student_id).empty?
      render json: { error: 'You must be enrolled in the course to review it.' }, status: :unprocessable_entity
    else
      @review.calification = params[:calification]
      @review.body = params[:body]
      @review.save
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
end
