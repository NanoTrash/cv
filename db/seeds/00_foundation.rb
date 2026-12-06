themes = [
  [ "recon", "Первичная разведка", "Обнаружение хостов, портов, сервисов, доменов и внешнего периметра." ],
  [ "web", "Веб-анализ", "Поиск содержимого, виртуальных хостов, параметров и уязвимостей веб-приложений." ],
  [ "ad", "Active Directory", "Анализ домена, учётных записей, групп, сертификатов и путей повышения привилегий." ],
  [ "credentials", "Учётные данные и пароли", "Проверка доступа, работа с хешами и аудит качества учётных данных." ],
  [ "exploitation", "Эксплуатация", "Проверка уязвимостей, полезные нагрузки и управление авторизованными сессиями." ],
  [ "tunneling", "Тунелирование и доступ", "Маршрутизация через промежуточные хосты и организация удалённого доступа." ],
  [ "privileges", "Анализ привилегий", "Проверка прав, членства в группах и конфигураций повышения привилегий." ],
  [ "systems", "Системное администрирование", "Повседневная диагностика Linux, Windows, служб, файлов и журналов." ],
  [ "containers", "Контейнеры", "Запуск, диагностика, сопровождение и очистка Docker-окружения." ],
  [ "reporting", "Сбор результатов", "Сохранение вывода, нормализация данных и подготовка материалов отчёта." ],
  [ "development", "Разработка и поставка", "Git, контроль изменений, совместная разработка и подготовка релизов." ],
  [ "everyday", "Повседневная работа", "Простые операции с файлами, системой, сетью и данными для обычного пользователя компьютера." ],
  [ "dfir", "Расследование и DFIR", "Сбор и анализ сетевых, дисковых и памятных доказательств при расследовании инцидентов." ],
  [ "appsec", "Безопасность приложений", "Проверка кода, зависимостей, секретов, образов и цепочки поставки." ]
]
themes.each_with_index do |(slug, name, description), position|
  Theme.find_or_initialize_by(slug: slug).tap do |theme|
    theme.assign_attributes(name: name, description: description, position: position)
    theme.save!
  end
end

def add_commands(tool_slug, entries)
  tool = Tool.find_by!(slug: tool_slug)
  entries.each do |entry|
    command = tool.commands.find_or_initialize_by(title: entry.fetch(:title))
    command.position = tool.commands.maximum(:position).to_i + 1 if command.new_record?
    command.assign_attributes(
      theme: Theme.find_by!(slug: entry.fetch(:theme)),
      body: entry.fetch(:body), description: entry.fetch(:description),
      context: entry[:context], source_url: entry.fetch(:source, tool.documentation_url),
      privilege: entry.fetch(:privilege, "user"), risk_level: entry.fetch(:risk, "active"),
      complexity: entry.fetch(:complexity, "basic")
    )
    command.position = entry[:position] if entry[:position].present?
    command.save!
  end
end

def seed_tool(data)
  tool = Tool.find_or_initialize_by(slug: data.fetch(:slug))
  tool.assign_attributes(
    name: data.fetch(:name), category: data.fetch(:category),
    description: data.fetch(:description), documentation_url: data.fetch(:documentation_url),
    position: data.fetch(:position)
  )
  tool.save!
  add_commands(tool.slug, data.fetch(:commands))
end

def link_commands(from_tool_slug, from_title, to_tool_slug, to_title, description, relation_type = "next")
  from_command = Tool.find_by!(slug: from_tool_slug).commands.find_by!(title: from_title)
  to_command = Tool.find_by!(slug: to_tool_slug).commands.find_by!(title: to_title)
  relation = CommandRelation.find_or_initialize_by(from_command: from_command, to_command: to_command, relation_type: relation_type)
  relation.description = description
  relation.save!
end
