# 使用 Debian + glibc
FROM node:22-bookworm-slim

WORKDIR /app

# 安装系统依赖及原生模块编译环境
RUN apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates \
    openssl \
    curl \
    iproute2 \
    coreutils \
    bash \
    cmake \
    build-essential \
    python3 \
    && rm -rf /var/lib/apt/lists/*

# 复制依赖配置
COPY package.json ./

# 安装 Node.js 生产依赖
RUN npm install --omit=dev --foreground-scripts

# 复制应用文件
COPY index.js index.html ./

# 设置权限
RUN chown -R node:node /app

# 非 root 用户运行
USER node

# 暴露端口
EXPOSE 3000

# 启动服务
CMD ["node", "index.js"]
