FROM node:24-slim
WORKDIR /app
ENV NODE_ENV=production DATA_DIR=/app/dictionary
COPY package*.json ./
RUN npm ci --omit=dev
COPY . .
RUN npm run dict
EXPOSE 8787
CMD ["node", "src/server.ts"]
