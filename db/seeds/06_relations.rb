def link_tools(from_slug, to_slug, description, relation_type = "next")
  relation = ToolRelation.find_or_initialize_by(
    from_tool: Tool.find_by!(slug: from_slug), to_tool: Tool.find_by!(slug: to_slug), relation_type: relation_type
  )
  relation.description = description
  relation.save!
end

link_tools "subfinder", "httpx", "Передайте обнаруженные поддомены в httpx, чтобы выделить реальные HTTP-сервисы."
link_tools "amass", "httpx", "Результаты DNS-разведки становятся входным списком для проверки HTTP."
link_tools "httpx", "nuclei", "Запускайте Nuclei по подтверждённым HTTP-сервисам, а не по необработанному списку доменов."
link_tools "rustscan", "nmap", "После быстрого поиска портов используйте Nmap для версий, ОС и NSE."
link_tools "nmap", "nxc", "Открытые SMB, LDAP или WinRM определяют следующие проверки NetExec."
link_tools "nmap", "msfconsole", "Импортируйте результаты сканирования в рабочую область Metasploit."
link_tools "nmap", "nuclei", "Выявленные веб-порты преобразуйте в URL для шаблонных проверок Nuclei."
link_tools "nmap", "searchsploit", "Сопоставьте определённые версии служб с локальной базой Exploit-DB."
link_tools "nmap", "ffuf", "После обнаружения HTTP-службы начните словарный поиск содержимого."
link_tools "httpx", "ffuf", "Используйте подтверждённые URL и статусы как основу для ffuf."
link_tools "httpx", "feroxbuster", "Для HTTP-сервисов запустите рекурсивный поиск содержимого feroxbuster."
link_tools "ffuf", "sqlmap", "Найденные параметры и формы сохраните как HTTP-запрос для точечной проверки sqlmap."
link_tools "curl", "ffuf", "Сначала проверьте ответ вручную, затем настройте фильтры и точку FUZZ."
link_tools "enum4linux-ng", "nxc", "Проверьте найденные SMB-ресурсы и учётные записи через NetExec."
link_tools "nxc", "bloodhound", "После подтверждения доступа соберите отношения домена для графового анализа."
link_tools "bloodhound", "certipy", "Изучите пути через AD CS и проверьте выбранные шаблоны Certipy."
link_tools "bloodhound", "bloodyad", "Проверяйте конкретные LDAP-объекты и права, найденные на графе."
link_tools "certipy", "impacket", "Полученные в AD CS учётные данные используйте в разрешённых проверках Impacket."
link_tools "impacket", "john", "Хеши, полученные при Kerberoasting, передайте в John для аудита стойкости."
link_tools "impacket", "hashcat", "При необходимости используйте Hashcat с подходящим режимом хеша."
link_tools "responder", "nxc", "Полученные в разрешённой проверке учётные данные проверьте по конкретным службам."
link_tools "nxc", "impacket", "После подтверждения прав выберите точечный протокольный сценарий Impacket."
link_tools "kerbrute", "impacket", "Проверенные учётные записи используйте для Kerberos и SMB-инструментов Impacket."
link_tools "ldapsearch", "bloodhound", "LDAP-запросы уточняют атрибуты перед полным сбором BloodHound."
link_tools "ligolo-ng", "nmap", "После настройки маршрута исследуйте внутренние хосты с учётом ограничений userspace tunnel."
link_tools "chisel", "nmap", "Через SOCKS-туннель выполняйте только совместимые виды сканирования."
link_tools "openssh", "nmap", "SSH port forwarding может предоставить доступ к отдельной внутренней службе для Nmap."
link_tools "msfvenom", "msfconsole", "Перед генерацией payload подготовьте соответствующий listener в Metasploit."
link_tools "sliver", "ligolo-ng", "Доступ к промежуточному хосту может стать точкой развёртывания агента Ligolo-ng."
link_tools "ffuf", "feroxbuster", "Альтернативный инструмент для сравнения покрытия и рекурсивного поиска.", "alternative"
link_tools "gobuster", "ffuf", "Альтернативный вариант словарного поиска с другой моделью фильтрации.", "alternative"
link_tools "john", "hashcat", "Альтернативный движок для аудита хешей при поддержке нужного формата.", "alternative"
link_tools "bash", "powershell", "Сопоставимые примеры для кроссплатформенной автоматизации инженерных задач.", "alternative"
link_tools "docker", "bash", "Используйте Bash для объединения диагностических Docker-команд и сохранения вывода.", "alternative"
