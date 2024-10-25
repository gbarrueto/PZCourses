require "test_helper"

class StudentTest < ActiveSupport::TestCase
  def setup
    @student = students(:one) # assumes a valid student fixture named :one
  end

  test "should be valid with valid attributes" do
    assert @student.valid?
  end

end
