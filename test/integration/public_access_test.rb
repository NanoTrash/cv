require "test_helper"

class PublicAccessTest < ActionDispatch::IntegrationTest
  setup { create_test_catalog }

  test "read-only pages and copy controls are public" do
    assert_no_difference "Workflow.count" do
      get root_url
      assert_response :success
      assert_select "button", text: "Копировать", minimum: 1
      get commands_url
      assert_response :success
      assert_select "[data-controller~='clipboard']", minimum: 1
      get command_url(@nmap_command)
      assert_response :success
      get tools_url
      assert_response :success
      get tool_url(@nmap)
      assert_response :success
      get theme_url(Theme.find_by!(slug: "recon"))
      assert_response :success
    end
  end

  test "CSP is enforced and every script receives a fresh valid nonce" do
    get root_url
    policy = response.headers["Content-Security-Policy"]
    assert_includes policy, "default-src 'self'"
    assert_includes policy, "object-src 'none'"
    assert_includes policy, "frame-ancestors 'self'"
    nonces = Nokogiri::HTML(response.body).css("script").map { |node| node["nonce"] }
    assert nonces.present?
    assert nonces.all?(&:present?)
    assert nonces.uniq.one?
    assert_includes policy, "'nonce-#{nonces.first}'"
    get root_url
    new_nonce = Nokogiri::HTML(response.body).css("script").map { |node| node["nonce"] }.uniq.first
    assert_not_equal nonces.first, new_nonce
  end

  test "anonymous users cannot save commands" do
    assert_no_difference "SavedCommand.count" do
      post save_command_url(@nmap_command)
    end
    assert_redirected_to new_session_path
    assert_no_difference "SavedCommand.count" do
      delete unsave_command_url(@nmap_command)
    end
    assert_redirected_to new_session_path
  end

  test "login after a rejected mutation returns to root" do
    user = create_test_user
    post save_command_url(@nmap_command)
    assert_redirected_to new_session_path
    post session_url, params: { email_address: user.email_address, password: vault_test_password }
    assert_redirected_to root_path
  end

  test "anonymous users cannot create or change plans" do
    assert_no_difference [ "Workflow.count", "WorkflowStep.count" ] do
      post add_to_workflow_command_url(@nmap_command)
    end
    assert_redirected_to new_session_path

    user = create_test_user
    workflow = Workflow.create!(user: user, title: "Existing plan")
    step = workflow.steps.create!(command: @nmap_command, position: 1, custom_command: @nmap_command.body)
    patch workflow_step_url(step), params: { workflow_step: { custom_command: "changed" } }
    assert_redirected_to new_session_path
    assert_equal @nmap_command.body, step.reload.custom_command
  end

  test "saved commands and workflow pages require authentication" do
    get saved_commands_url
    assert_redirected_to new_session_path
    get workflow_url
    assert_redirected_to new_session_path
    get export_workflow_url
    assert_redirected_to new_session_path
  end
end
