require "test_helper"

class Admins::DashboardControllerTest < ActionDispatch::IntegrationTest
  test "should get show" do
    get admins_dashboard_show_url
    assert_response :success
  end
end
