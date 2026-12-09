# Photoshop MCP — офлайн-комплект

- Сервер: **photoshop-mcp-server 0.1.14** — https://github.com/loonghao/photoshop-python-api-mcp-server (лицензия MIT).
  Работает через COM Windows (библиотека photoshop-python-api), плагины в Photoshop не нужны.
- `wheels/` — сам пакет и все зависимости (+ pywin32) для Windows x64, Python 3.10–3.14. Скачано с PyPI 10.12.2026.
- `setup_photoshop_mcp.ps1` — установка в `..\..\.venv-ps` (офлайн, при сбое — из PyPI), запись `.mcp.json`
  в корень репозитория и в `Цветочный_магазин\`, проверка Photoshop по COM.

```powershell
powershell -ExecutionPolicy Bypass -File _mcp\photoshop\setup_photoshop_mcp.ps1
```

Инструменты: `photoshop_execute_jsx` (любой ExtendScript — основной), создание/открытие/сохранение документа,
текстовый слой, слой-заливка, сведения о сессии/документе/выделении.
