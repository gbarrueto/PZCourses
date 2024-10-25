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
    new_test = Test.create(course: @course)
    assert_equal initial_count + 1, @course.reload.questions_quizz.to_i
  end

  test "should decrement course tests count after destroy" do
    initial_count = @course.tests.count
    @test.destroy
    assert_equal initial_count - 1, @course.reload.questions_quizz.to_i
  end


  teardown do
    Rails.cache.clear
  end
end
