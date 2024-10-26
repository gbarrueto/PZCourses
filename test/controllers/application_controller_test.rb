require "test_helper"

class ApplicationControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  test "should permit name and phone parameters for student sign up" do
    post student_registration_path, params: { student: { email: "student_test@example.com", password: "password", name: "Student_test", phone: "56913456788" } }
    assert_response :redirect
    follow_redirect!
    assert_equal root_path, path
  end
  
  test "should permit name and phone parameters for professor sign up" do
    post professor_registration_path, 
         params: { professor: { email: "professor_test@example.com", password: "password", name: "Professor_test", phone: "56923456788" } }
    assert_response :redirect
    follow_redirect!
    assert_equal root_path, path
  end

  test "should redirect to root path after student sign in" do
    student = Student.create(email: "student2_test@example.com", password: "password", name: "Student2_test", phone: "56933456788")
    
    post student_session_path, params: { student: { email: student.email, password: "password" } }
    assert_response :redirect
    follow_redirect!
    assert_equal root_path, path
  end

  test "should redirect to root path after professor sign in" do
    professor = Professor.create(email: "professor2_test@example.com", password: "password", name: "Professor2_test", phone: "56943456788")

    post professor_session_path, params: { professor: { email: professor.email, password: "password" } }
    assert_response :redirect
    follow_redirect!
    assert_equal root_path, path
  end


end