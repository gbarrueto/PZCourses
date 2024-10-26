require "test_helper"

class ProfessorsControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  setup do
    @professor = professors(:one)
    sign_in @professor
  end

  # Profile action
  test "should get profile if signed in" do
    get professor_profile_url
    assert_response :success
    assert_match @professor.name, response.body
  end

  test "should redirect to sign_in if not signed in" do
    sign_out @professor
    get professor_profile_url
    assert_redirected_to new_professor_session_url
  end

  # Courses action
  test "should get courses if signed in" do
    get professor_courses_url
    assert_response :success
    assert_select "h1", "Cursos"
  end

  test "should redirect to sign_in if not signed in when accessing courses" do
    sign_out @professor
    get professor_courses_url
    assert_redirected_to new_professor_session_url
  end

  # Edit action
  test "should get edit if signed in" do
    get edit_professor_url
    assert_response :success
    assert_select "form[action=?]", professor_update_url # Checks form action URL
  end

  test "should redirect to sign_in if trying to access edit while not signed in" do
    sign_out @professor
    get edit_professor_url
    assert_redirected_to new_professor_session_url
  end

  # Update action with valid parameters
  test "should update professor profile with valid parameters" do
    patch professor_update_url, params: {
      professor: {
        name: "Updated Name",
        description: "Updated description",
        phone: "12345672101",
        email: "newemail@example.com"
      }
    }
    assert_redirected_to professor_profile_url
    follow_redirect!
    assert_match "Updated", response.body
    @professor.reload
    assert_equal "Updated Name", @professor.name
  end

  # Update action with invalid parameters
  test "should not update professor profile with invalid parameters" do
    patch professor_update_url, params: {
      professor: { phone: "123" } # Invalid phone number
    }
    assert_response :unprocessable_entity
    @professor.reload
    assert_not_equal "123", @professor.phone
  end

  private

  # URL helpers for custom routes
  def edit_professor_url
    edit_professor_profile_path
  end

  def professor_profile_url
    professor_profile_path
  end

  def professor_courses_url
    professor_courses_path
  end

  def professor_update_url
    update_professor_profile_path
  end

  teardown do
    Rails.cache.clear
  end
end
