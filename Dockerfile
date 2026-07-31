FROM node:22-alpine

WORKDIR /app

# Install production dependencies (clean install from lockfile when present)
COPY package*.json ./
RUN npm ci --omit=dev

# Application source
COPY . .

RUN chmod +x docker/entrypoint.sh

ENV NODE_ENV=production

EXPOSE 3060

ENTRYPOINT ["./docker/entrypoint.sh"]
CMD ["node", "src/server.js"]
