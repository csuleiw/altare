# Node.js + Alpine Linux
FROM node:alpine3.22

# 设置工作目录
WORKDIR /app

# 安装系统依赖
RUN apk add --no-cache \
    openssl \
    curl \
    gcompat \
    iproute2 \
    coreutils \
    bash

# 先复制依赖配置
COPY package.json package-lock.json* ./

# 安装 Node.js 依赖
RUN npm install --omit=dev

# 复制应用文件
COPY index.js index.html ./

# 设置文件权限
RUN chmod +x index.js

# 设置运行端口
EXPOSE 3000/tcp

# 使用非 root 用户运行
USER node

# 启动应用
CMD ["node", "index.js"]
