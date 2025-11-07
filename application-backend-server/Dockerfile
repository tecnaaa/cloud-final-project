FROM node:18-alpine

WORKDIR /app

# First copy package files
COPY package*.json ./

# Install dependencies
RUN npm install

# Then copy other source files
COPY . .

EXPOSE 3000

CMD ["node", "server.js"]