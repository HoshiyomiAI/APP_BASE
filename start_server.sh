#!/bin/bash

# 设置颜色输出
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}      🚀 启动 APP_BASE 后端服务      ${NC}"
echo -e "${GREEN}========================================${NC}"

# 检查 db 文件夹
if [ ! -d "db" ]; then
  echo -e "${YELLOW}==> 未检测到 db 文件夹，正在自动创建...${NC}"
  mkdir -p db
fi

cd server || exit

# 检查并安装依赖
if [ ! -d "node_modules" ]; then
  echo -e "${YELLOW}==> 正在安装后端依赖...${NC}"
  npm install
fi

# 关闭旧的后端进程
if [ -f ".server.pid" ]; then
  OLD_PID=$(cat .server.pid)
  if ps -p $OLD_PID > /dev/null 2>&1; then
    echo -e "${YELLOW}==> 发现旧的后端服务 (PID: $OLD_PID)，正在关闭...${NC}"
    kill -9 $OLD_PID
  fi
  rm .server.pid
fi

# 检查 38080 端口是否被占用，并动态分配
SERVER_PORT=38080
while lsof -i :$SERVER_PORT >/dev/null 2>&1; do
  echo -e "${YELLOW}==> 端口 $SERVER_PORT 已被占用，尝试使用 $((SERVER_PORT+1)) 端口...${NC}"
  SERVER_PORT=$((SERVER_PORT+1))
done

export PORT=$SERVER_PORT

# 后台启动服务
echo -e "${YELLOW}==> 正在启动后端服务 (端口: $PORT)...${NC}"
nohup node index.js > server.log 2>&1 &
SERVER_PID=$!
echo $SERVER_PID > .server.pid

# 简单等待几秒以确保服务启动
sleep 2

if ps -p $SERVER_PID > /dev/null 2>&1; then
  echo -e "${GREEN}==> ✅ 后端服务已成功启动 (PID: $SERVER_PID)！${NC}"
  echo -e "${GREEN}==> 🌐 后端 API 测试地址: http://localhost:$PORT/api/ping${NC}"
else
  echo -e "${RED}==> ❌ 后端服务启动失败，请检查 server/server.log 报错信息！${NC}"
  exit 1
fi
