require "test_helper"

class DirectUploadsTest < ActionDispatch::IntegrationTest
  def blob_params
    {
      blob: {
        filename: "audit.txt", byte_size: 9,
        checksum: Digest::MD5.base64digest("audit-only"), content_type: "text/plain"
      }
    }
  end

  test "anonymous direct upload is denied even with forgery protection disabled in test" do
    assert_no_difference "ActiveStorage::Blob.count" do
      post "/rails/active_storage/direct_uploads", params: blob_params, as: :json
    end
    assert_redirected_to new_session_path
  end

  test "authenticated direct upload remains available" do
    sign_in_as create_test_user
    assert_difference "ActiveStorage::Blob.count", 1 do
      post "/rails/active_storage/direct_uploads", params: blob_params, as: :json
    end
    assert_response :success
  end
end
