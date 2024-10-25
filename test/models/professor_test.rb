require "test_helper"

class ProfessorTest < ActiveSupport::TestCase
  setup do
    @professor = professors(:one)
  end

  # Validations
  test "should be valid with valid attributes" do
    assert @professor.valid?
  end

  test "should not be valid without a name" do
    @professor.name = nil
    assert_not @professor.valid?
    assert_includes @professor.errors[:name], "can't be blank"
  end

  test "should not be valid with a description longer than 500 characters" do
    @professor.description = "A" * 501
    assert_not @professor.valid?
    assert_includes @professor.errors[:description], "is too long (maximum is 500 characters)"
  end

  test "should not be valid without a phone number" do
    @professor.phone = nil
    assert_not @professor.valid?
    assert_includes @professor.errors[:phone], "can't be blank"
  end

  test "should not be valid with a phone number less than 11 characters" do
    @professor.phone = "1234567890"
    assert_not @professor.valid?
    assert_includes @professor.errors[:phone], "is the wrong length (should be 11 characters)"
  end

  test "should not be valid with a non-unique phone number" do
    duplicate_professor = @professor.dup
    duplicate_professor.email = "unique@example.com"
    duplicate_professor.save
    assert_not duplicate_professor.valid?
    assert_includes duplicate_professor.errors[:phone], "has already been taken"
  end

  test "should not be valid without an email" do
    @professor.email = nil
    assert_not @professor.valid?
    assert_includes @professor.errors[:email], "can't be blank"
  end

  test "should not be valid with a non-unique email" do
    duplicate_professor = @professor.dup
    duplicate_professor.phone = "12345678901"
    duplicate_professor.save
    assert_not duplicate_professor.valid?
    assert_includes duplicate_professor.errors[:email], "has already been taken"
  end

  # Associations
  test "should have many courses" do
    assert_respond_to @professor, :courses
  end

  test "should have many requests" do
    assert_respond_to @professor, :requests
  end

  test "should have many messages" do
    assert_respond_to @professor, :messages
  end

  # Active Storage
  test "should attach default profile image if not attached" do
    professor_without_image = Professor.new(
      name: "New Professor",
      phone: "12345678911",
      email: "newprofessor@example.com",
      password: "password"
    )
    professor_without_image.save

    assert professor_without_image.profile_image.attached?
    assert_equal "default_profile_image_godtxc.png", professor_without_image.profile_image.filename.to_s
  end

  teardown do
    Rails.cache.clear
  end
end
