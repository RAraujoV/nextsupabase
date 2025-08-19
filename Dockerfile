# Etapa de build
FROM node:20-alpine AS builder
WORKDIR /mi-app
COPY package*.json ./
RUN npm install
COPY . .
RUN npm run build

# Etapa final
FROM node:20-alpine
WORKDIR /mi-app
COPY --from=builder /mi-app ./
ENV NODE_ENV=production
EXPOSE 3000
CMD ["npm", "start"]