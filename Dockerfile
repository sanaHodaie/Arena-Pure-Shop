FROM node:24-bookworm-slim

WORKDIR /app
COPY package.json package-lock.json ./
RUN npm ci --no-audit --no-fund

COPY index.html vite.config.ts tsconfig.json ./
COPY management ./management
COPY public ./public
COPY src ./src
COPY shared ./shared

EXPOSE 3000
CMD ["npm", "run", "dev", "--", "--strictPort"]
