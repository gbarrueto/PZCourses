require "test_helper"

class ReviewTest < ActiveSupport::TestCase
  test 'should be valid with valid attributes' do
    review = reviews(:one)
    assert review.valid?
  end

  test 'should not be valid with calification > 5' do
    review = reviews(:invalid_calification_1)
    assert_not review.valid?
  end
  test 'should not be valid with calification < 0' do
    review = reviews(:invalid_calification_2)
    assert_not review.valid?
  end

end
