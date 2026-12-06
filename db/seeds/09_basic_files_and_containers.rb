add_commands "bash", [
  {
    title: "Текущий каталог",
    body: "pwd",
    description: "Показать полный путь каталога, в котором вы сейчас находитесь.",
    context: "Используйте перед созданием или удалением файлов, чтобы проверить текущее расположение.",
    theme: "systems", complexity: "basic", risk: "passive", source: "https://www.gnu.org/software/bash/manual/bash.html"
  },
  {
    title: "Подробный список содержимого каталога",
    body: "ls -la -- {{directory}}",
    description: "Показать обычные и скрытые файлы, права, владельцев, размеры и даты изменения.",
    context: "-- завершает разбор опций, поэтому путь, начинающийся с дефиса, не будет воспринят как флаг.",
    theme: "systems", complexity: "basic", risk: "passive", source: "https://www.gnu.org/software/coreutils/manual/html_node/ls-invocation.html"
  },
  {
    title: "Создать каталог с родительскими каталогами",
    body: "mkdir -p -- {{directory}}",
    description: "Создать каталог и недостающие промежуточные каталоги без ошибки, если путь уже существует.",
    context: "Например, mkdir -p results/project-01 создаст сразу оба уровня.",
    theme: "systems", complexity: "basic", risk: "active", source: "https://www.gnu.org/software/coreutils/manual/html_node/mkdir-invocation.html"
  },
  {
    title: "Создать пустой файл",
    body: "touch -- {{file}}",
    description: "Создать файл, если его нет, либо обновить время доступа и изменения существующего файла.",
    context: "touch не очищает содержимое существующего файла.",
    theme: "systems", complexity: "basic", risk: "active", source: "https://www.gnu.org/software/coreutils/manual/html_node/touch-invocation.html"
  },
  {
    title: "Создать каталог и файл в нём",
    body: "mkdir -p -- {{directory}} && touch -- {{directory}}/{{file}}",
    description: "Сначала создать каталог, а затем пустой файл внутри него.",
    context: "&& выполняет touch только при успешном создании каталога. Подставьте имя файла без дополнительных разделителей пути.",
    theme: "systems", complexity: "basic", risk: "active", source: "https://www.gnu.org/software/bash/manual/bash.html#Lists"
  },
  {
    title: "Удалить файл с подтверждением",
    body: "rm -i -- {{file}}",
    description: "Запросить подтверждение перед удалением указанного файла.",
    context: "Удаление обычно необратимо. Проверьте путь через ls и не заменяйте -i на -f без необходимости.",
    theme: "systems", complexity: "basic", risk: "intrusive", source: "https://www.gnu.org/software/coreutils/manual/html_node/rm-invocation.html"
  },
  {
    title: "Удалить пустой каталог",
    body: "rmdir -- {{directory}}",
    description: "Удалить каталог только если в нём нет содержимого.",
    context: "Это более безопасный вариант удаления каталога: при наличии файлов команда завершится с ошибкой.",
    theme: "systems", complexity: "basic", risk: "intrusive", source: "https://www.gnu.org/software/coreutils/manual/html_node/rmdir-invocation.html"
  },
  {
    title: "Рекурсивное удаление непустого каталога",
    body: "rm -r -i -- {{directory}}",
    description: "Удалить каталог со всем содержимым, запрашивая подтверждения по мере удаления.",
    context: "Опасная операция: сначала проверьте точный путь через pwd и ls. Не добавляйте -f и никогда не используйте непроверенную переменную в таком пути.",
    theme: "systems", complexity: "basic", risk: "intrusive", source: "https://www.gnu.org/software/coreutils/manual/html_node/rm-invocation.html"
  }
]

add_commands "powershell", [
  {
    title: "Текущий каталог",
    body: "Get-Location",
    description: "Показать текущее рабочее расположение PowerShell.",
    context: "Короткий аналог pwd работает благодаря стандартному псевдониму, но в скриптах предпочтительно полное имя Get-Location.",
    theme: "systems", complexity: "basic", risk: "passive", source: "https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.management/get-location"
  },
  {
    title: "Список содержимого каталога",
    body: "Get-ChildItem -Path {{path}}",
    description: "Показать файлы и подкаталоги в указанном расположении.",
    context: "Добавьте -Force для скрытых элементов или -Recurse для рекурсивного обхода, если это действительно нужно.",
    theme: "systems", complexity: "basic", risk: "passive", source: "https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.management/get-childitem"
  },
  {
    title: "Создать каталог",
    body: "New-Item -ItemType Directory -Path {{path}}",
    description: "Создать новый каталог и вернуть объект с его свойствами.",
    context: "При создании нескольких уровней PowerShell создаёт недостающие промежуточные каталоги автоматически.",
    theme: "systems", complexity: "basic", risk: "active", source: "https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.management/new-item"
  },
  {
    title: "Создать пустой файл",
    body: "New-Item -ItemType File -Path {{path}}",
    description: "Создать новый пустой файл по указанному пути.",
    context: "Если файл уже существует, New-Item без -Force обычно завершится с ошибкой, поэтому содержимое не будет молча удалено.",
    theme: "systems", complexity: "basic", risk: "active", source: "https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.management/new-item"
  },
  {
    title: "Создать текстовый файл с содержимым",
    body: "Set-Content -Path {{path}} -Value '{{content}}' -Encoding utf8",
    description: "Создать текстовый файл и записать в него строку в UTF-8.",
    context: "Set-Content заменяет содержимое существующего файла. Для добавления строки в конец используйте Add-Content.",
    theme: "systems", complexity: "basic", risk: "intrusive", source: "https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.management/set-content"
  },
  {
    title: "Проверить удаление без фактических изменений",
    body: "Remove-Item -Path {{path}} -Recurse -WhatIf",
    description: "Показать, какие элементы Remove-Item удалил бы рекурсивно, ничего не удаляя.",
    context: "Используйте -WhatIf перед реальным рекурсивным удалением. Это предварительный просмотр, а не гарантия отсутствия изменений при последующем запуске без него.",
    theme: "systems", complexity: "basic", risk: "passive", source: "https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.management/remove-item"
  },
  {
    title: "Удалить файл",
    body: "Remove-Item -Path {{path}}",
    description: "Удалить указанный файл без рекурсивного обхода.",
    context: "Сначала проверьте файл через Get-ChildItem. Для подтверждения добавьте -Confirm.",
    theme: "systems", complexity: "basic", risk: "intrusive", source: "https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.management/remove-item"
  },
  {
    title: "Удалить каталог с содержимым",
    body: "Remove-Item -Path {{path}} -Recurse -Confirm",
    description: "Удалить каталог и вложенные элементы после интерактивного подтверждения.",
    context: "Сначала выполните ту же команду с -WhatIf вместо -Confirm и проверьте список затрагиваемых элементов.",
    theme: "systems", complexity: "basic", risk: "intrusive", source: "https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.management/remove-item"
  }
]

add_commands "docker", [
  {
    title: "Список всех контейнеров",
    body: "docker container ls --all",
    description: "Показать работающие, остановленные и созданные, но ещё не запущенные контейнеры.",
    context: "Без --all отображаются только работающие контейнеры.",
    theme: "containers", complexity: "basic", risk: "passive", source: "https://docs.docker.com/reference/cli/docker/container/ls/"
  },
  {
    title: "Создать контейнер без запуска",
    body: "docker create --name {{name}} {{image}}",
    description: "Подготовить новый контейнер с заданным именем и образом, оставив его в состоянии Created.",
    context: "После создания проверьте конфигурацию через docker inspect и запустите контейнер через docker start.",
    theme: "containers", complexity: "basic", risk: "active", source: "https://docs.docker.com/reference/cli/docker/container/create/"
  },
  {
    title: "Запустить созданный или остановленный контейнер",
    body: "docker start {{container}}",
    description: "Запустить существующий контейнер без пересоздания его конфигурации.",
    context: "Добавьте -a, чтобы подключить stdout/stderr и наблюдать вывод в терминале.",
    theme: "containers", complexity: "basic", risk: "active", source: "https://docs.docker.com/reference/cli/docker/container/start/"
  },
  {
    title: "Остановить контейнер штатно",
    body: "docker stop --time 20 {{container}}",
    description: "Отправить сигнал завершения и подождать 20 секунд перед принудительной остановкой.",
    context: "Штатная остановка даёт приложению время завершить запросы и сохранить данные. Увеличьте таймаут для медленных служб.",
    theme: "containers", complexity: "basic", risk: "intrusive", source: "https://docs.docker.com/reference/cli/docker/container/stop/"
  },
  {
    title: "Удалить остановленный контейнер",
    body: "docker rm {{container}}",
    description: "Удалить контейнер, который не находится в работающем состоянии.",
    context: "Сначала выполните docker stop. Эта команда не удаляет образ и по умолчанию не удаляет именованные volumes.",
    theme: "containers", complexity: "basic", risk: "intrusive", source: "https://docs.docker.com/reference/cli/docker/container/rm/"
  },
  {
    title: "Создать и сразу удалить одноразовый контейнер после команды",
    body: "docker run --rm --name {{name}} {{image}} {{command}}",
    description: "Создать контейнер, выполнить указанную команду и автоматически удалить контейнер после её завершения.",
    context: "--rm удаляет контейнер, но не образ. Это удобно для одноразовых диагностических задач.",
    theme: "containers", complexity: "basic", risk: "active", source: "https://docs.docker.com/reference/cli/docker/container/run/"
  },
  {
    title: "Принудительно удалить работающий контейнер",
    body: "docker rm --force {{container}}",
    description: "Остановить и удалить работающий контейнер одной операцией.",
    context: "Используйте только если штатная остановка невозможна: принудительное завершение может привести к потере незавершённых операций.",
    theme: "containers", complexity: "basic", risk: "intrusive", source: "https://docs.docker.com/reference/cli/docker/container/rm/"
  }
]
