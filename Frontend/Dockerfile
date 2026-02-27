FROM node:20

WORKDIR /app

# Copier seulement package.json pour installer les dépendances
COPY package.json ./

# Installer toutes les dépendances (sera mis dans node_modules du container)
RUN npm install

# Copier le reste du code
COPY . .

# Build pour la production
RUN npm run build

# Expose le port pour preview
EXPOSE 4173

# Lancer Vite preview avec npx pour éviter les problèmes de chemin
CMD ["npx", "vite", "preview", "--host"]
