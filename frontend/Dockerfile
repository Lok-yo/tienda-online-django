# Imagen base ligera de Node.js
FROM node:22-alpine

# Directorio de trabajo dentro del contenedor
WORKDIR /app

# Copiar manifiestos e instalar dependencias
COPY package*.json ./
RUN npm install

# Copiar el código fuente del Frontend
COPY . .

# Exponer el puerto de desarrollo de Vite
EXPOSE 5173

# Arrancar Vite escuchando en todas las interfaces (0.0.0.0)
CMD ["npx", "vite", "--host", "0.0.0.0", "--port", "5173"]
