FROM node:24-slim
WORKDIR /app
ENV NODE_ENV=production DATA_DIR=/app/dictionary
COPY package*.json ./
RUN npm ci --omit=dev
COPY . .
RUN npm run dict
# Mount a volume at /sessions to keep games across deploys.
ENV SESSIONS_DB=/sessions/sessions.db
RUN mkdir /sessions
EXPOSE 8787
CMD ["node", "src/server.ts"]
