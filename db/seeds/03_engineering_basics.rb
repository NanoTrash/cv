seed_tool(
  slug: "bash", name: "Bash", category: "Системные", position: 13,
  documentation_url: "https://www.gnu.org/software/bash/manual/bash.html",
  description: "Базовые команды и конструкции shell для диагностики, обработки файлов и автоматизации инженерных задач.",
  commands: [
    { title: "Безопасный режим shell-скрипта", body: "set -euo pipefail", description: "Остановить скрипт при ошибке, неинициализированной переменной и ошибке в конвейере.", theme: "systems", risk: "passive", source: "https://www.gnu.org/software/bash/manual/bash.html#The-Set-Builtin", context: "Размещайте в начале скрипта и проверяйте особые случаи команд, где ненулевой код ожидаем." },
    { title: "Конвейер с кодами ошибок", body: "set -o pipefail\n{{command}} | tee {{output}}", description: "Сохранить вывод команды и учитывать ошибку любого элемента конвейера.", theme: "reporting", source: "https://www.gnu.org/software/bash/manual/bash.html#Pipelines" },
    { title: "Поиск файлов по имени", body: "find {{directory}} -type f -name '{{pattern}}' -print", description: "Рекурсивно найти обычные файлы по шаблону имени.", theme: "systems", risk: "passive", source: "https://www.gnu.org/software/findutils/manual/html_mono/find.html" },
    { title: "Поиск текста в файлах", body: "grep -Rni --color=auto '{{pattern}}' {{directory}}", description: "Рекурсивно найти строки без учёта регистра и показать номера совпадений.", theme: "systems", risk: "passive", source: "https://www.gnu.org/software/grep/manual/grep.html" },
    { title: "Размеры каталогов первого уровня", body: "du -h --max-depth=1 {{directory}} | sort -h", description: "Оценить распределение занимаемого места по каталогам.", theme: "systems", risk: "passive", source: "https://www.gnu.org/software/coreutils/manual/html_node/du-invocation.html" },
    { title: "Архив каталога", body: "tar -czf {{archive}}.tar.gz -C {{parent_directory}} {{directory_name}}", description: "Создать gzip-архив без сохранения лишнего абсолютного пути.", theme: "reporting", source: "https://www.gnu.org/software/tar/manual/tar.html" },
    { title: "Журнал службы за последний час", body: "journalctl -u {{service}} --since '1 hour ago' --no-pager", description: "Показать свежие записи указанной systemd-службы.", theme: "systems", risk: "passive", source: "https://www.freedesktop.org/software/systemd/man/latest/journalctl.html" },
    { title: "Слушающие сокеты", body: "ss -tulpn", description: "Показать TCP/UDP-слушатели и связанные процессы.", theme: "systems", risk: "passive", source: "https://man7.org/linux/man-pages/man8/ss.8.html" },
    { title: "Обработка списка в цикле", body: "while IFS= read -r item; do\n  printf '%s\\n' \"$item\"\ndone < {{input_file}}", description: "Построчно прочитать файл без искажения пробелов и обратных слешей.", theme: "systems", risk: "passive", source: "https://www.gnu.org/software/bash/manual/bash.html#Looping-Constructs" },
    { title: "Фоновая работа и ожидание", body: "{{command_one}} &\n{{command_two}} &\nwait", description: "Запустить две независимые задачи параллельно и дождаться их завершения.", theme: "systems", source: "https://www.gnu.org/software/bash/manual/bash.html#Lists" }
  ]
)

seed_tool(
  slug: "powershell", name: "PowerShell", category: "Системные", position: 14,
  documentation_url: "https://learn.microsoft.com/en-us/powershell/scripting/overview",
  description: "Кроссплатформенная автоматизация Windows и Linux с объектным конвейером и встроенной справкой.",
  commands: [
    { title: "Справка по команде", body: "Get-Help {{command}} -Full", description: "Получить полную справку установленной версии cmdlet.", theme: "systems", risk: "passive", source: "https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/get-help" },
    { title: "Процессы по потреблению CPU", body: "Get-Process | Sort-Object CPU -Descending | Select-Object -First 10", description: "Показать десять процессов с наибольшим суммарным временем CPU.", theme: "systems", risk: "passive", source: "https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.management/get-process" },
    { title: "Работающие службы", body: "Get-Service | Where-Object Status -eq 'Running' | Sort-Object Name", description: "Отфильтровать активные службы и отсортировать их по имени.", theme: "systems", risk: "passive", source: "https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.management/get-service" },
    { title: "Последние события Security", body: "Get-WinEvent -LogName Security -MaxEvents 50", description: "Получить 50 последних событий журнала безопасности Windows.", theme: "systems", risk: "passive", privilege: "root", source: "https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.diagnostics/get-winevent" },
    { title: "Большие файлы в каталоге", body: "Get-ChildItem -Path {{path}} -Recurse -File | Sort-Object Length -Descending | Select-Object -First 20 FullName,Length", description: "Найти двадцать самых больших файлов с полными путями.", theme: "systems", risk: "passive", source: "https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.management/get-childitem" },
    { title: "Локальные администраторы", body: "Get-LocalGroupMember -Group Administrators", description: "Проверить членство в локальной группе администраторов.", theme: "privileges", risk: "passive", privilege: "root", source: "https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.localaccounts/get-localgroupmember" },
    { title: "HTTP API в структурированный объект", body: "Invoke-RestMethod -Uri {{url}} -Method Get", description: "Выполнить HTTP-запрос и автоматически преобразовать JSON/XML в объект PowerShell.", theme: "systems", source: "https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.utility/invoke-restmethod" },
    { title: "Экспорт объектов в CSV", body: "{{command}} | Export-Csv -Path {{output}} -NoTypeInformation -Encoding utf8", description: "Сохранить результат объектного конвейера для обработки или отчёта.", theme: "reporting", risk: "passive", source: "https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.utility/export-csv" },
    { title: "Сводка конфигурации компьютера", body: "Get-ComputerInfo | Select-Object OsName,OsVersion,CsTotalPhysicalMemory", description: "Получить основные сведения об ОС, версии и объёме памяти.", theme: "systems", risk: "passive", source: "https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.management/get-computerinfo" }
  ]
)

seed_tool(
  slug: "docker", name: "Docker", category: "Контейнеры", position: 15,
  documentation_url: "https://docs.docker.com/reference/cli/docker/",
  description: "Управление контейнерами, образами, журналами, сетями и Compose-окружением через официальный CLI.",
  commands: [
    { title: "Список работающих контейнеров", body: "docker ps --format 'table {{.Names}}\\t{{.Image}}\\t{{.Status}}'", description: "Показать имена, образы и состояние контейнеров в компактной таблице.", theme: "containers", risk: "passive", source: "https://docs.docker.com/reference/cli/docker/container/ls/" },
    { title: "Одноразовый интерактивный контейнер", body: "docker run --rm -it --name {{name}} {{image}}", description: "Запустить контейнер с терминалом и автоматически удалить его после завершения.", theme: "containers", source: "https://docs.docker.com/reference/cli/docker/container/run/" },
    { title: "Контейнер в фоне с портом", body: "docker run -d --name {{name}} -p 127.0.0.1:{{host_port}}:{{container_port}} --restart unless-stopped {{image}}", description: "Запустить службу в фоне, опубликовав порт только на localhost.", theme: "containers", source: "https://docs.docker.com/reference/cli/docker/container/run/" },
    { title: "Журналы контейнера", body: "docker logs --tail 100 -f {{container}}", description: "Показать последние 100 строк и продолжить чтение журнала.", theme: "containers", risk: "passive", source: "https://docs.docker.com/reference/cli/docker/container/logs/" },
    { title: "Shell внутри контейнера", body: "docker exec -it {{container}} /bin/sh", description: "Открыть интерактивный shell в работающем контейнере.", theme: "containers", risk: "intrusive", source: "https://docs.docker.com/reference/cli/docker/container/exec/" },
    { title: "Детальная конфигурация", body: "docker inspect {{container}}", description: "Получить JSON с конфигурацией, состоянием, сетью и mount-точками.", theme: "containers", risk: "passive", source: "https://docs.docker.com/reference/cli/docker/inspect/" },
    { title: "Запуск Compose-проекта", body: "docker compose -f {{compose_file}} up -d --build", description: "Собрать образы и запустить сервисы Compose в фоновом режиме.", theme: "containers", source: "https://docs.docker.com/reference/cli/docker/compose/up/" },
    { title: "Проверка Compose-конфигурации", body: "docker compose -f {{compose_file}} config --quiet", description: "Проверить и нормализовать конфигурацию без запуска контейнеров.", theme: "containers", risk: "passive", source: "https://docs.docker.com/reference/cli/docker/compose/config/" },
    { title: "Использование диска", body: "docker system df", description: "Показать место, занимаемое образами, контейнерами, томами и кэшем.", theme: "containers", risk: "passive", source: "https://docs.docker.com/reference/cli/docker/system/df/" },
    { title: "Очистка неиспользуемых ресурсов", body: "docker system prune", description: "Удалить остановленные контейнеры, неиспользуемые сети, dangling images и build cache после подтверждения.", theme: "containers", risk: "intrusive", source: "https://docs.docker.com/reference/cli/docker/system/prune/", context: "Не добавляйте --volumes без отдельной проверки: это может удалить данные." }
  ]
)
