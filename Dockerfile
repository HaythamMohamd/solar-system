# FROM node:18-alpine3.17

# WORKDIR /usr/app

# COPY package*.json /usr/app/

# RUN npm install

# COPY . .

# ENV MONGO_URI=uriPlaceholder
# ENV MONGO_USERNAME=usernamePlaceholder
# ENV MONGO_PASSWORD=passwordPlaceholder

# EXPOSE 3000

# CMD [ "npm", "start" ]

# ---- build stage: production dependencies only ----
FROM node:20-alpine AS deps
WORKDIR /usr/app
COPY package*.json ./
RUN npm ci --omit=dev

# ---- runtime stage ----
FROM node:20-alpine
ENV NODE_ENV=production
WORKDIR /usr/app

COPY --from=deps --chown=node:node /usr/app/node_modules ./node_modules
COPY --chown=node:node . .

USER node

EXPOSE 3000

HEALTHCHECK --interval=30s --timeout=3s --start-period=10s --retries=3 \
  CMD wget -qO- http://127.0.0.1:3000/live || exit 1

CMD ["node", "app.js"]