# Ollama on GitHub Servers (Codespaces) + Termux Control

**Цель**: Нейросеть (Ollama) полностью работает **на серверах GitHub** (в Codespace).  
Ты пишешь промпты **только из Termux** и получаешь ответы оттуда.

Никакой установки тяжёлых моделей на телефон — всё крутится в облаке GitHub бесплатно (с ограничениями по времени).

---

## 1. Создай Codespace (один раз) — здесь будет работать нейросеть

1. Зайди в этот репозиторий на GitHub:  
   https://github.com/phanmaax84/Theme

2. Нажми зелёную кнопку **Code** → **Codespaces** → **Create codespace on main**

3. Подожди загрузки (появится VS Code в браузере).

4. В терминале Codespace (внизу) нейросеть **установится автоматически** благодаря `.devcontainer`.

5. Подожди, пока скачается модель (первые 3–5 минут).  
   Можно сразу проверить:
   ```bash
   ollama list
   ollama run qwen2.5:3b
   ```

   Чтобы выйти из чата в Codespace: `/bye`

**Готово!** Теперь нейросеть работает на серверах GitHub.

---

## 2. Пиши промпты из Termux (главное!)

### Шаг 1: Установи `gh` (GitHub CLI) в Termux

```bash
pkg update && pkg upgrade -y
pkg install gh -y
```

Авторизуйся:
```bash
gh auth login
```
(выбери GitHub.com → HTTPS → Login with a web browser)

### Шаг 1.5: Дай права на Codespaces (ОЧЕНЬ ВАЖНО!)

После логина **обязательно** выполни эту команду:

```bash
gh auth refresh -h github.com -s codespace
```

Откроется браузер — подтверди доступ.  
Без этого ты будешь получать ошибку `HTTP 403`.

### Шаг 2: Подключись к своему Codespace из Termux

**Сначала выполни эту команду (после того, как дал права выше):**

```bash
gh codespace list
```

**Что такое `<ИМЯ>` и что туда писать?**

После выполнения команды ты увидишь таблицу примерно такую:

```
NAME                              DISPLAY NAME    REPOSITORY           STATE
phanmaax84-Theme-7f3k9p2q         Theme           phanmaax84/Theme     Running
```

**Что копировать?**  
Копируй **всё** значение из колонки **NAME** (первая колонка).

В примере выше имя Codespace = `phanmaax84-Theme-7f3k9p2q`

---

**Пример полной команды с реальным именем:**

```bash
gh codespace exec --codespace phanmaax84-Theme-7f3k9p2q -- "ollama run qwen2.5:3b 'Напиши шутку про кота'"
```

**Важно:**
- Имя у каждого своё (оно заканчивается случайными буквами/цифрами).
- **Обязательно** сначала выполни `gh codespace list` и скопируй оттуда.
- Не пиши буквально `<ИМЯ>` — замени на реальное значение из таблицы.

### Способ A: Интерактивный чат (самый удобный)

```bash
gh codespace ssh <имя-codespace>
```

После подключения внутри Codespace запусти нейросеть:
```bash
ollama run qwen2.5:3b
```

Теперь пиши любые промпты прямо из Termux — ответы приходят из GitHub-серверов!

Чтобы выйти:
- Сначала из чата: `/bye`
- Потом из SSH: `exit`

### Способ B: Быстрые промпты без входа в чат (рекомендую)

```bash
gh codespace exec --codespace <имя-codespace> -- "ollama run qwen2.5:3b 'Напиши стих про осень на русском'"
```

Пример:
```bash
gh codespace exec --codespace phanmaax84-Theme-abc123 -- "ollama run qwen2.5:3b 'Объясни квантовые вычисления простыми словами'"
```

### Способ C: Сохрани alias для удобства (один раз)

Добавь в `~/.bashrc` (или `~/.zshrc` в Termux):

```bash
echo 'alias ai="gh codespace exec --codespace phanmaax84-Theme-xxx -- \"ollama run qwen2.5:3b\""' >> ~/.bashrc
source ~/.bashrc
```

Теперь просто:
```bash
ai "Напиши код для калькулятора на Python"
```

---

## Полезные команды из Termux

```bash
# Список Codespaces
gh codespace list

# Подключение по SSH
gh codespace ssh <name>

# Выполнить один промпт
gh codespace exec --codespace <name> -- "ollama run qwen2.5:3b 'твой промпт'"

# Посмотреть запущенные модели в Codespace
gh codespace exec --codespace <name> -- "ollama list"

# Скачать новую модель
gh codespace exec --codespace <name> -- "ollama pull llama3.2:3b"
```

---

## Рекомендуемые модели (лёгкие, хорошо работают в Codespaces)

| Модель            | Размер   | Качество | Команда                          |
|-------------------|----------|----------|----------------------------------|
| `qwen2.5:3b`      | ~2GB     | Отличное | Лучший выбор                     |
| `gemma3:2b`       | ~1.5GB   | Очень хорошее | Отлично понимает русский      |
| `llama3.2:3b`     | ~2GB     | Хорошее  | Альтернатива                     |

**По умолчанию скрипт ставит `qwen2.5:3b`.**

---

## Важные моменты

- Codespace **автоматически выключается** через ~30–60 минут бездействия.
- Чтобы снова запустить: просто зайди в браузере на Codespace или выполни любую команду `gh codespace exec`.
- Оплата: бесплатно в пределах лимитов GitHub (для личных аккаунтов обычно хватает).
- Модели хранятся в Codespace до его удаления.

---

## Быстрый старт (копируй-паст)

**В Termux:**

```bash
pkg install gh -y
gh auth login

# 1. Посмотри список и СКОПИРУЙ значение из колонки NAME
gh codespace list

# 2. Вставь вместо <ИМЯ> (пример)
gh codespace exec --codespace phanmaax84-Theme-7f3k9p2q -- "ollama run qwen2.5:3b 'Привет! Расскажи шутку'"
```

Готово! Всё работает на серверах GitHub, ты управляешь только из Termux.

---

## Дополнительно

- Файл `.devcontainer/devcontainer.json` — автоматически поднимает Ollama при создании Codespace.
- Если хочешь другую модель по умолчанию — измени в `.devcontainer/setup.sh`.

Приятного использования! 🧠✨
