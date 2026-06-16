require "test_helper"

class PhotosControllerTest < ActionDispatch::IntegrationTest
  test "should get root/index" do
    get root_path
    assert_response :success
  end

  test "should redirect /photos to root" do
    get "/photos"
    assert_redirected_to root_path
  end

  test "should get new" do
    get new_photo_path
    assert_response :success
  end

  test "requesting page 1 as turbo_stream returns HTML" do
    get root_path, headers: { "Accept" => "text/vnd.turbo-stream.html" }
    assert_response :success
    assert_equal "text/html; charset=utf-8", response.headers["Content-Type"]
  end

  test "requesting page 2 as turbo_stream returns turbo stream" do
    get root_path, params: { page: 2 }, headers: { "Accept" => "text/vnd.turbo-stream.html" }
    assert_response :success
    assert_equal "text/vnd.turbo-stream.html; charset=utf-8", response.headers["Content-Type"]
  end
end
