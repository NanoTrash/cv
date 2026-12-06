add_commands "nmap", [
  {
    title: "NSE с пользовательскими словарями и аргументами",
    body: "nmap -p 445 --script smb-brute --script-args=userdb={{users_file}},passdb={{passwords_file}},brute.threads=2 -oA {{output}} {{target}}",
    description: "Запустить SMB brute NSE с собственными словарями и ограничением потоков сценария.",
    context: "--script-args передаёт параметры конкретному NSE-сценарию, а -oA сохраняет доказательства. Применяйте только после согласования password audit и проверки политики блокировки.",
    theme: "credentials", complexity: "expert", risk: "intrusive", source: "https://nmap.org/book/man.html#man-nse"
  },
  {
    title: "Группа HTTP NSE с аргументами User-Agent и proxy",
    body: "nmap -p 80,443 --script 'http-vuln*' --script-args=http.useragent='{{user_agent}}',http.proxy='http://127.0.0.1:8080' -oX {{output}} {{target}}",
    description: "Запустить группу HTTP-сценариев уязвимостей с единым User-Agent, proxy и XML-результатом.",
    context: "Кавычки вокруг http-vuln* не дают shell раскрыть wildcard как локальные файлы. XML удобен для последующего анализа. Проверки могут быть активными и должны входить в область работ.",
    theme: "web", complexity: "expert", risk: "intrusive", source: "https://nmap.org/book/man.html#man-nse"
  },
  {
    title: "Контролируемое сканирование большого списка",
    body: "nmap -iL {{targets_file}} -Pn -sS -p {{ports}} --min-rate 500 --max-retries 2 --host-timeout 10m -oA {{output}}",
    description: "Ограничить скорость, повторы и время на хост при сканировании заранее согласованного списка целей.",
    context: "--min-rate задаёт нижнюю границу скорости, --max-retries уменьшает повторы, --host-timeout останавливает слишком долгие хосты. -Pn отключает host discovery, поэтому неактивные цели тоже будут проверяться; оцените итоговую нагрузку.",
    theme: "recon", complexity: "advanced", risk: "active", privilege: "root", source: "https://nmap.org/book/man.html#man-timing-performance"
  }
]

add_commands "nuclei", [
  {
    title: "DSL-фильтр шаблонов",
    body: "nuclei -l {{targets_file}} -tc \"contains(tags,'cve') && contains(tags,'ssrf')\" -jsonl -o {{output}}",
    description: "Выбрать только шаблоны, одновременно содержащие теги cve и ssrf, и сохранить JSONL.",
    context: "-tc принимает логическое выражение по полям шаблона: id, name, tags, severity, protocol и другим. Это точнее длинной комбинации include/exclude и позволяет повторять одинаковый профиль проверки.",
    theme: "web", complexity: "advanced", risk: "active", source: "https://docs.projectdiscovery.io/tools/nuclei/running"
  },
  {
    title: "Workflow с фильтрами и контролем нагрузки",
    body: "nuclei -l {{targets_file}} -w {{workflow_file}} -severity high,critical -rl 50 -c 10 -bs 10 -jsonl -o {{output}}",
    description: "Запустить workflow только с high/critical шаблонами, ограничив запросы, число шаблонов и хостов в параллельной обработке.",
    context: "-w задаёт workflow, -rl ограничивает общий request rate, -c — параллельные шаблоны, -bs — хосты на шаблон. Rate limit имеет приоритет над concurrency и помогает сделать проверку предсказуемой.",
    theme: "web", complexity: "expert", risk: "active", source: "https://docs.projectdiscovery.io/tools/nuclei/running"
  },
  {
    title: "Импорт Burp-запросов и пользовательские переменные",
    body: "nuclei -l {{burp_file}} -im burp -t {{templates_directory}} -V environment={{environment}} -jsonl -o {{output}}",
    description: "Использовать экспорт Burp как входные HTTP-запросы и передать переменную environment в выбранные шаблоны.",
    context: "-im burp включает разбор экспортированного Burp-файла, а -V передаёт custom vars в шаблоны. Проверьте Cookie и токены в импорте: входной файл и результаты могут содержать чувствительные данные.",
    theme: "web", complexity: "expert", risk: "active", source: "https://docs.projectdiscovery.io/tools/nuclei/running"
  },
  {
    title: "DAST с ограничением области и доказательствами",
    body: "nuclei -u {{url}} -dast -cs '{{scope_regex}}' -cos '{{out_of_scope_regex}}' -rl 25 -store-resp -srd {{evidence_directory}}",
    description: "Запустить fuzzing-шаблоны только в заданной URL-области, исключить выход за неё и сохранить HTTP request/response.",
    context: "-dast активирует DAST-шаблоны, -cs/-cos ограничивают область по регулярным выражениям. Сохранённые ответы усиливают доказательства, но могут содержать секреты; защитите evidence_directory.",
    theme: "web", complexity: "expert", risk: "intrusive", source: "https://docs.projectdiscovery.io/tools/nuclei/running"
  }
]

add_commands "ffuf", [
  {
    title: "Pitchfork с двумя словарями и двумя ключевыми словами",
    body: "ffuf -w {{parameters_file}}:PARAM -w {{values_file}}:VALUE -mode pitchfork -u '{{url}}?PARAM=VALUE' -mr 'VALUE' -of json -o {{output}}",
    description: "Подставлять пары из двух словарей по позициям и оставлять ответы, где отражается значение VALUE.",
    context: "PARAM и VALUE заменяются независимо, pitchfork идёт по элементам попарно, а не строит декартово произведение. -mr проверяет ответ регулярным выражением, -of json сохраняет структурированный результат.",
    theme: "web", complexity: "expert", risk: "active"
  },
  {
    title: "Clusterbomb для POST-формы",
    body: "ffuf -w {{users_file}}:USER -w {{passwords_file}}:PASS -mode clusterbomb -u {{url}} -X POST -d 'username=USER&password=PASS' -fc 401 -t 5 -rate 20 -of json -o {{output}}",
    description: "Проверить комбинации USER и PASS в POST-форме с небольшой параллельностью и ограниченной частотой.",
    context: "clusterbomb перебирает все сочетания двух словарей, поэтому число запросов растёт как их произведение. Используйте только для согласованного аудита и заранее рассчитайте объём и блокировки.",
    theme: "credentials", complexity: "expert", risk: "intrusive"
  },
  {
    title: "Сырый HTTP-запрос и replay через proxy",
    body: "ffuf -request {{request_file}} -request-proto https -replay-proxy http://127.0.0.1:8080 -mc all -of json -o {{output}}",
    description: "Взять структуру запроса из файла, отправлять результаты в анализирующий proxy и сохранить совпадения JSON.",
    context: "Слово FUZZ размещается в нужной части request_file. replay-proxy повторно отправляет только совпавшие результаты, что упрощает ручную проверку. -mc all отключает стандартное ограничение по статусам, поэтому добавьте собственные фильтры при большом шуме.",
    theme: "web", complexity: "advanced", risk: "active"
  }
]

add_commands "nxc", [
  {
    title: "Модуль NetExec с параметрами",
    body: "nxc smb {{target}} -u {{username}} -p '{{password}}' -M {{module}} -o KEY=value",
    description: "Запустить выбранный модуль NetExec после аутентификации и передать ему дополнительные параметры.",
    context: "-M выбирает модуль, -o передаёт KEY=value. Сначала изучите документацию модуля и его необязательные/обязательные параметры: модули могут менять состояние системы или запускать код.",
    theme: "ad", complexity: "advanced", risk: "intrusive"
  },
  {
    title: "Сбор BloodHound через NetExec",
    body: "nxc ldap {{target}} -u {{username}} -p '{{password}}' --bloodhound -c All --dns-server {{dns_server}}",
    description: "Собрать данные домена для BloodHound через NetExec с явным DNS-сервером.",
    context: "Конструкция объединяет LDAP-аутентификацию, набор All и настройку DNS. Это сокращает переключение между инструментами, но объём сбора и число запросов остаются значительными.",
    theme: "ad", complexity: "advanced", risk: "active"
  },
  {
    title: "Команда только на хостах с доступом администратора",
    body: "nxc smb {{target}} -u {{username}} -p '{{password}}' -x '{{command}}' --exec-method smbexec",
    description: "Выполнить заданную команду через smbexec там, где NetExec подтвердил административный доступ.",
    context: "-x передаёт команду, --exec-method выбирает способ выполнения. Используйте только для авторизованной проверки и записывайте, на каких хостах команда была запущена.",
    theme: "exploitation", complexity: "expert", risk: "intrusive", privilege: "root"
  }
]

add_commands "impacket", [
  {
    title: "Kerberoasting сразу в формат Hashcat",
    body: "GetUserSPNs.py '{{domain}}/{{username}}:{{password}}' -dc-ip {{dc_ip}} -request -format hashcat -outputfile {{output}}",
    description: "Запросить билеты SPN и записать их в формате, пригодном для последующего аудита Hashcat.",
    context: "-format hashcat выбирает представление хешей, -outputfile сохраняет их в отдельный файл. Ограничьте доступ к файлу и области SPN: результат содержит материал для offline password audit.",
    theme: "credentials", complexity: "advanced", risk: "intrusive"
  },
  {
    title: "DCSync только выбранного пользователя с NT-хешем",
    body: "secretsdump.py -hashes ':{{nt_hash}}' '{{domain}}/{{username}}@{{target}}' -just-dc-user {{target_user}}",
    description: "Проверить право репликации данных только одной учётной записи без полного вывода базы домена.",
    context: "-just-dc-user сужает операцию до target_user, -hashes использует pass-the-hash. Требуются повышенные права; это чувствительная операция репликации, которую нужно отдельно согласовать и задокументировать.",
    theme: "privileges", complexity: "expert", risk: "intrusive", privilege: "root"
  }
]

add_commands "bash", [
  {
    title: "Сравнение отсортированных результатов без временных файлов",
    body: "diff -u <(sort {{old_file}}) <(sort {{new_file}})",
    description: "Сравнить отсортированные версии двух файлов через process substitution, не создавая промежуточные файлы.",
    context: "<(...) предоставляет результат команды как файловый дескриптор. Конструкция удобна для сравнения двух выгрузок хостов или доменов. diff возвращает 1 при найденных различиях — это ожидаемый код, а не ошибка выполнения.",
    theme: "reporting", complexity: "advanced", risk: "passive", source: "https://www.gnu.org/software/bash/manual/bash.html#Process-Substitution"
  },
  {
    title: "Безопасный цикл сканирования с отдельными результатами",
    body: "mkdir -p results\nwhile IFS= read -r target; do\n  [[ -z \"$target\" || \"$target\" == \\#* ]] && continue\n  name=$(printf '%s' \"$target\" | tr -c 'A-Za-z0-9._-' '_')\n  nmap -sV -oA \"results/$name\" \"$target\"\ndone < {{targets_file}}",
    description: "Прочитать цели построчно, пропустить пустые строки и комментарии, нормализовать имя результата и сохранить каждый запуск отдельно.",
    context: "IFS= и read -r сохраняют пробелы и слеши, двойные кавычки предотвращают word splitting. Имя файла проходит whitelist через tr, а сама цель не выполняется как код. Это безопаснее eval и небезопасной подстановки в shell.",
    theme: "reporting", complexity: "expert", risk: "active", source: "https://www.gnu.org/software/bash/manual/bash.html#Looping-Constructs"
  },
  {
    title: "Функция с локальными переменными и проверкой аргумента",
    body: "scan_host() {\n  local target=${1:?Usage: scan_host target}\n  local output=${2:-scan}\n  mkdir -p \"$output\"\n  nmap -sV -oA \"$output/$target\" -- \"$target\"\n}\nscan_host {{target}} {{output_directory}}",
    description: "Оформить повторяемый запуск как функцию с обязательным первым аргументом, локальными переменными и выбираемым каталогом.",
    context: "${1:?...} останавливает функцию без обязательной цели, ${2:-scan} задаёт значение по умолчанию. local ограничивает область переменных. Для имён с разделителями дополнительно нормализуйте имя файла.",
    theme: "systems", complexity: "expert", risk: "active", source: "https://www.gnu.org/software/bash/manual/bash.html#Shell-Functions"
  }
]

add_commands "powershell", [
  {
    title: "Фильтр событий входа и экспорт доказательств",
    body: "Get-WinEvent -FilterHashtable @{LogName='Security'; Id=4625; StartTime=(Get-Date).AddHours(-1)} | Select-Object TimeCreated,Message | Export-Csv -Path {{output}} -NoTypeInformation -Encoding utf8",
    description: "Выбрать неуспешные входы за последний час на стороне журнала Windows и экспортировать время и сообщение в CSV.",
    context: "FilterHashtable выполняет отбор до передачи объектов в конвейер, что эффективнее обработки всего журнала через Where-Object. Event ID 4625 соответствует failed logon. Доступ к Security обычно требует повышенных прав.",
    theme: "reporting", complexity: "advanced", risk: "passive", privilege: "root", source: "https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.diagnostics/get-winevent"
  },
  {
    title: "Структурированный API-запрос с заголовком и сохранением JSON",
    body: "$headers = @{ Authorization = 'Bearer {{token}}' }\n$response = Invoke-RestMethod -Uri {{url}} -Headers $headers -Method Get\n$response | ConvertTo-Json -Depth 10 | Set-Content -Path {{output}} -Encoding utf8",
    description: "Передать Bearer-токен, получить объект из API и сериализовать его с вложенностью до десяти уровней.",
    context: "Invoke-RestMethod преобразует JSON в объекты, ConvertTo-Json сохраняет структуру. Не записывайте реальный токен в общий скрипт или журнал; используйте защищённое хранилище и ограничьте доступ к результату.",
    theme: "reporting", complexity: "advanced", risk: "active", source: "https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.utility/invoke-restmethod"
  },
  {
    title: "Параллельная проверка TCP-портов в PowerShell 7",
    body: "Get-Content {{targets_file}} | ForEach-Object -Parallel {\n  $result = Test-NetConnection -ComputerName $_ -Port {{port}} -WarningAction SilentlyContinue\n  [PSCustomObject]@{ Host = $_; Port = {{port}}; Open = $result.TcpTestSucceeded }\n} -ThrottleLimit 5 | Export-Csv -Path {{output}} -NoTypeInformation",
    description: "Проверить один TCP-порт на списке хостов максимум в пять параллельных задач и сохранить таблицу.",
    context: "ForEach-Object -Parallel требует PowerShell 7+, ThrottleLimit ограничивает нагрузку. Каждая строка файла доступна как $_, а результат превращается в единый объект с понятными полями.",
    theme: "recon", complexity: "expert", risk: "active", source: "https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/foreach-object"
  }
]

add_commands "docker", [
  {
    title: "Контейнер с уменьшенными привилегиями и ресурсами",
    body: "docker run --rm -it --read-only --cap-drop ALL --security-opt no-new-privileges --pids-limit 100 --memory 512m --tmpfs /tmp:rw,noexec,nosuid {{image}}",
    description: "Запустить одноразовый контейнер с read-only rootfs, без Linux capabilities, с запретом новых привилегий и лимитами памяти и PID.",
    context: "--tmpfs выделяет отдельную временную область для /tmp, поскольку корневая ФС доступна только для чтения. Образ должен уметь работать без записи в другие каталоги; при необходимости добавляйте только явно нужные tmpfs или read-only volumes.",
    theme: "containers", complexity: "expert", risk: "active", source: "https://docs.docker.com/reference/cli/docker/container/run/"
  },
  {
    title: "Compose с профилем, env-файлом и пересборкой",
    body: "docker compose --env-file {{env_file}} -f {{compose_file}} --profile {{profile}} up -d --build",
    description: "Запустить только сервисы выбранного Compose-профиля с явными переменными окружения и повторной сборкой.",
    context: "--profile включает необязательные группы сервисов, --env-file задаёт переменные подстановки, --build пересобирает образы. Не используйте общий env-файл с секретами в Git и проверяйте итог через docker compose config.",
    theme: "containers", complexity: "advanced", risk: "active", source: "https://docs.docker.com/reference/cli/docker/compose/up/"
  },
  {
    title: "Сборка с BuildKit secret вместо копирования секрета в образ",
    body: "docker build --secret id={{secret_id}},src={{secret_file}} -t {{image}} .",
    description: "Предоставить секрет только во время сборки через BuildKit, не сохраняя его как обычный build argument в истории образа.",
    context: "Dockerfile должен использовать RUN --mount=type=secret,id=... для доступа к секрету. Проверяйте, чтобы команды сборки не копировали содержимое секрета в слой или журнал.",
    theme: "containers", complexity: "expert", risk: "active", source: "https://docs.docker.com/reference/cli/docker/buildx/build/"
  }
]
