require "test_helper"

class CourseControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  setup do
    @professor = professors(:one)
    @course = courses(:one)
    sign_in @professor
  end

  # Index action
  test "should get index" do
    get courses_url
    assert_response :success
    assert_select "h1", "Cursos"
  end

  # Show action
  test "should show course" do
    get course_url(@course)
    assert_response :success
    assert_select "i", @course.title
  end

  # New action
  test "should get new if professor is signed in" do
    get new_course_url
    assert_response :success
    assert_select "form" # Checks if form is rendered
  end

  test "should redirect new when not signed in" do
    sign_out @professor
    get new_course_url
    assert_redirected_to new_professor_session_url
  end

  # Create action with valid parameters
  test "should create course with valid parameters" do
    assert_difference("Course.count", 1) do
      post courses_url, params: {
        course: {
          professor_id: @professor.id,
          description: "Test Course Description",
          title: "Test Course",
          class_type: "Presencial",
          questions_quizz: 0,
          tests_attributes: [
            {
              name: "Sample Test",
              questions_attributes: [
                {
                  body: "Sample Question",
                  alternatives_attributes: [
                    { body: "Option 1", correct: true },
                    { body: "Option 2", correct: false }
                  ]
                }
              ]
            }
          ]
        }
      }
    end
    assert_redirected_to course_url(Course.last)
  end

  # Create action with invalid parameters
  test "should not create course with invalid parameters" do
    assert_no_difference("Course.count") do
      post courses_url, params: {
        course: { title: "", description: "" } # Invalid parameters
      }
    end
    assert_response :unprocessable_entity
  end

  # Edit action
  test "should get edit if authorized" do
    get edit_course_url(@course)
    assert_response :success
  end

  test "should redirect edit when unauthorized" do
    other_course = courses(:two) # Assume this is a course by a different professor
    get edit_course_url(other_course)
    assert_redirected_to course_url(other_course)
    assert_equal "Sólo puedes editar tus propios cursos.", flash[:alert]
  end

  # Update action with valid parameters
  test "should update course with valid parameters" do
    patch course_url(@course), params: {
      course: { title: "Updated Title" }
    }
    assert_redirected_to course_url(@course)
    follow_redirect!
    assert_match "El curso fue actualizado satisfactoriamente.", response.body
    @course.reload
    assert_equal "Updated Title", @course.title
  end

  # Update action with invalid parameters
  test "should not update course with invalid parameters" do
    patch course_url(@course), params: {
      course: { title: "" }
    }
    assert_response :unprocessable_entity
  end


  private

  # URL helpers for custom routes
  def course_url(course)
    super(course.id)
  end


  teardown do
    Rails.cache.clear
  end
end
