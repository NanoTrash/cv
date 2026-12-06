require "test_helper"

class ToolRelationTest < ActiveSupport::TestCase
  setup { create_test_catalog }

  test "does not allow a self relation" do
    relation = ToolRelation.new(from_tool: @nmap, to_tool: @nmap, description: "Invalid")
    assert_not relation.valid?
  end
end
