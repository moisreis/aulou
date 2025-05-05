require "test_helper"

class Admins::SchoolClassesControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get admins_school_classes_index_url
    assert_response :success
  end
end
