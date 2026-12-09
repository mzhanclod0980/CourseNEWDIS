# CourseNEWDIS — этап Photoshop

Пакет для этапа Adobe Photoshop двух курсовых: «Столовая „Дастархан“» и «Цветочный магазин „Қызғалдақ“».

**Общая задача на оба курсовых — [`ЗАДАЧА.md`](ЗАДАЧА.md).** Открой эту папку (корень) в Claude (вкладка Code)
и напиши: **«Делай задачу»** — Claude сделает оба по очереди и запушит. Подробные задания — в `CLAUDE.md`
и `Цветочный_магазин/CLAUDE.md`.

Нужно на компьютере: Adobe Photoshop, Python 3.10–3.14, Git.
Результаты (.psd и экспорт) — в `04_Photoshop/`, затем commit + push.

## Photoshop MCP (в комплекте)
В `_mcp/photoshop/` лежит MCP-сервер [photoshop-mcp-server 0.1.14](https://github.com/loonghao/photoshop-python-api-mcp-server)
(MIT, через COM — без плагинов в Photoshop) со всеми зависимостями для офлайн-установки (Python 3.10–3.14, Windows x64).
Установка одной командой из корня репозитория (Claude сделает это сам по `CLAUDE.md`):

```powershell
powershell -ExecutionPolicy Bypass -File _mcp\photoshop\setup_photoshop_mcp.ps1
```

После неё — **новая сессия Claude** в папке репозитория (или в `Цветочный_магазин`): появятся инструменты `photoshop_*`.

## Второй проект — «Цветочный магазин „Қызғалдақ“»
Папка `Цветочный_магазин/` — такой же пакет для этапа Photoshop второго проекта (другой студент).
Открой в Claude **папку `Цветочный_магазин`** и напиши: **«Делаем этап Photoshop»** — задание в `Цветочный_магазин/CLAUDE.md`.
Результаты — в `Цветочный_магазин/04_Photoshop/`, затем commit + push.
