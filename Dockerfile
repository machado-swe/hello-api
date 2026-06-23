
FROM node:20-alpine

# Diretório da app
WORKDIR /app

# Copia package.json primeiro (melhora cache)
COPY package*.json ./

# Instala dependências
RUN npm install

# Copia o restante do código
COPY . .

# Porta padrão do Express
EXPOSE 3000

# Startup
CMD ["npm", "start"]