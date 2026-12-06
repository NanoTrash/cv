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
end
