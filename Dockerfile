# ========== 1. Build Stage ==========
FROM node:20-alpine AS installer

WORKDIR /app

COPY package*.json ./
RUN npm install

COPY . .

RUN npm run build

# ========== 2. Runtime Stage ==========
FROM nginx:1.28 AS deployer

COPY --from=installer /app/build /usr/share/nginx/html
