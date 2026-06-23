
FROM node:20-alpine

# Diretório da app no Docker Container
WORKDIR /app

# Copia package.json primeiro (melhora cache)
COPY package*.json ./

# Instala dependências
RUN npm install

# Copia o TUDO NA raiz do projeto para o diretório de trabalho no container
COPY . .

# Porta padrão do Express
EXPOSE 3000

# Startup
CMD ["npm", "start"]