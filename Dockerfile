FROM oven/bun:1 AS base

WORKDIR /app

COPY ./bun.lock ./bun.lock
COPY ./package.json ./package.json

RUN bun install

COPY . .

ENV DATABASE_URL = postgresql://postgres:testingcompose@localhost:5432/postgres

RUN bunx prisma migrate dev 
RUN bunx prisma generate 
RUN bun run build

CMD [ "bun", "start" ]
