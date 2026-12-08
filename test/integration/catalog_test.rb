require "test_helper"

class CatalogTest < ActionDispatch::IntegrationTest
  setup { create_test_catalog }

  test "dashboard and official sources are visible" do
    get root_url
    assert_response :success
    assert_select ".hero h1", count: 0
    assert_select ".hero p", text: "Команды из официальной документации, тематические подборки и последовательности действий."
    assert_select "a[href='https://nmap.org/book/man.html']"
    assert_select ".brand-logo"
    assert_select "a[href='#{theme_path("everyday")}']"
    assert_select "a[href='#{commands_path(complexity: "complex")}']"
    assert_select "link[rel='icon'][href*='apt0-logo']"
  end

  test "search filters results by all terms" do
    get commands_url(q: "nmap базовое")
    assert_response :success
    assert_select ".command-card", 1
    assert_select ".command-card h3", /Базовое сканирование/
  end

  test "search safely handles SQL wildcard and quote input" do
    get commands_url(q: "%' OR 1=1 --")
    assert_response :success
    assert_select ".command-card", 0
  end

  test "search results open commands outside results frame" do
    get commands_url(q: "nmap")
    assert_response :success
    assert_select "form[data-turbo-frame='commands-results']"
    assert_select "turbo-frame#commands-results[target='_top']" do
      assert_select "a[href='#{command_path(@nmap_command)}']", minimum: 2
    end
  end

  test "command page contains interactive builder" do
    get command_url(@nmap_command)
    assert_response :success
    assert_select "[data-controller~='command-builder']"
    assert_select "[data-variable-name='target']"
  end

  test "filters advanced and expert constructions together" do
    @nmap_command.update!(complexity: "expert")
    @ffuf_command.update!(complexity: "advanced")
    get commands_url(complexity: "complex")
    assert_response :success
    assert_select ".command-card", 2
    assert_select ".badge", text: "Экспертная"
    assert_select ".badge", text: "Сложная"
  end

  test "command page displays directly related commands" do
    get command_url(@nmap_command)
    assert_response :success
    assert_select "h2", text: "Связанные команды"
    assert_select "a[href='#{command_path(@ffuf_command)}']", minimum: 1
  end

  test "tool page displays workflow relation" do
    get tool_url(@nmap)
    assert_response :success
    assert_select ".relation-item", /Nmap →/
  end
end
