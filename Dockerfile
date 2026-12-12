FROM docker.arvancloud.ir/oven/bun:1.3.14-debian AS builder
WORKDIR /app
COPY package.json bun.lock ./
RUN bun install --frozen-lockfile
COPY . .
ENV NODE_ENV=production
RUN bun run build

FROM docker.arvancloud.ir/oven/bun:1.3.14-debian AS runner
WORKDIR /app
ENV NODE_ENV=production
ENV PORT=4678
COPY --from=builder /app/.next ./.next
COPY --from=builder /app/public ./public
COPY --from=builder /app/package.json ./package.json
COPY --from=builder /app/bun.lock ./bun.lock
COPY --from=builder /app/node_modules ./node_modules
COPY --from=builder /app/next.config.ts ./next.config.ts
EXPOSE 4678
CMD ["bun", "run", "start"]
