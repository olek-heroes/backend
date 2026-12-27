# syntax=docker/dockerfile:1

FROM oven/bun:1.5.0@sha256:01967713f1169462f5d7a800801b3371a1061262bb44b9425a9049cee5d8eed8 AS builder
WORKDIR /app

COPY package.json bun.lock ./
RUN bun install --frozen-lockfile

COPY src/ ./src/
RUN bun run build

FROM oven/bun:1.5.0@sha256:01967713f1169462f5d7a800801b3371a1061262bb44b9425a9049cee5d8eed8 AS runner
ARG VERSION=0.0.0
LABEL org.opencontainers.image.title="EnerShift Backend" \
      org.opencontainers.image.description="Aplikacja serwerowa dla projektu na konkurs HackHeroes." \
      org.opencontainers.image.version="$VERSION" \
      org.opencontainers.image.authors="Oliwier Perzyński" \
      org.opencontainers.image.licenses="NOASSERTION" \
      org.opencontainers.image.url="https://github.com/olek-heroes/backend" \
      org.opencontainers.image.documentation="https://github.com/olek-heroes/backend#docker" \
      org.opencontainers.image.source="https://github.com/olek-heroes/backend"

WORKDIR /app
ENV NODE_ENV=production
COPY --from=builder /app/dist/Main.js ./dist/Main.js
USER bun
EXPOSE 8080/tcp
CMD ["bun", "./dist/Main.js"]
