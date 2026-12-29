FROM node:24-alpine AS dev
WORKDIR /app
COPY package.json ./
RUN npm install
COPY . .
CMD ["npx", "vite", "--host"]

FROM dev AS build
RUN npx vite build

FROM nginx:1.30-alpine AS prod
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY --from=build /app/dist /usr/share/nginx/html
