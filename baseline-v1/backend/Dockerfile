FROM node:22-bookworm-slim

ENV NODE_ENV=production
WORKDIR /app
COPY package*.json ./
RUN if [ -f package-lock.json ]; then npm ci --omit=dev; else npm install --omit=dev; fi
COPY server.js ./

USER node
EXPOSE 5000
CMD ["sh", "-ec", "export JWT_SECRET=\"${JWT_SECRET:-$(node -e 'console.log(require(\"node:crypto\").randomBytes(32).toString(\"hex\"))')}\"; exec node server.js"]
