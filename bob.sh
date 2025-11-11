#!/bin/bash
# -----------------------------------------------------------
#  Скрипт для запуска чата с Бобом (Миньоны) через OpenRouter
#  Автор: Дима
# -----------------------------------------------------------

# 🟢 1. Активируем виртуальное окружение, если есть
if [ -d ".venv" ]; then
    echo "💡 Активирую виртуальное окружение..."
    source .venv/bin/activate
fi

# 🟡 2. Проверяем переменные окружения
if [ -z "$OPENAI_API_KEY" ]; then
    echo "⚠️  Не найден API-ключ. Укажи его ниже:"
    read -p "Введи OPENAI_API_KEY: " key
    export OPENAI_API_KEY="$key"
fi

if [ -z "$OPENAI_BASE_URL" ]; then
    export OPENAI_BASE_URL="https://openrouter.ai/api/v1"
fi

# 🔵 3. Проверяем, установлен ли openai
if ! python -c "import openai" &>/dev/null; then
    echo "📦 Устанавливаю библиотеку openai..."
    pip install openai --quiet
fi

# 🔴 4. Запуск чата
echo "🚀 Запускаю Боба..."
python main.py || echo "❌ Ошибка при запуске программы"

# 🟣 5. Деактивация окружения после выхода
if [ -n "$VIRTUAL_ENV" ]; then
    deactivate
fi
