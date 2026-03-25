FROM oven/bun:1 AS base

WORKDIR /app

COPY ./bun.lock ./bun.lock
COPY ./package.json ./package.json

RUN bun install

COPY . .

RUN bunx prisma generate
RUN bun run build

CMD [ "bun", "start:prod" ]
