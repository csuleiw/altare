FROM node:22-bookworm-slim

WORKDIR /app

# 系统工具及原生模块编译环境
RUN apk add --no-cache \
    openssl \
    curl \
    gcompat \
    iproute2 \
    coreutils \
    bash \
    cmake \
    build-base \
    python3

COPY package*.json ./

# 安装生产依赖
RUN npm install --omit=dev --foreground-scripts

COPY index.js index.html ./

EXPOSE 3000/tcp

USER node

CMD ["node", "index.js"]
