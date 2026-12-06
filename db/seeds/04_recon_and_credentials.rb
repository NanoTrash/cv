seed_tool(
  slug: "subfinder", name: "Subfinder", category: "Разведка", position: 16,
  documentation_url: "https://docs.projectdiscovery.io/tools/subfinder/overview",
  description: "Пассивное обнаружение поддоменов через открытые источники и API.",
  commands: [
    { title: "Поддомены одного домена", body: "subfinder -d {{domain}} -silent -o {{output}}", description: "Собрать поддомены из пассивных источников и сохранить список.", theme: "recon", risk: "passive" },
    { title: "Обработка списка доменов", body: "subfinder -dL {{domains_file}} -silent -o {{output}}", description: "Выполнить пассивный поиск для списка корневых доменов.", theme: "recon", risk: "passive" },
    { title: "JSONL-результат", body: "subfinder -d {{domain}} -jsonl -o {{output}}", description: "Сохранить структурированные записи для автоматической обработки.", theme: "reporting", risk: "passive" }
  ]
)

seed_tool(
  slug: "amass", name: "OWASP Amass", category: "Разведка", position: 17,
  documentation_url: "https://github.com/owasp-amass/amass",
  description: "Исследование внешнего периметра, DNS и связей инфраструктуры.",
  commands: [
    { title: "Пассивный DNS-enum", body: "amass enum -passive -d {{domain}} -o {{output}}", description: "Собрать имена без активного взаимодействия с целевой инфраструктурой.", theme: "recon", risk: "passive" },
    { title: "Активный DNS-enum", body: "amass enum -active -d {{domain}} -o {{output}}", description: "Дополнить пассивные источники активными DNS-запросами и проверками.", theme: "recon" },
    { title: "Whois-разведка", body: "amass intel -whois -d {{domain}}", description: "Найти связанные домены и сетевые сведения через открытые регистрационные данные.", theme: "recon", risk: "passive" }
  ]
)

seed_tool(
  slug: "httpx", name: "httpx", category: "Разведка", position: 18,
  documentation_url: "https://docs.projectdiscovery.io/tools/httpx/overview",
  description: "Проверка HTTP-сервисов, технологий, заголовков и метаданных списка целей.",
  commands: [
    { title: "Профиль HTTP-сервисов", body: "httpx -l {{targets_file}} -title -tech-detect -status-code -o {{output}}", description: "Определить доступные HTTP-сервисы, заголовки страниц и технологии.", theme: "recon" },
    { title: "JSONL для обработки", body: "httpx -l {{targets_file}} -json -o {{output}}", description: "Сохранить подробные структурированные сведения по каждой цели.", theme: "reporting" },
    { title: "Следовать перенаправлениям", body: "httpx -u {{url}} -follow-redirects -title -status-code", description: "Проверить конечную HTTP-точку после цепочки перенаправлений.", theme: "web" }
  ]
)

seed_tool(
  slug: "rustscan", name: "RustScan", category: "Разведка", position: 19,
  documentation_url: "https://rustscan.github.io/RustScan/",
  description: "Быстрое обнаружение открытых портов с передачей результатов в Nmap.",
  commands: [
    { title: "Быстрое сканирование хоста", body: "rustscan -a {{target}} --ulimit 5000", description: "Найти открытые порты с увеличенным лимитом одновременно открытых файлов.", theme: "recon" },
    { title: "RustScan с версиями Nmap", body: "rustscan -a {{target}} -p {{ports}} -- -sV", description: "Передать выбранные порты в Nmap для определения версий служб.", theme: "recon", source: "https://rustscan.github.io/RustScan/docs/usage" },
    { title: "Полный диапазон и сохранение", body: "rustscan -a {{target}} -r 1-65535 -- -sV -oA {{output}}", description: "Проверить весь TCP-диапазон и сохранить результаты Nmap.", theme: "recon" }
  ]
)

seed_tool(
  slug: "gobuster", name: "Gobuster", category: "Веб-анализ", position: 20,
  documentation_url: "https://github.com/OJ/gobuster",
  description: "Поиск веб-содержимого, DNS-имён и виртуальных хостов по словарям.",
  commands: [
    { title: "Поиск каталогов и файлов", body: "gobuster dir -u {{url}} -w {{wordlist}} -o {{output}}", description: "Выполнить словарный поиск HTTP-ресурсов и сохранить результат.", theme: "web" },
    { title: "Поиск поддоменов", body: "gobuster dns -d {{domain}} -w {{wordlist}} -o {{output}}", description: "Проверить DNS-имена из словаря для указанного домена.", theme: "recon" },
    { title: "Поиск виртуальных хостов", body: "gobuster vhost -u {{url}} -w {{wordlist}} --append-domain -o {{output}}", description: "Проверить имена виртуальных хостов с добавлением домена к элементам словаря.", theme: "web" }
  ]
)

seed_tool(
  slug: "hydra", name: "THC-Hydra", category: "Пароли", position: 21,
  documentation_url: "https://github.com/vanhauser-thc/thc-hydra",
  description: "Аудит стойкости учётных данных сетевых служб с контролем скорости и числа потоков.",
  commands: [
    { title: "Проверка SSH по спискам", body: "hydra -L {{users_file}} -P {{passwords_file}} -t 4 {{target}} ssh", description: "Проверить пары учётных данных SSH с ограничением до четырёх задач.", theme: "credentials", risk: "intrusive" },
    { title: "Проверка HTTP-формы", body: "hydra -L {{users_file}} -P {{passwords_file}} -t 4 {{target}} http-post-form '/login:username=^USER^&password=^PASS^:F=Invalid credentials'", description: "Проверить форму входа с явным признаком неуспешной аутентификации.", theme: "credentials", risk: "intrusive", context: "Согласуйте password spraying/bruteforce и исключите блокировку рабочих учётных записей." },
    { title: "Один пользователь и список паролей", body: "hydra -l {{username}} -P {{passwords_file}} -t 2 {{target}} ssh", description: "Проверить пароли одной учётной записи с минимальной параллельностью.", theme: "credentials", risk: "intrusive" }
  ]
)

seed_tool(
  slug: "john", name: "John the Ripper", category: "Пароли", position: 22,
  documentation_url: "https://www.openwall.com/john/doc/",
  description: "Аудит хешированных паролей с правилами, словарями и автоматическим определением форматов.",
  commands: [
    { title: "Словарная проверка хешей", body: "john --wordlist={{wordlist}} {{hashes_file}}", description: "Проверить хеши с использованием указанного словаря.", theme: "credentials", risk: "passive" },
    { title: "NT-хеши с правилами", body: "john --format=NT --wordlist={{wordlist}} --rules {{hashes_file}}", description: "Применить правила мутации словаря к NT-хешам.", theme: "credentials", risk: "passive" },
    { title: "Показать восстановленные пароли", body: "john --show {{hashes_file}}", description: "Показать результаты из локального pot-файла без повторного взлома.", theme: "reporting", risk: "passive" }
  ]
)

seed_tool(
  slug: "hashcat", name: "Hashcat", category: "Пароли", position: 23,
  documentation_url: "https://hashcat.net/wiki/",
  description: "Высокопроизводительный аудит хешей с CPU/GPU и различными режимами атак.",
  commands: [
    { title: "NT-хеши по словарю", body: "hashcat -m 1000 -a 0 {{hashes_file}} {{wordlist}}", description: "Выполнить dictionary attack для NT-хешей (режим 1000).", theme: "credentials", risk: "passive", source: "https://hashcat.net/wiki/doku.php?id=hashcat" },
    { title: "NT-хеши с правилами", body: "hashcat -m 1000 -a 0 {{hashes_file}} {{wordlist}} -r {{rules_file}}", description: "Применить файл правил к словарной проверке NT-хешей.", theme: "credentials", risk: "passive" },
    { title: "Показать результаты", body: "hashcat -m 1000 {{hashes_file}} --show", description: "Вывести восстановленные значения из локального potfile.", theme: "reporting", risk: "passive" },
    { title: "Справочные примеры хешей", body: "hashcat --example-hashes", description: "Показать номера режимов и примеры поддерживаемых хешей.", theme: "credentials", risk: "passive", source: "https://hashcat.net/wiki/doku.php?id=example_hashes" }
  ]
)
