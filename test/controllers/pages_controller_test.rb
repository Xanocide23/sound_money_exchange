require "test_helper"

class PagesControllerTest < ActionDispatch::IntegrationTest
  test "renders the marketing homepage" do
    get root_path

    assert_response :success
    assert_select "h1", /Real money has/
    assert_select "[data-controller~=?]", "spot-ticker"
  end
end
