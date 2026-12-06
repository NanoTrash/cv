require "test_helper"

class UserTest < ActiveSupport::TestCase
  test "normalizes email and requires a long password" do
    user = User.create!(email_address: " ANALYST@Example.com ", password: vault_test_password, password_confirmation: vault_test_password)
    assert_equal "analyst@example.com", user.email_address

    short = User.new(email_address: "short@example.com", password: "short", password_confirmation: "short")
    assert_not short.valid?
    assert short.errors[:password].present?
  end

  test "does not allow duplicate email regardless of case" do
    create_test_user
    duplicate = User.new(email_address: "ANALYST@example.com", password: vault_test_password, password_confirmation: vault_test_password)
    assert_not duplicate.valid?
  end
end
