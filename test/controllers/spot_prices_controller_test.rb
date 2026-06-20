require "test_helper"

class SpotPricesControllerTest < ActionDispatch::IntegrationTest
  setup do
    Rails.cache.clear
  end

  test "returns indicative spot prices as json" do
    get spot_prices_path(format: :json)

    assert_response :success

    body = response.parsed_body
    assert_equal false, body["live"]
    assert_includes body["prices"], "gold"
    assert_includes body["prices"], "silver"
    assert_includes body["prices"], "platinum"
    assert body["as_of"].present?
  end
end
