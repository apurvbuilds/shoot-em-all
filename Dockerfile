FROM node:22-bookworm-slim

RUN npm install -g pnpm@12.18.0
WORKDIR /app
COPY server/package.json server/pnpm-lock.yaml server/pnpm-workspace.yaml server/
COPY shared shared
RUN pnpm --dir server install --frozen-lockfile --prod

COPY server server
ENV NODE_ENV=production
ENV PORT=3091
ENV SERVE_STATIC=0
USER node
EXPOSE 3091

CMD ["node", "server/index.js"]
