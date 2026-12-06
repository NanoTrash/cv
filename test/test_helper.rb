ENV["RAILS_ENV"] ||= "test"
require_relative "../config/environment"
require "rails/test_help"
require_relative "test_helpers/session_test_helper"

module ActiveSupport
  class TestCase
    parallelize(workers: :number_of_processors)

    def vault_test_password
      "commands-vault-test-password-2026"
    end

    def create_test_user(email: "analyst@example.com")
      User.create!(email_address: email, password: vault_test_password, password_confirmation: vault_test_password)
    end

    def create_test_catalog
      recon = Theme.create!(name: "Первичная разведка", slug: "recon", description: "Сетевая разведка", position: 1)
      web = Theme.create!(name: "Веб-анализ", slug: "web", description: "Веб-анализ", position: 2)
      systems = Theme.create!(name: "Системное администрирование", slug: "systems", description: "Администрирование", position: 3)
      @nmap = Tool.create!(name: "Nmap", slug: "nmap", category: "Разведка", description: "Сетевой сканер", documentation_url: "https://nmap.org/book/man.html", position: 1)
      @ffuf = Tool.create!(name: "ffuf", slug: "ffuf", category: "Веб-анализ", description: "Веб-фаззер", documentation_url: "https://github.com/ffuf/ffuf", position: 2)
      @bash = Tool.create!(name: "Bash", slug: "bash", category: "Системные", description: "Shell", documentation_url: "https://www.gnu.org/software/bash/manual/bash.html", position: 3)
      @nmap_command = Command.create!(tool: @nmap, theme: recon, title: "Базовое сканирование", body: "nmap -sV {{target}}", description: "Определить версии служб", context: "Только для авторизованных целей", source_url: "https://nmap.org/book/man.html", privilege: "user", risk_level: "active", position: 1)
      @ffuf_command = Command.create!(tool: @ffuf, theme: web, title: "Поиск каталогов", body: "ffuf -w {{wordlist}} -u {{url}}/FUZZ", description: "Поиск веб-содержимого", source_url: "https://github.com/ffuf/ffuf", privilege: "user", risk_level: "active", position: 1)
      @bash_command = Command.create!(tool: @bash, theme: systems, title: "Безопасный режим", body: "set -euo pipefail", description: "Надёжный shell-скрипт", source_url: "https://www.gnu.org/software/bash/manual/bash.html#The-Set-Builtin", privilege: "user", risk_level: "passive", position: 1)
      ToolRelation.create!(from_tool: @nmap, to_tool: @ffuf, relation_type: "next", description: "Проверить обнаруженный HTTP-сервис")
      CommandRelation.create!(from_command: @nmap_command, to_command: @ffuf_command, relation_type: "next", description: "Проверить HTTP после Nmap")
    end
  end
end
