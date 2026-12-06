require "test_helper"

class RegistrationsControllerTest < ActionDispatch::IntegrationTest
  test "creates a user and starts a session" do
    assert_difference [ "User.count", "Session.count" ], 1 do
      post registration_path, params: { user: { email_address: "new@example.com", password: vault_test_password, password_confirmation: vault_test_password } }
    end
    assert_redirected_to root_path
    assert cookies[:session_id]
  end

  test "rejects short password" do
    assert_no_difference "User.count" do
      post registration_path, params: { user: { email_address: "new@example.com", password: "short", password_confirmation: "short" } }
    end
    assert_response :unprocessable_entity
  end

  test "rejects duplicate normalized email" do
    create_test_user
    assert_no_difference "User.count" do
      post registration_path, params: { user: { email_address: " ANALYST@example.com ", password: vault_test_password, password_confirmation: vault_test_password } }
    end
    assert_response :unprocessable_entity
  end
end
