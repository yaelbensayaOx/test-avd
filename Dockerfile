FROM node:20-alpine

WORKDIR /app

# AVD-DS-0031 trigger: secrets passed via ENV instructions are baked
# into the image layer history and can be extracted by anyone who pulls it.
ENV API_TOKEN="super-secret-token-1234567890"
ENV DB_PASSWORD="hunter2"
ENV NEW_RELIC_LICENSE_KEY="abcdef1234567890abcdef1234567890abcdef12"

COPY app.js ./

HEALTHCHECK --interval=30s --timeout=3s CMD node -e "process.exit(0)"

USER node
CMD ["node", "app.js"]
