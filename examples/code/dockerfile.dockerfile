# syntax=docker/dockerfile:1
ARG NODE_VERSION=22
FROM node:${NODE_VERSION}-alpine AS build

LABEL maintainer="someone@example.com" version="1.0"
ENV NODE_ENV=production PORT=3000
WORKDIR /app

COPY --chown=node:node package*.json ./
RUN --mount=type=cache,target=/root/.npm \
    npm ci --omit=dev && \
    npm cache clean --force

FROM build AS runtime
COPY --from=build /app /app
EXPOSE $PORT
VOLUME ["/data"]
USER node
HEALTHCHECK --interval=30s CMD wget -qO- http://localhost:3000 || exit 1
ENTRYPOINT ["node"]
CMD ["server.js", "--port", "3000"]
