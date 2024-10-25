require "test_helper"

class ReviewTest < ActiveSupport::TestCase
  test 'should be valid with valid attributes' do
    review = reviews(:one)
    assert review.valid?
  end

  test 'should be valid with a body of 500 characters or less' do
    valid_body = 'A' * 500
    review = Review.new(
      course: courses(:one),
      student: students(:one),
      calification: 4,
      body: valid_body
    )
    assert review.valid?
  end


  # Invalid attributes

  test 'should not be valid with calification > 5' do
    review = Review.new(
      course: courses(:one),
      student: students(:one),
      calification: 6,
      body: 'Default body'
    )
    assert_not review.valid?
    assert_includes review.errors[:calification], "must be less than or equal to 5"
  end
  test 'should not be valid with calification < 0' do
    review = reviews(:invalid_calification_2)
    assert_not review.valid?
    assert_includes review.errors[:calification], "must be greater than or equal to 0"
  end

  test 'should not be valid without calification' do
    review = Review.new(
      course: courses(:one),
      student: students(:one),
      body: 'Default body'
    )
    assert_not review.valid?
    assert_includes review.errors[:calification], "can't be blank"
  end

  test 'should not be valid without a course' do
    review = Review.new(
      student: students(:one),
      calification: 3,
      body: 'Good course'
    )
    assert_not review.valid?
    assert_includes review.errors[:course], "must exist"
  end

  test 'should not be valid without a student' do
    review = Review.new(
      course: courses(:one),
      calification: 4,
      body: 'Great course'
    )
    assert_not review.valid?
    assert_includes review.errors[:student], "must exist"
  end

  test 'should not be valid with a body longer than 500 characters' do
    long_body = 'A' * 501
    review = Review.new(
      course: courses(:one),
      student: students(:one),
      calification: 3,
      body: long_body
    )
    assert_not review.valid?
    assert_includes review.errors[:body], "is too long (maximum is 500 characters)"
  end

  teardown do
    Rails.cache.clear
  end

end
