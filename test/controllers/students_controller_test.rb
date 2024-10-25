require "test_helper"

class StudentsControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  setup do
    @student = students(:one)
    sign_in @student
  end

  # Profile action
  test "should get profile if signed in" do
    get student_profile_url
    assert_response :success
    assert_match @student.name, response.body
  end

  test "should redirect to sign_in if not signed in" do
    sign_out @student
    get student_profile_url
    assert_redirected_to new_student_session_url
  end

  # Edit action
  test "should get edit if signed in" do
    get edit_student_url
    assert_response :success
    assert_select "form[action=?]", student_update_url # Checks form action URL
  end

  test "should redirect to sign_in if trying to access edit while not signed in" do
    sign_out @student
    get edit_student_url
    assert_redirected_to new_student_session_url
  end

  # Update action with valid parameters
  test "should update student profile with valid parameters" do
    patch student_update_url, params: {
      student: {
        name: "Updated Name",
        description: "Updated description",
        phone: "14325678901",
        email: "newemail@example.com"
      }
    }
    assert_redirected_to student_profile_url
    follow_redirect!
    assert_match "Updated", response.body
    @student.reload
    assert_equal "Updated Name", @student.name
  end

  # Update action with invalid parameters
  test "should not update student profile with invalid parameters" do
    patch student_update_url, params: {
      student: { phone: "123" } # Invalid phone number
    }
    assert_response :unprocessable_entity
    @student.reload
    assert_not_equal "123", @student.phone
  end

  private

  # URL helpers for custom routes
  def edit_student_url
    edit_student_profile_path
  end

  def student_profile_url
    student_profile_path
  end

  def student_update_url
    update_student_profile_path
  end

  teardown do
    Rails.cache.clear
  end
end
