FROM node:24-slim AS build
WORKDIR /app
RUN apt-get update && apt-get install -y --no-install-recommends unzip && rm -rf /var/lib/apt/lists/*
COPY global-dominion-deploy.zip /tmp/game.zip
RUN unzip -q /tmp/game.zip -d /app
RUN npm install --global pnpm@11.25.0
RUN pnpm install --frozen-lockfile
RUN pnpm build

FROM node:24-slim
WORKDIR /app
RUN npm install --global pnpm@11.25.0
COPY --from=build /app /app
ENV NODE_ENV=production PORT=3000 DB_PATH=/app/data/worlds.sqlite
EXPOSE 3000
CMD ["pnpm","start"]
