require "test_helper"

class StudentTest < ActiveSupport::TestCase
  def setup
    @student = students(:one) # assumes a valid student fixture named :one
  end

  test "should be valid with valid attributes" do
    assert @student.valid?
  end


  # Invalid students

  test "should not be valid without a name" do
    @student.name = nil
    assert_not @student.valid?
    assert_includes @student.errors[:name], "can't be blank"
  end

  test "should not be valid with a description longer than 500 characters" do
    @student.description = "A" * 501
    assert_not @student.valid?
    assert_includes @student.errors[:description], "is too long (maximum is 500 characters)"
  end

  test "should not be valid without a phone number" do
    @student.phone = nil
    assert_not @student.valid?
    assert_includes @student.errors[:phone], "can't be blank"
  end

  test "should not be valid with a phone number less than 11 characters" do
    @student.phone = "1234567890"
    assert_not @student.valid?
    assert_includes @student.errors[:phone], "is the wrong length (should be 11 characters)"
  end

  test "should not be valid with a non-unique phone number" do
    duplicate_student = @student.dup
    duplicate_student.email = "unique@example.com"
    duplicate_student.save
    assert_not duplicate_student.valid?
    assert_includes duplicate_student.errors[:phone], "has already been taken"
  end

  test "should not be valid without an email" do
    @student.email = nil
    assert_not @student.valid?
    assert_includes @student.errors[:email], "can't be blank"
  end

  test "should not be valid with a non-unique email" do
    duplicate_student = @student.dup
    duplicate_student.phone = "12345678901"
    duplicate_student.save
    assert_not duplicate_student.valid?
    assert_includes duplicate_student.errors[:email], "has already been taken"
  end



  # Associations
  test "should have many reviews" do
    assert_respond_to @student, :reviews
  end

  test "should have many requests" do
    assert_respond_to @student, :requests
  end

  test "should have many messages" do
    assert_respond_to @student, :messages
  end

  test "should have many course_students" do
    assert_respond_to @student, :course_students
  end

  test "should have many test_historials" do
    assert_respond_to @student, :test_historials
  end

  test "should have many courses through course_students" do
    assert_respond_to @student, :courses
  end

  test "should have many answers" do
    assert_respond_to @student, :answers
  end


  # Active Storage
  test "should attach default profile image if not attached" do
    student_without_image = Student.new(
      name: "New Student",
      phone: "12342378901",
      email: "newstudent@example.com",
      password: "password"
    )
    student_without_image.save

    assert student_without_image.profile_image.attached?
    assert_equal "default_profile_image_godtxc.png", student_without_image.profile_image.filename.to_s
  end

end
