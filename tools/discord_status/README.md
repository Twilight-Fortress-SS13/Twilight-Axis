# Автоматический статус New Dawn в Discord

Служба раз в пять минут запрашивает публичный статус BYOND и обновляет одно сообщение от существующего бота New Dawn TGS. Если игра не слушает порт, сообщение показывает Offline. При тайм-ауте или ошибке ответа показывает «Нет ответа». Номер сообщения хранится в постоянном каталоге службы. Для обычного завершения и запуска раунда используются отдельные оповещения TGS, которые уже есть в игровом коде.

## Установка на Ubuntu

Из каталога `tools/discord_status` в актуальном checkout New Dawn выполните:

```bash
sudo install -d -m 0755 /opt/newdawn-discord-status
sudo install -m 0644 status.py /opt/newdawn-discord-status/status.py
sudo install -m 0644 newdawn-discord-status.service newdawn-discord-status.timer /etc/systemd/system/
sudo install -d -m 0700 /etc/newdawn-discord-status
sudo touch /etc/newdawn-discord-status/config
sudo chmod 0600 /etc/newdawn-discord-status/config
sudoedit /etc/newdawn-discord-status/config
```

В конфиге укажите адрес игрового процесса и ID канала Discord. Для основного инстанса New Dawn:

```ini
BYOND_STATUS_HOST=127.0.0.1
BYOND_STATUS_PORT=1340
DISCORD_STATUS_CHANNEL_ID=1582308048045875210
```

Проверьте чтение статуса игры без обращения к Discord:

```bash
python3 /opt/newdawn-discord-status/status.py --dry-run
```

Поместите существующий токен бота New Dawn TGS в отдельный файл. Файл содержит только токен, без суффиксов из Connection String. Не добавляйте его в Git.

```bash
sudo touch /etc/newdawn-discord-status/token
sudo chmod 0600 /etc/newdawn-discord-status/token
sudoedit /etc/newdawn-discord-status/token
```

Боту нужны просмотр, отправка сообщений и чтение истории в канале статуса. Служба использует Discord REST API, поэтому отдельное подключение к Gateway не создаётся.

```bash
sudo systemctl daemon-reload
sudo systemctl start newdawn-discord-status.service
sudo systemctl enable --now newdawn-discord-status.timer
sudo journalctl -u newdawn-discord-status.service -n 20 --no-pager
systemctl list-timers newdawn-discord-status.timer
```

После первого успешного запуска можно закрепить сообщение в Discord. Через пять минут проверьте, что меняется то же сообщение. Если оно было удалено, служба создаст новое.

## Оповещения о раундах

В постоянном `config/config.txt` игрового инстанса должна быть строка:

```text
CHAT_ANNOUNCE_NEW_GAME game-status
```

У канала оповещений этого бота в TGS задайте DMAPI Tag `game-status`. При естественном завершении раунда придёт сообщение о конце и его длительности, после начала нового — сообщение с картой, количеством игроков и идентификатором раунда.

## Остановка автоматического обновления

```bash
sudo systemctl disable --now newdawn-discord-status.timer
```
