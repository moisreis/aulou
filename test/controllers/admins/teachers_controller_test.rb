require "test_helper"

class Admins::TeachersControllerTest < ActionDispatch::IntegrationTest
  test "should get show" do
    get admins_teachers_show_url
    assert_response :success
  end
end
