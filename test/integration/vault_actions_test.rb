require "test_helper"

class VaultActionsTest < ActionDispatch::IntegrationTest
  setup do
    create_test_catalog
    @user = create_test_user
    sign_in_as @user
  end

  test "save is idempotent and unsave removes only this session record" do
    assert_difference "SavedCommand.count", 1 do
      post save_command_url(@nmap_command)
    end
    assert_no_difference "SavedCommand.count" do
      post save_command_url(@nmap_command)
    end
    get saved_commands_url
    assert_select ".command-card", 1
    assert_difference "SavedCommand.count", -1 do
      delete unsave_command_url(@nmap_command)
    end
  end

  test "analyst builds edits reorders and exports a workflow" do
    post add_to_workflow_command_url(@nmap_command)
    post add_to_workflow_command_url(@ffuf_command)
    workflow = Workflow.find_by!(user: @user)
    first, second = workflow.steps.to_a

    patch workflow_step_url(first), params: { workflow_step: { custom_command: "nmap -sV 192.0.2.10", notes: "Лабораторная цель" } }
    assert_equal "nmap -sV 192.0.2.10", first.reload.custom_command

    patch move_down_workflow_step_url(first)
    assert_operator first.reload.position, :>, second.reload.position

    get export_workflow_url
    assert_response :success
    assert_includes response.body, "nmap -sV 192.0.2.10"
    assert_includes response.body, "Источник: https://nmap.org/book/man.html"

    assert_difference "WorkflowStep.count", -1 do
      delete workflow_step_url(first)
    end
  end

  test "workflow prioritizes a directly linked next command" do
    post add_to_workflow_command_url(@nmap_command)
    assert_response :redirect
    get workflow_url
    assert_select ".command-card h3", /Поиск каталогов/
  end

  test "export escapes HTML and cannot be escaped with backtick fences" do
    workflow = Workflow.create!(user: @user, title: "Audit <script>alert(1)</script>")
    step = workflow.add_command(@nmap_command)
    step.update!(custom_command: "```\n<script>alert(2)</script>", notes: "<img src=x onerror=alert(3)>")
    get export_workflow_url
    assert_response :success
    assert_includes response.body, "Audit &lt;script&gt;alert(1)&lt;/script&gt;"
    assert_includes response.body, "````\n```\n<script>alert(2)</script>\n````"
    assert_includes response.body, "&lt;img src=x onerror=alert(3)&gt;"
  end

  test "workflow steps from another session are inaccessible" do
    other = Workflow.create!(user: create_test_user(email: "other@example.com"), title: "Other")
    step = other.add_command(@nmap_command)
    patch workflow_step_url(step), params: { workflow_step: { custom_command: "changed" } }
    assert_response :not_found
    assert_equal @nmap_command.body, step.reload.custom_command
  end
end
