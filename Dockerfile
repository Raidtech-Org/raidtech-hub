FROM node:26-alpine

WORKDIR /app

COPY package*.json ./
RUN npm ci

COPY . .

RUN npm run build

CMD ["sh", "/app/entrypoint.sh"]

EXPOSE 4173

HEALTHCHECK CMD wget -nv --spider --tries=1 http://127.0.0.1:4173/api/health
