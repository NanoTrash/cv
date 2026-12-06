# Commands Vault

Сдержанный Rails-only интерфейс для поиска, настройки, сохранения и объединения CLI-команд в рабочие последовательности.

## Возможности

- Каталог инструментов с обязательными ссылками на официальную документацию.
- Тематические разделы: разведка, веб-анализ, Active Directory, пароли, тунелирование, системное администрирование, контейнеры и отчётность.
- Живой поиск и фильтры через Turbo.
- Публичные чтение и копирование; регистрация и аутентификация для персональных сохранений и планов.
- Конструктор параметров `{{variable}}` и копирование через Stimulus.
- Сохранённые команды и план действий с пользовательскими правками, заметками, порядком шагов и Markdown-экспортом.
- Связи между инструментами и конкретными командами для локальных последовательностей и рекомендаций следующего шага.
- Адаптивный интерфейс для компьютера и смартфона.

Node.js не требуется: Propshaft, Importmap, Turbo и Stimulus.

## Разработка на сервере

```sh
cd /var/www/rails/commands-vault
bundle install
bin/rails db:prepare
bin/rails db:seed
bin/rails server
```

Проверки:

```sh
bin/rails test
bin/rubocop
bin/brakeman -q
bin/bundler-audit check
```

## Непрерывный деплой

Push в `main` запускает тесты и проверки, production-миграции, идемпотентные seeds, сборку assets и перезапуск `rails-puma`.

```sh
git add .
git commit -m "Описание изменения"
git push origin main
```

Bare-репозиторий: `/var/www/rails/repo/commands-vault.git`.
С рабочей машины можно добавить remote:

```sh
git remote add production ssh://deploy@45.12.237.212/var/www/rails/repo/commands-vault.git
git push production main
```

`config/database.yml` и `config/master.key` не хранятся в Git. Production использует `rails_production`, development — `commands_vault_development`, test — `commands_vault_test`.

## Наполнение базы

Данные находятся в `db/seeds/` и обновляются идемпотентно. У каждой команды должны быть описание, тематика, права, режим воздействия и официальный HTTPS-источник. Перед добавлением синтаксиса необходимо сверить его с документацией разработчика инструмента.

Все команды предназначены только для авторизованных проверок и систем.
