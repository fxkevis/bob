# 🟡 Minion Chatbot — Talk with Bob in Minionese!

Этот проект — консольный **чат с Бобом (Bob)** из вселенной *Minions*, работающий через **OpenRouter API (OpenAI совместимый интерфейс)**.  
Боб отвечает на ваши фразы на своём фирменном *Minionese*, используя словарь «официальных» миньонских слов и выражений.

---

## 🍌 Возможности

- Реалистичная имитация речи **Боба** (Minion из фильмов *Despicable Me* и *Minions*).  
- Использование **Minionese Dictionary** — более 200 слов и фраз из оригинальных фильмов.  
- Ответы формируются с помощью **модели OpenAI GPT-4o-mini** через OpenRouter API.  
- Диалог в консоли (текстовый режим).  
- Реакции Боба короткие, наивные и весёлые — без длинных фраз и объяснений.

---

## ⚙️ Установка и запуск

### 1. Клонируй репозиторий
```bash
git clone https://github.com/yourusername/minion-chatbot.git
cd minion-chatbot
```
### 2. Создай виртуальное окружение и установи зависимости
```bash
python -m venv venv
source venv/bin/activate      # (или venv\Scripts\activate в Windows)
pip install openai
```

### 3. Укажи ключи окружения

Добавь переменные окружения (замени sk-... на свой ключ OpenRouter):
```bash
export OPENAI_API_KEY="sk-xxxxx"
export OPENAI_BASE_URL="https://openrouter.ai/api/v1"
```
💡 На Windows:
```bash
setx OPENAI_API_KEY "sk-xxxxx"
setx OPENAI_BASE_URL "https://openrouter.ai/api/v1"
```