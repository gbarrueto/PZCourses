class AdministratorsController < ApplicationController
  before_action :authenticate_administrator!
  
  layout 'courses'

  def panel
  end

  def students
    @students = Student.all
  end
  
  def professors
    @professors = Professor.all
  end

  def courses
    @courses = Course.all
  end

  def reviews
    @reviews = Review.all
  end

  def sections
    @sections = Section.all
  end

  def student_courses
    @student_courses = CourseStudent.all
  end

  def destroy_student
    @student = Student.find(params[:id])

    if @student.destroy
      flash[:notice] = "El estudiante fue borrado exitosamente."
      redirect_to administrator_students_path
    else
      flash[:alert] = "Hubo un error al borrar el estudiante."
      redirect_to administrator_students_path
    end
  end

  def destroy_professor
    @professor = Professor.find(params[:id])
    if @professor.destroy
      flash[:notice] = "El profesor fue borrado exitosamente."
      redirect_to administrator_professors_path
    else
      flash[:alert] = "Hubo un error al borrar el profesor."
      redirect_to administrator_professors_path
    end
  end

  def destroy_course
    
    @course = Course.find(params[:id])
    @course.destroy
    redirect_to administrator_courses_path
    notice = "Course was successfully deleted."
  end

  def destroy_review
    @review = Review.find(params[:id])
    if @review.destroy
      flash[:notice] = "La review fue borradada exitosamente."
      redirect_to administrator_reviews_path
    else
      flash[:alert] = "Hubo un error al borrar la review."
      redirect_to administrator_reviews_path
    end
  end

  def destroy_section
    @section = Section.find(params[:id])
    if @section.destroy
      flash[:notice] = "La sección fue borrada exitosamente."
      redirect_to administrator_courses_path
    else
      flash[:alert] = "Hubo un error al borrar la sección."
      redirect_to administrator_courses_path
    end
  end

  def destroy_student_course
    @student_course = CourseStudent.find(params[:id])
    if @student_course.destroy
      flash[:notice] = "El estudiantes fue borrado exitosamente del curso."
      redirect_to administrator_student_courses_path
    else
      flash[:alert] = "Hubo un error al borar el estudiante del curso."
      redirect_to administrator_student_courses_path
    end
  end

end
