require "test_helper"

class WorkflowTest < ActiveSupport::TestCase
  setup { create_test_catalog }

  test "adds commands sequentially" do
    workflow = Workflow.create!(user: create_test_user, title: "Test")
    workflow.add_command(@nmap_command)
    second = workflow.add_command(@ffuf_command)
    assert_equal 2, second.position
    assert_equal @ffuf_command.body, second.custom_command
  end
  test "limits plan and step input sizes" do
    workflow = Workflow.new(user: create_test_user, title: "a" * 121)
    assert_not workflow.valid?
    workflow.title = "Valid"
    workflow.save!
    step = workflow.steps.new(command: @nmap_command, position: 1, custom_command: "a" * 20_001)
    assert_not step.valid?
    step.custom_command = "valid"
    step.notes = "a" * 20_001
    assert_not step.valid?
  end
end
