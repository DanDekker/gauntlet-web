FROM oven/bun:1.5.0-slim@sha256:87bb0c95059d336a4f0eeb75385e4035a6027e7323ac0d91587c2fa83e44123d

LABEL org.opencontainers.image.source="https://github.com/DanDekker/gauntlet-web"

WORKDIR /app

RUN mkdir -p /data && chown bun:bun /app /data
COPY --chown=bun:bun package.json bun.lock ./
USER bun
RUN bun install --frozen-lockfile --production --ignore-scripts

COPY --chown=bun:bun src/ ./src/
COPY --chown=bun:bun public/ ./public/
COPY --chown=bun:bun exercises/ ./exercises/

ENV NODE_ENV=production \
    PORT=3000 \
    GUANTLET_WEB_HOST=0.0.0.0 \
    GUANTLET_WEB_DATA_DIR=/data

EXPOSE 3000
CMD ["bun", "src/server.js"]
