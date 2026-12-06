require "test_helper"

class CommandTest < ActiveSupport::TestCase
  setup { create_test_catalog }

  test "extracts unique template variables" do
    @nmap_command.body = "nmap {{ target }} {{target}} -p {{ports}}"
    assert_equal %w[target ports], @nmap_command.variables
  end

  test "does not treat Docker format expressions as variables" do
    @bash_command.body = "docker ps --format '{{.Names}}'"
    assert_empty @bash_command.variables
  end

  test "requires an official source" do
    @nmap_command.source_url = nil
    assert_not @nmap_command.valid?
  end
end
