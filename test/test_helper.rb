ENV["RAILS_ENV"] ||= "test"
require 'simplecov'
SimpleCov.start 'rails'
require_relative "../config/environment"
require "rails/test_help"
# SimpleCov.start do
  # add_filter '/test/'

#   add_group 'AppModels', 'app/models'
#   add_group 'TestModels', 'test/models'
#   add_group 'AppControllers', 'app/controllers'
#   add_group 'TestControllers', 'test/controllers'
#   add_group 'AppHelpers', 'app/helpers'
#   add_group 'TestHelpers', 'test/helpers'
# end

class ActiveSupport::TestCase
  # Run tests in parallel with specified workers
  parallelize(workers: 1)

  # Setup all fixtures in test/fixtures/*.yml for all tests in alphabetical order.
  fixtures :all

  # Add more helper methods to be used by all tests here...
end
