# Anonymus Bot

[![Infrastructure CI](https://github.com/BogdanPozhidaev/anonymus-bot/actions/workflows/infra-ci.yml/badge.svg?branch=main)](https://github.com/BogdanPozhidaev/anonymus-bot/actions/workflows/infra-ci.yml)
[![Security CI](https://github.com/BogdanPozhidaev/anonymus-bot/actions/workflows/security-ci.yml/badge.svg?branch=main)](https://github.com/BogdanPozhidaev/anonymus-bot/actions/workflows/security-ci.yml)

Anonymus Bot пересылает текст, фото и голосовые сообщения между участниками
сессии в Telegram. Операторы принимают заявки, управляют сессиями и просматривают
историю в веб-панели. Бот и панель работают на вашем сервере.

**Операторы видят содержимое переписки.** Telegram и серверная инфраструктура
могут хранить метаданные. [Как обрабатываются данные](docs/PRIVACY_AND_DATA_HANDLING.md)

![Панель оператора с синтетическими сессиями](docs/images/operator-panel.png)

## Быстрый старт

Нужны Linux с Docker и Docker Compose 2.24.4+, Git, Bash и OpenSSL.
Создайте бота через [@BotFather](https://t.me/BotFather).
Команды ниже используют опубликованный тег и готовые образы.
[Запуск из исходников](docs/DEPLOYMENT.md#install-the-self-hosted-release)

```bash
git clone --branch v0.1.0 https://github.com/BogdanPozhidaev/anonymus-bot.git
cd anonymus-bot
bash deploy/init.sh
nano .env   # Укажите TELEGRAM_BOT_TOKEN и PANEL_BOT_USERNAME без @
docker compose up -d --wait
```

Для первого входа выполните `bash deploy/create-admin.sh admin`, задайте пароль,
откройте `http://localhost:8080` и отсканируйте QR-код приложением TOTP.
[Первый вход, внешний HTTPS и диагностика](docs/DEPLOYMENT.md)

## Что не готово

- Независимая приёмка с отдельным Telegram-ботом и проверкой пересылки медиа ещё предстоит.
- Публичного демо-бота нет. На скриншоте показаны синтетические данные.

## Документация

[По-русски](docs/README.ru.md) · [English](docs/README.md) ·
[Эксплуатация](docs/OPERATIONS.md) · [Изменения](CHANGELOG.md) ·
[Как помочь проекту](CONTRIBUTING.md) · [Безопасность](SECURITY.md) · [MIT](LICENSE)
