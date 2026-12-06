require "test_helper"

class CommandRelationTest < ActiveSupport::TestCase
  setup { create_test_catalog }

  test "connects commands and rejects self relations" do
    assert @nmap_command.outgoing_command_relations.first.to_command == @ffuf_command
    relation = CommandRelation.new(from_command: @nmap_command, to_command: @nmap_command, description: "Invalid")
    assert_not relation.valid?
  end
end
