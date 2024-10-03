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
  end

  def create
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
