FROM node:alpine as builder

WORKDIR '/app'

COPY package.json .
RUN npm install

COPY . .

CMD ["npm", "run", "build"]

# Second phase to include nginx
FROM nginx
COPY --from=builder /app/build/ /usr/share/nginx/html
