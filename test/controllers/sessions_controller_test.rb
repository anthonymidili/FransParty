require "test_helper"

class SessionsControllerTest < ActionDispatch::IntegrationTest
  setup do
    ENV["ADMIN_PASSWORD"] = "secret123"
  end

  test "should get new" do
    get new_session_path
    assert_response :success
  end

  test "should log in with correct password" do
    post session_path, params: { password: "secret123" }
    assert_redirected_to root_path
    assert_equal "Signed in as admin.", flash[:notice]
    assert_equal true, session[:admin]
  end

  test "should not log in with incorrect password" do
    post session_path, params: { password: "wrong" }
    assert_response :unprocessable_entity
    assert_equal "Incorrect password.", flash[:alert]
    assert_nil session[:admin]
  end
end
