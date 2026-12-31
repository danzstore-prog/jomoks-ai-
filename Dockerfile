
FROM node:20-alpine

RUN apk add --no-cache unzip

WORKDIR /app

COPY *.zip /tmp/project.zip

RUN unzip /tmp/project.zip -d /app \
    && cd /app/jomoks-ai \
    && npm install --omit=dev

WORKDIR /app/jomoks-ai

ENV NODE_ENV=production

EXPOSE 3000

CMD ["npm", "start"]
