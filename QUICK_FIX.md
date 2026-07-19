# Быстрое исправление ошибки 403

Ошибка:
```
error getting codespaces: HTTP 403: Must have admin rights to Repository.
This API operation needs the "codespace" scope.
```

## Что делать (выполни по порядку):

### 1. Дай права на Codespaces

Выполни эту команду в Termux:

```bash
gh auth refresh -h github.com -s codespace
```

- Откроется браузер (или ссылка)
- Нажми **Authorize** / **Разрешить**
- Вернись в Termux

### 2. Проверь список Codespaces

```bash
gh codespace list
```

Теперь должно показаться имя Codespace.

### 3. Если Codespace ещё не создан

Зайди в браузере:
https://github.com/phanmaax84/Theme

Нажми:
**Code** → **Codespaces** → **Create codespace on main**

Подожди 3–5 минут.

### 4. После этого используй команду

```bash
gh codespace exec --codespace <ИМЯ_ИЗ_СПИСКА> -- "ollama run qwen2.5:3b 'твой промпт'"
```

Подробная инструкция в README.md
