# Imagen base oficial
FROM node:18-alpine

# Directorio de trabajo dentro del contenedor
WORKDIR /back

# Copiar archivos de dependencias
COPY package*.json ./

# Instalar dependencias
RUN npm install

# Copiar código fuente
COPY . .

# Exponer puerto
EXPOSE 3000

# Iniciar aplicación
CMD ["npm", "start"]