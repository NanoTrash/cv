seed_tool(
  slug: "wireshark", name: "Wireshark (tshark)", category: "DFIR", position: 41,
  documentation_url: "https://www.wireshark.org/docs/man-pages/tshark.html",
  description: "Захват и анализ сетевого трафика, display filters, статистика и извлечение объектов для расследований.",
  commands: [
    { title: "Список интерфейсов захвата", body: "tshark -D", description: "Показать доступные сетевые интерфейсы и их номера.", context: "Сначала выберите правильный интерфейс, чтобы не захватывать посторонний трафик.", theme: "dfir", complexity: "basic", risk: "passive" },
    { title: "Ограниченный захват трафика одного хоста", body: "sudo tshark -i {{interface}} -f 'host {{host}}' -w {{capture}}", description: "Захватывать только пакеты указанного хоста в pcap-файл.", context: "Capture filter ограничивает объём ещё при записи. Файл может содержать учётные данные и содержимое сессий; защитите его как чувствительное доказательство.", theme: "dfir", complexity: "advanced", risk: "intrusive", privilege: "root" },
    { title: "Фильтр существующего pcap", body: "tshark -r {{capture}} -Y '{{display_filter}}'", description: "Прочитать pcap и показать только пакеты, соответствующие display filter.", context: "Например, dns или http.request или ip.addr==192.0.2.10. Display filter не меняет исходный файл.", theme: "dfir", complexity: "basic", risk: "passive" },
    { title: "Экспорт полей пакетов в CSV", body: "tshark -r {{capture}} -T fields -e frame.time -e ip.src -e ip.dst -e _ws.col.protocol -E header=y -E separator=, -E quote=d > {{output}}", description: "Преобразовать выбранные поля в CSV с заголовками и корректным quoting.", context: "Список -e определяет столбцы. Такой CSV удобен для временной шкалы и последующего анализа.", theme: "dfir", complexity: "advanced", risk: "passive" },
    { title: "IP-разговоры и объёмы", body: "tshark -r {{capture}} -q -z conv,ip", description: "Показать статистику разговоров между IP-адресами, число пакетов и байт.", context: "Помогает быстро выделить основные пары взаимодействия до детального чтения пакетов.", theme: "dfir", complexity: "advanced", risk: "passive" },
    { title: "Следовать TCP-потоку", body: "tshark -r {{capture}} -q -z follow,tcp,ascii,{{stream}}", description: "Восстановить содержимое выбранного TCP stream в ASCII.", context: "Содержимое может включать токены и персональные данные. Используйте только в пределах разрешённого расследования.", theme: "dfir", complexity: "expert", risk: "passive" },
    { title: "Извлечь HTTP-объекты из pcap", body: "tshark -r {{capture}} --export-objects http,{{directory}}", description: "Сохранить восстановленные HTTP-объекты в отдельный каталог.", context: "Извлечённые объекты могут быть вредоносными. Не открывайте и не выполняйте их на рабочей системе; анализируйте в изолированной среде.", theme: "dfir", complexity: "expert", risk: "active" }
  ]
)

seed_tool(
  slug: "volatility", name: "Volatility 3", category: "DFIR", position: 42,
  documentation_url: "https://volatility3.readthedocs.io/en/latest/",
  description: "Анализ образов памяти Windows, Linux и macOS через официальные плагины Volatility 3.",
  commands: [
    { title: "Определить профиль Windows-образа", body: "vol -f {{memory_image}} windows.info", description: "Получить сведения о Windows, ядре и времени из образа памяти.", context: "Начинайте с windows.info: оно помогает подтвердить читаемость образа и выбрать дальнейшие плагины.", theme: "dfir", complexity: "basic", risk: "passive" },
    { title: "Список процессов", body: "vol -f {{memory_image}} windows.pslist", description: "Показать процессы, PID, PPID и время создания.", context: "pslist видит активные процессы по списку; для поиска отсоединённых процессов дополнительно используйте windows.psscan.", theme: "dfir", complexity: "basic", risk: "passive" },
    { title: "Командные строки процессов", body: "vol -f {{memory_image}} windows.cmdline", description: "Извлечь аргументы запуска процессов из образа.", context: "Командные строки могут содержать пароли и токены; ограничьте доступ к результату.", theme: "dfir", complexity: "advanced", risk: "passive" },
    { title: "Сетевые соединения Windows", body: "vol -f {{memory_image}} windows.netscan", description: "Найти TCP/UDP endpoint и связанные PID в образе памяти.", context: "Сопоставьте PID с pslist и cmdline, а время соединений — с временной шкалой инцидента.", theme: "dfir", complexity: "advanced", risk: "passive" },
    { title: "Поиск файловых объектов", body: "vol -f {{memory_image}} windows.filescan", description: "Перечислить файловые объекты, сохранённые в памяти.", context: "filescan может формировать большой вывод; сохраняйте его в файл и фильтруйте по расширению или имени.", theme: "dfir", complexity: "advanced", risk: "passive" },
    { title: "Извлечь файлы выбранного процесса", body: "vol -f {{memory_image}} -o {{output_directory}} windows.dumpfiles --pid {{pid}}", description: "Сохранить связанные с PID файловые объекты в отдельный каталог.", context: "Извлечённые файлы могут быть вредоносными. Не запускайте их и используйте изолированный каталог анализа.", theme: "dfir", complexity: "expert", risk: "active" }
  ]
)

seed_tool(
  slug: "yara", name: "YARA", category: "DFIR", position: 43,
  documentation_url: "https://yara.readthedocs.io/en/latest/commandline.html",
  description: "Поиск по правилам в файлах и каталогах, компиляция правил и вывод совпавших строк для анализа.",
  commands: [
    { title: "Проверить файл одним набором правил", body: "yara {{rules_file}} {{path}}", description: "Показать правила, совпавшие с содержимым выбранного файла или каталога.", context: "Сначала проверьте правила: они определяют логику поиска и могут давать ложные срабатывания.", theme: "dfir", complexity: "basic", risk: "passive" },
    { title: "Рекурсивный поиск по каталогу правил", body: "yara -r {{rules_directory}} {{path}}", description: "Загрузить правила из каталога и рекурсивно проверить целевой путь.", context: "Рекурсия относится к целевому пути. Убедитесь, что в каталоге правил нет непроверенных файлов.", theme: "dfir", complexity: "advanced", risk: "passive" },
    { title: "Показать строки, метаданные и namespace", body: "yara -s -m -n {{rules_file}} {{path}}", description: "Вывести не только имена правил, но и совпавшие строки, метаданные и namespace.", context: "Строки могут содержать чувствительные данные. Для бинарных файлов вывод ограничивайте и сохраняйте безопасно.", theme: "dfir", complexity: "advanced", risk: "passive" },
    { title: "Ограничить время проверки одного файла", body: "yara --timeout {{seconds}} {{rules_file}} {{path}}", description: "Остановить обработку файла после заданного числа секунд.", context: "Timeout предотвращает чрезмерно долгий анализ, но неполная проверка не означает отсутствие совпадений.", theme: "dfir", complexity: "advanced", risk: "passive" },
    { title: "Скомпилировать правила", body: "yarac {{rules_file}} {{compiled_output}}", description: "Проверить и скомпилировать правила в бинарный файл для повторного использования.", context: "Ошибки синтаксиса проявляются на этапе компиляции. Скомпилированный файл по-прежнему требует доверия к исходным правилам.", theme: "dfir", complexity: "advanced", risk: "active", source: "https://yara.readthedocs.io/en/latest/gettingstarted.html" },
    { title: "Использовать скомпилированные правила", body: "yara -C {{compiled_rules}} {{path}}", description: "Загрузить уже скомпилированный набор правил вместо исходного текста.", context: "Используйте только собственный или проверенный compiled-файл; его происхождение должно быть известно.", theme: "dfir", complexity: "advanced", risk: "passive" }
  ]
)

seed_tool(
  slug: "trivy", name: "Trivy", category: "AppSec", position: 44,
  documentation_url: "https://trivy.dev/latest/docs/",
  description: "Проверка контейнерных образов, файловых систем и IaC на уязвимости, секреты и неправильные конфигурации.",
  commands: [
    { title: "Проверить образ на high/critical", body: "trivy image --severity HIGH,CRITICAL {{image}}", description: "Показать только уязвимости высокой и критической степени в контейнерном образе.", context: "Первый запуск может скачать базу уязвимостей. Оценивайте не только severity, но и наличие исправления и фактическую используемость пакета.", theme: "appsec", complexity: "basic", risk: "active" },
    { title: "Комплексная проверка проекта", body: "trivy fs --scanners vuln,secret,misconfig {{directory}}", description: "Проверить зависимости, секреты и конфигурации локального каталога.", context: "Вывод может содержать фрагменты секретов. Не публикуйте полный отчёт без ревью и ограничьте доступ к нему.", theme: "appsec", complexity: "advanced", risk: "active" },
    { title: "Проверить Terraform/Kubernetes конфигурацию", body: "trivy config --severity HIGH,CRITICAL {{directory}}", description: "Запустить проверки неправильных конфигураций инфраструктуры как кода.", context: "Сопоставляйте находки с фактическим окружением: не каждая небезопасная настройка одинаково рискованна во всех средах.", theme: "appsec", complexity: "advanced", risk: "active" },
    { title: "Создать CycloneDX SBOM образа", body: "trivy image --format cyclonedx --output {{output}} {{image}}", description: "Сохранить список компонентов образа в формате CycloneDX.", context: "SBOM пригоден для последующего контроля зависимостей и повторного сканирования при появлении новых CVE.", theme: "appsec", complexity: "advanced", risk: "active" },
    { title: "Список всех пакетов образа", body: "trivy image --list-all-pkgs {{image}}", description: "Показать пакеты независимо от наличия известных уязвимостей.", context: "Это помогает оценить состав базового образа и найти лишние компоненты для уменьшения поверхности атаки.", theme: "appsec", complexity: "advanced", risk: "active" },
    { title: "JSON-отчёт и контроль CI по критическим находкам", body: "trivy image --severity HIGH,CRITICAL --format json --output {{output}} --exit-code 1 {{image}}", description: "Сохранить JSON и вернуть код 1 при находках заданной степени для остановки CI.", context: "Сначала изучите существующие находки и настройте исключения по срокам, иначе pipeline может быть заблокирован уже известными проблемами.", theme: "appsec", complexity: "expert", risk: "active" }
  ]
)

seed_tool(
  slug: "semgrep", name: "Semgrep", category: "AppSec", position: 45,
  documentation_url: "https://semgrep.dev/docs/",
  description: "Статический анализ исходного кода по правилам с локальным выполнением и машинно-читаемыми отчётами.",
  commands: [
    { title: "Базовый анализ проекта", body: "semgrep scan --config auto {{directory}}", description: "Подобрать правила по языкам проекта и выполнить локальный SAST-анализ.", context: "auto обращается к Semgrep Registry за правилами. Изучите настройки метрик и сетевые требования вашей организации перед запуском.", theme: "appsec", complexity: "basic", risk: "active" },
    { title: "Правила OWASP Top 10", body: "semgrep scan --config p/owasp-top-ten {{directory}}", description: "Проверить код набором правил OWASP Top 10 из Semgrep Registry.", context: "SAST требует ручной проверки контекста: совпадение правила ещё не является доказанной уязвимостью.", theme: "appsec", complexity: "advanced", risk: "active" },
    { title: "JSON-отчёт для обработки", body: "semgrep scan --config {{rules}} --json --output {{output}} {{directory}}", description: "Сохранить структурированные находки в JSON.", context: "Отчёт может содержать фрагменты исходного кода. Передавайте его по защищённому каналу.", theme: "appsec", complexity: "advanced", risk: "active" },
    { title: "Исключить зависимости и тестовые fixtures", body: "semgrep scan --config {{rules}} --exclude vendor --exclude node_modules --exclude test/fixtures {{directory}}", description: "Убрать сторонние и тестовые каталоги из области статического анализа.", context: "Исключения уменьшают шум, но не скрывайте production-код. Проверяйте список исключений в каждом проекте.", theme: "appsec", complexity: "advanced", risk: "active" },
    { title: "Проверить локальные правила", body: "semgrep --validate --config {{rules_file}}", description: "Проверить синтаксис и корректность собственных правил без сканирования проекта.", context: "Выполняйте перед добавлением правил в репозиторий или CI.", theme: "appsec", complexity: "advanced", risk: "passive" },
    { title: "Показать только новые находки относительно коммита", body: "semgrep scan --baseline-commit {{commit}} --config {{rules}} {{directory}}", description: "Сравнить текущее состояние с baseline и сосредоточиться на новых находках.", context: "Baseline не устраняет старые проблемы; ведите отдельный план их разбора и исправления.", theme: "appsec", complexity: "expert", risk: "active" }
  ]
)

seed_tool(
  slug: "gitleaks", name: "Gitleaks", category: "AppSec", position: 46,
  documentation_url: "https://github.com/gitleaks/gitleaks",
  description: "Поиск секретов в каталогах и истории Git с JSON/SARIF-отчётами, baseline и redaction.",
  commands: [
    { title: "Проверить каталог без Git", body: "gitleaks dir {{directory}} --report-format json --report-path {{output}}", description: "Проверить содержимое каталога как обычные файлы и сохранить JSON-отчёт.", context: "Отчёт может показывать найденные секреты. Ограничьте ему доступ и после ревью удаляйте чувствительные копии безопасно.", theme: "appsec", complexity: "basic", risk: "passive" },
    { title: "Проверить всю историю Git", body: "gitleaks git --log-opts='--all' --report-format json --report-path {{output}} {{repository}}", description: "Просканировать все доступные ветки и историю выбранного репозитория.", context: "Удаление секрета из последнего коммита не очищает историю. При находке требуется ротация секрета и отдельная стратегия очистки.", theme: "appsec", complexity: "advanced", risk: "passive" },
    { title: "Проверить только новые коммиты", body: "gitleaks git --log-opts='{{base}}..HEAD' --report-format json --report-path {{output}} {{repository}}", description: "Ограничить поиск коммитами после базовой ссылки.", context: "Перед CI проверьте, что base доступен и checkout не является слишком shallow для выбранного диапазона.", theme: "appsec", complexity: "advanced", risk: "passive" },
    { title: "Скрыть секреты в отчёте", body: "gitleaks dir {{directory}} --redact=90 --report-format json --report-path {{output}}", description: "Скрыть 90% найденного значения, оставив минимальный контекст для идентификации.", context: "Redaction уменьшает риск утечки из отчёта, но путь, правило и оставшийся фрагмент всё равно могут быть чувствительными.", theme: "appsec", complexity: "advanced", risk: "passive" },
    { title: "Использовать baseline известных находок", body: "gitleaks dir {{directory}} --baseline-path {{baseline_file}} --report-format json --report-path {{output}}", description: "Скрыть записанные в baseline известные находки и сосредоточиться на новых.", context: "Baseline не является исправлением. Секреты из него должны быть отозваны или иметь документированный срок обработки.", theme: "appsec", complexity: "expert", risk: "passive" },
    { title: "SARIF-отчёт для системы анализа кода", body: "gitleaks git --log-opts='{{base}}..HEAD' --report-format sarif --report-path {{output}} {{repository}}", description: "Сохранить новые находки в SARIF для загрузки в совместимую платформу.", context: "SARIF-файл содержит сведения о местоположении и типе секретов; применяйте к нему те же ограничения доступа, что к коду.", theme: "appsec", complexity: "advanced", risk: "passive" }
  ]
)
