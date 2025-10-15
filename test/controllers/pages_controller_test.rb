require "test_helper"

class PagesControllerTest < ActionDispatch::IntegrationTest
  test "should get home" do
    get pages_home_url
    assert_response :success
  end

  test "should get concept" do
    get pages_concept_url
    assert_response :success
  end

  test "should get services" do
    get pages_services_url
    assert_response :success
  end

  test "should get conciergerie" do
    get pages_conciergerie_url
    assert_response :success
  end

  test "should get rdv" do
    get pages_rdv_url
    assert_response :success
  end
end
