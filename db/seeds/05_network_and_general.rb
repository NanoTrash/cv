seed_tool(
  slug: "impacket", name: "Impacket", category: "Active Directory", position: 24,
  documentation_url: "https://github.com/fortra/impacket",
  description: "Набор Python-инструментов для SMB, MSRPC, Kerberos и других сетевых протоколов Windows.",
  commands: [
    { title: "Kerberoasting", body: "GetUserSPNs.py '{{domain}}/{{username}}:{{password}}' -dc-ip {{dc_ip}} -request", description: "Запросить билеты служб для SPN и сохранить полученные хеши для аудита.", theme: "credentials", risk: "intrusive" },
    { title: "Поиск AS-REP Roastable", body: "GetNPUsers.py '{{domain}}/' -no-pass -usersfile {{users_file}} -dc-ip {{dc_ip}}", description: "Проверить учётные записи без обязательного Kerberos pre-authentication.", theme: "ad" },
    { title: "Аудит локальных секретов", body: "secretsdump.py '{{domain}}/{{username}}:{{password}}@{{target}}'", description: "Проверить доступ к SAM/LSA и другим секретам при наличии административных прав.", theme: "privileges", risk: "intrusive", privilege: "root" },
    { title: "Выполнение через WMI", body: "wmiexec.py '{{domain}}/{{username}}:{{password}}@{{target}}'", description: "Получить полуинтерактивный shell через WMI в авторизованной среде.", theme: "exploitation", risk: "intrusive", privilege: "root" },
    { title: "Временный SMB-ресурс", body: "smbserver.py -smb2support {{share_name}} {{local_directory}}", description: "Опубликовать локальный каталог по SMB2 для контролируемой передачи файлов.", theme: "tunneling", risk: "intrusive" }
  ]
)

seed_tool(
  slug: "smbclient", name: "SMBClient", category: "Active Directory", position: 25,
  documentation_url: "https://www.samba.org/samba/docs/current/man-html/smbclient.1.html",
  description: "Клиент Samba для просмотра и проверки доступа к SMB/CIFS-ресурсам.",
  commands: [
    { title: "Анонимный список ресурсов", body: "smbclient -L //{{target}} -N", description: "Проверить публично перечисляемые SMB-ресурсы без учётных данных.", theme: "recon" },
    { title: "Подключение к ресурсу", body: "smbclient //{{target}}/{{share}} -U '{{domain}}/{{username}}%{{password}}'", description: "Открыть интерактивную SMB-сессию с указанной учётной записью.", theme: "ad" },
    { title: "Список файлов без интерактивной сессии", body: "smbclient //{{target}}/{{share}} -U '{{domain}}/{{username}}%{{password}}' -c 'recurse ON; ls'", description: "Рекурсивно перечислить содержимое доступного ресурса.", theme: "ad" },
    { title: "Передача файла на ресурс", body: "smbclient //{{target}}/{{share}} -U '{{domain}}/{{username}}%{{password}}' -c 'put {{local_file}} {{remote_file}}'", description: "Загрузить файл на SMB-ресурс при наличии права записи.", theme: "tunneling", risk: "intrusive" }
  ]
)

seed_tool(
  slug: "enum4linux-ng", name: "enum4linux-ng", category: "Active Directory", position: 26,
  documentation_url: "https://github.com/cddmp/enum4linux-ng",
  description: "Перечисление SMB и Windows-информации с выводом в удобные для отчёта форматы.",
  commands: [
    { title: "Полное базовое перечисление", body: "enum4linux-ng -A {{target}} -oY {{output}}", description: "Выполнить стандартный набор проверок и сохранить YAML-результат.", theme: "recon" },
    { title: "Пользователи и ресурсы", body: "enum4linux-ng -U -S {{target}}", description: "Собрать список пользователей и SMB-ресурсов.", theme: "ad" },
    { title: "Перечисление с аутентификацией", body: "enum4linux-ng -A {{target}} -u {{username}} -p '{{password}}' -oJ {{output}}", description: "Выполнить проверки с учётными данными и сохранить JSON.", theme: "reporting" }
  ]
)

seed_tool(
  slug: "ldapsearch", name: "ldapsearch", category: "Active Directory", position: 27,
  documentation_url: "https://www.openldap.org/software/man.cgi?query=ldapsearch&manpath=OpenLDAP+2.7-Release",
  description: "Официальный LDAP-клиент OpenLDAP для точечных запросов к каталогу.",
  commands: [
    { title: "Контексты именования RootDSE", body: "ldapsearch -x -H ldap://{{dc_ip}} -b '' -s base namingContexts", description: "Определить базовые DN через анонимный запрос RootDSE.", theme: "ad" },
    { title: "Пользователи по фильтру", body: "ldapsearch -x -H ldap://{{dc_ip}} -D '{{bind_dn}}' -W -b '{{base_dn}}' '(objectClass=user)' sAMAccountName", description: "Выполнить аутентифицированный запрос с интерактивным вводом пароля.", theme: "ad" },
    { title: "Членство в группе", body: "ldapsearch -x -H ldap://{{dc_ip}} -D '{{bind_dn}}' -W -b '{{group_dn}}' member", description: "Получить атрибут member конкретной группы.", theme: "privileges" },
    { title: "Сохранить LDIF", body: "ldapsearch -x -H ldap://{{dc_ip}} -D '{{bind_dn}}' -W -b '{{base_dn}}' '(objectClass=*)' > {{output}}.ldif", description: "Сохранить выбранную часть каталога в LDIF для анализа.", theme: "reporting" }
  ]
)

seed_tool(
  slug: "kerbrute", name: "Kerbrute", category: "Active Directory", position: 28,
  documentation_url: "https://github.com/ropnop/kerbrute",
  description: "Перечисление и проверка учётных записей через Kerberos с учётом ограничений домена.",
  commands: [
    { title: "Перечисление пользователей", body: "kerbrute userenum -d {{domain}} --dc {{dc_ip}} {{users_file}}", description: "Проверить существование учётных записей по ответам Kerberos.", theme: "ad" },
    { title: "Password spraying", body: "kerbrute passwordspray -d {{domain}} --dc {{dc_ip}} {{users_file}} '{{password}}'", description: "Проверить один пароль для списка пользователей в авторизованном аудите.", theme: "credentials", risk: "intrusive", context: "Сверьте политику блокировки и согласуйте порог до запуска." },
    { title: "Версия инструмента", body: "kerbrute version", description: "Показать установленную версию Kerbrute.", theme: "reporting", risk: "passive" }
  ]
)

seed_tool(
  slug: "responder", name: "Responder", category: "Active Directory", position: 29,
  documentation_url: "https://github.com/lgandx/Responder",
  description: "Анализ и проверка LLMNR/NBT-NS/mDNS и связанных механизмов аутентификации в локальной сети.",
  commands: [
    { title: "Пассивный анализ сети", body: "sudo responder -I {{interface}} -A", description: "Наблюдать широковещательные запросы без активного ответа на них.", theme: "recon", risk: "passive", privilege: "root" },
    { title: "Активная проверка отравления имён", body: "sudo responder -I {{interface}} -dwv", description: "Запустить активные ответы LLMNR/NBT-NS/mDNS для разрешённой проверки.", theme: "credentials", risk: "intrusive", privilege: "root", context: "Активный режим влияет на разрешение имён в сети; применяйте только по явному согласованию." },
    { title: "Анализ конкретного интерфейса", body: "sudo responder -I {{interface}} --analyze", description: "Запустить analyze mode для наблюдения без активного захвата.", theme: "recon", risk: "passive", privilege: "root" }
  ]
)

seed_tool(
  slug: "chisel", name: "Chisel", category: "Тунелирование", position: 30,
  documentation_url: "https://github.com/jpillora/chisel",
  description: "TCP/UDP-туннели поверх HTTP с поддержкой reverse forwarding и SOCKS.",
  commands: [
    { title: "Reverse-capable сервер", body: "chisel server -p 8000 --reverse", description: "Запустить сервер, разрешающий клиентам создавать обратные туннели.", theme: "tunneling", risk: "intrusive" },
    { title: "Обратный TCP-туннель", body: "chisel client {{server}}:8000 R:{{listen_port}}:127.0.0.1:{{target_port}}", description: "Открыть порт на сервере и перенаправить его через клиент.", theme: "tunneling", risk: "intrusive" },
    { title: "SOCKS через Chisel", body: "chisel client {{server}}:8000 socks", description: "Создать SOCKS proxy через установленное клиентское подключение.", theme: "tunneling", risk: "intrusive" }
  ]
)

seed_tool(
  slug: "openssh", name: "OpenSSH", category: "Системные", position: 31,
  documentation_url: "https://man.openbsd.org/ssh",
  description: "Удалённый доступ, безопасная передача файлов и TCP-перенаправления через SSH.",
  commands: [
    { title: "Подключение с ключом", body: "ssh -i {{identity_file}} -p {{port}} {{username}}@{{target}}", description: "Подключиться по явно указанному закрытому ключу и порту.", theme: "systems" },
    { title: "Локальный port forwarding", body: "ssh -N -L 127.0.0.1:{{local_port}}:{{remote_host}}:{{remote_port}} {{username}}@{{target}}", description: "Сделать удалённую службу доступной только на локальном адресе.", theme: "tunneling" },
    { title: "Динамический SOCKS proxy", body: "ssh -N -D 127.0.0.1:{{local_port}} {{username}}@{{target}}", description: "Создать SOCKS proxy через SSH без открытия удалённой команды.", theme: "tunneling" },
    { title: "Копирование через SCP", body: "scp -i {{identity_file}} {{local_file}} {{username}}@{{target}}:{{remote_path}}", description: "Передать файл на удалённый хост по SSH.", theme: "systems", source: "https://man.openbsd.org/scp" }
  ]
)

seed_tool(
  slug: "curl", name: "curl", category: "Системные", position: 32,
  documentation_url: "https://curl.se/docs/manpage.html",
  description: "Перенос данных и точечная диагностика HTTP/HTTPS и других поддерживаемых протоколов.",
  commands: [
    { title: "Заголовки и тело с redirect", body: "curl -i -L {{url}}", description: "Показать ответы и заголовки, следуя перенаправлениям.", theme: "web", risk: "passive" },
    { title: "Сохранить ответ и измерения", body: "curl -sS -o {{output}} -w 'status=%{http_code} time=%{time_total}s\\n' {{url}}", description: "Сохранить тело ответа и вывести HTTP-статус и общее время.", theme: "reporting", risk: "passive" },
    { title: "POST JSON", body: "curl -sS -X POST -H 'Content-Type: application/json' --data '{\"key\":\"{{value}}\"}' {{url}}", description: "Отправить JSON-документ и показать ответ сервера.", theme: "web" },
    { title: "Только HTTP-заголовки", body: "curl -sS -I {{url}}", description: "Выполнить HEAD-запрос и показать заголовки ответа.", theme: "web", risk: "passive" },
    { title: "Проверка через proxy", body: "curl -x http://127.0.0.1:8080 -i {{url}}", description: "Направить запрос через локальный анализирующий proxy.", theme: "web" }
  ]
)

seed_tool(
  slug: "sqlmap", name: "sqlmap", category: "Веб-анализ", position: 33,
  documentation_url: "https://github.com/sqlmapproject/sqlmap/wiki/Usage",
  description: "Автоматизированная проверка SQL injection с настраиваемыми уровнями интенсивности.",
  commands: [
    { title: "Минимальная проверка параметра", body: "sqlmap -u '{{url}}?id={{id}}' --batch --level=1 --risk=1", description: "Проверить параметр с минимальными level и risk без интерактивных вопросов.", theme: "web" },
    { title: "Проверка сохранённого HTTP-запроса", body: "sqlmap -r {{request_file}} --batch --level=1 --risk=1", description: "Использовать исходный HTTP-запрос из файла вместо ручного построения параметров.", theme: "web" },
    { title: "Перечисление баз после подтверждения", body: "sqlmap -r {{request_file}} --batch --dbs", description: "Получить список баз данных после подтверждения SQL injection.", theme: "exploitation", risk: "intrusive" },
    { title: "Сохранение результатов в CSV", body: "sqlmap -r {{request_file}} --batch --dump-format=CSV --output-dir={{output_directory}}", description: "Задать CSV для выгружаемых данных и отдельный каталог результатов.", theme: "reporting", risk: "intrusive" }
  ]
)

seed_tool(
  slug: "wpscan", name: "WPScan", category: "Веб-анализ", position: 34,
  documentation_url: "https://github.com/wpscanteam/wpscan",
  description: "Проверка WordPress, тем, плагинов и связанных публичных сведений.",
  commands: [
    { title: "Базовый анализ WordPress", body: "wpscan --url {{url}} --enumerate p,t,u --output {{output}}", description: "Перечислить плагины, темы и пользователей и сохранить результат.", theme: "web" },
    { title: "Пассивный режим определения", body: "wpscan --url {{url}} --detection-mode passive", description: "Ограничить определение компонентов пассивным анализом ответов.", theme: "recon", risk: "passive" },
    { title: "Обновление базы уязвимостей", body: "wpscan --update", description: "Обновить локальные данные WPScan перед проверкой.", theme: "reporting", risk: "passive" }
  ]
)

seed_tool(
  slug: "searchsploit", name: "Searchsploit", category: "Эксплуатация", position: 35,
  documentation_url: "https://www.exploit-db.com/searchsploit",
  description: "Локальный поиск по Exploit Database и сопоставление версий служб с публичными материалами.",
  commands: [
    { title: "Поиск по названию и версии", body: "searchsploit {{query}}", description: "Найти публичные эксплойты и материалы по ключевым словам.", theme: "recon", risk: "passive" },
    { title: "Сопоставление Nmap XML", body: "searchsploit --nmap {{nmap_xml}}", description: "Сопоставить службы из XML-вывода Nmap с базой Exploit-DB.", theme: "recon", risk: "passive" },
    { title: "Копия материала по ID", body: "searchsploit -m {{exploit_id}}", description: "Скопировать выбранный материал в текущий каталог для изучения.", theme: "exploitation", risk: "passive" }
  ]
)

seed_tool(
  slug: "nikto", name: "Nikto", category: "Веб-анализ", position: 36,
  documentation_url: "https://github.com/sullo/nikto",
  description: "Проверка веб-серверов на типовые ошибки конфигурации, устаревшие компоненты и известные файлы.",
  commands: [
    { title: "Базовая проверка сервера", body: "nikto -h {{url}} -output {{output}}", description: "Выполнить стандартные проверки веб-сервера и сохранить отчёт.", theme: "web" },
    { title: "HTTPS с ограничением времени", body: "nikto -h {{url}} -ssl -maxtime 10m", description: "Проверить HTTPS-сервис и ограничить продолжительность сканирования.", theme: "web" },
    { title: "Проверка через proxy", body: "nikto -h {{url}} -useproxy http://127.0.0.1:8080", description: "Направить проверки через анализирующий proxy.", theme: "web" }
  ]
)
