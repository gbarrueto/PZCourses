require "test_helper"

class TestTest < ActiveSupport::TestCase
  setup do
    @test = tests(:one)
    @course = courses(:one)
    @question = questions(:one)
  end

  # Associations
  test "should belong to a course" do
    assert_respond_to @test, :course
  end

  test "should have many questions" do
    assert_respond_to @test, :questions
  end

  test "should have many test_historials" do
    assert_respond_to @test, :test_historials
  end

  # Callbacks
  test "should increment course tests count after create" do
    initial_count = @course.tests.count
    expected_count = initial_count + 1
    new_test = Test.create(course: @course, name: "New test")
    if !new_test.valid?
      raise new_test.errors.full_messages.to_sentence
    end
    assert_equal expected_count, @course.reload.questions_quizz.to_i
  end

  test "should decrement course tests count after destroy" do
    initial_count = @course.tests.count
    expected_count = initial_count - 1
    if expected_count < 0
      expected_count = 0
    end
    if !@test.destroy
      raise @test.errors.full_messages.to_sentence
    end
    assert_equal expected_count, @course.reload.questions_quizz.to_i
  end


  teardown do
    Rails.cache.clear
  end
end
