# Используем официальный образ Node.js
FROM node:20-bullseye

# Устанавливаем n8n глобально
RUN npm install -g n8n

# Создаём рабочую директорию
WORKDIR /data

# Настраиваем переменные окружения
ENV NODE_ENV=production
ENV N8N_BASIC_AUTH_ACTIVE=true
ENV N8N_BASIC_AUTH_USER=admin
ENV N8N_BASIC_AUTH_PASSWORD=admin123
ENV N8N_PROTOCOL=https
ENV N8N_PORT=10000
ENV WEBHOOK_URL=https://n8n-bot-backend.onrender.com/

# Открываем порт
EXPOSE 10000

# Запуск n8n
CMD ["n8n", "start"]


