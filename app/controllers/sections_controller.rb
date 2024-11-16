class SectionsController < ApplicationController

  include Rails.application.routes.url_helpers

  before_action :authorize_professor, only: [:new, :create, :edit, :update, :destroy]
  before_action :authorize_student_or_professor, only: [:index]
  layout 'courses'


  def index
    @course = Course.find(params[:course_id])
    @sections = Section.where(course_id: @course.id).all
  end

  def new
    @course = Course.find(params[:course_id])
    @section = @course.sections.build
  end

  def create
    @course = Course.find(params[:course_id])
    @section = @course.sections.build(section_params)
    
    if params[:section][:files]
      @section.files.attach(params[:section][:files])
      file_count = @section.files.count
    else
      file_count = 0
      redirect_to new_course_section_url(@course), alert: "Ha ocurrido un error al intentar adjuntar los archivos."
    end

    if @section.save
      redirect_to course_sections_url(@course), notice: "La sección se ha creado con #{file_count} archivos adjuntos."
    else
      render :new, status: :unprocessable_entity
    end
  end


  def edit
    @course = Course.find(params[:course_id])
    @section = @course.sections.find(params[:id])
  end

  def update
    @course = Course.find(params[:course_id])
    @section = @course.sections.find(params[:id])

    if params[:section][:files]
      @section.files.attach(params[:section][:files])
    end

    if @section.update(section_params)
      redirect_to course_sections_url(@course), notice: "The section has been successfully updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @course = Course.find(params[:course_id])
    @section = @course.sections.find(params[:id])
    if @section.destroy
      redirect_to course_sections_url(@course), notice: "The section has been successfully deleted."
    else
      redirect_to course_section_url(@course, @section), alert: "The section could not be deleted."
    end
  end

  def destroy_file
    @section = Section.find(params[:id])
    @file = @section.files.find(params[:file_id])

    @file.purge
    redirect_to course_sections_url(@section.course), notice: "The file has been successfully deleted."
  end

  private

  def section_params
    params.require(:section).permit(:title)
  end

  def is_student_enrolled
    @course = Course.find(params[:course_id])
    if current_student
      @course.students.include?(current_student)
      return true
    end
    return false
  end

  def authorize_professor
    @course = Course.find(params[:course_id])
    unless current_professor == @course.professor || current_administrator
      redirect_to course_url(@course), alert: "You are not authorized to perform this action."
    end
  end

  def authorize_student_or_professor
    @course = Course.find(params[:course_id])
    unless is_student_enrolled || current_professor == @course.professor || current_administrator
      redirect_to course_url(@course), alert: "No puedes acceder a los contenidos de este curso."
    end
  end

end
