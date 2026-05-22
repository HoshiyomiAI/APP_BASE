#!/bin/bash

# 设置颜色输出
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

# 获取输入的第一个参数作为前端目标环境，默认为 chrome
TARGET=${1:-chrome}

echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}      🚀 启动 APP_BASE 前端应用      ${NC}"
echo -e "${GREEN}========================================${NC}"
echo -e "${YELLOW}提示: 当前前端运行环境为 [ $TARGET ]${NC}"
echo -e "${CYAN}💡 提示: 运行成功后，保持当前终端窗口激活，按下键盘 'r' 键即可热重载，'R' 键热重启。${NC}"
echo -e "${GREEN}========================================${NC}"

# 检查 flutter 命令是否存在，如果不存在尝试引入用户的环境变量
if ! command -v flutter &> /dev/null; then
  echo -e "${YELLOW}==> 未找到 flutter 命令，尝试加载用户的环境变量...${NC}"
  # 尝试加载常见的 shell 配置文件
  [ -f "$HOME/.bash_profile" ] && source "$HOME/.bash_profile"
  [ -f "$HOME/.bashrc" ] && source "$HOME/.bashrc"
  [ -f "$HOME/.zshrc" ] && source "$HOME/.zshrc"
  
  if ! command -v flutter &> /dev/null; then
    echo -e "${RED}❌ 仍然无法找到 flutter 命令！请确保 Flutter SDK 已安装并添加到了 PATH 环境变量中。${NC}"
    exit 1
  fi
fi

cd app || { echo -e "${RED}❌ 找不到 app 目录！${NC}"; exit 1; }

# 检查是否缺失原生平台文件夹 (例如 ios, android)
if [ ! -d "ios" ] || [ ! -d "android" ] || [ ! -d "web" ]; then
  echo -e "${YELLOW}==> 缺失平台原生工程文件，正在自动生成 (仅首次需要)...${NC}"
  # 仅生成原生平台外壳代码，不会覆盖现有的 lib/ 业务代码
  flutter create --platforms=ios,android,web,macos .
fi

# 拉取最新依赖
echo -e "${GREEN}==> 检查并更新 Flutter 依赖...${NC}"
flutter pub get

# 根据参数执行对应的启动命令
case "$TARGET" in
  web|browser|chrome)
    echo -e "${GREEN}==> 🚀 正在启动 Web (Chrome) 预览...${NC}"
    flutter run -d chrome
    ;;
  ios)
    echo -e "${GREEN}==> 🚀 正在启动 iOS 模拟器...${NC}"
    # 使用正则表达式匹配任意 iPhone 模拟器，因为直接使用 ios 可能会报错
    flutter run -d iPhone
    ;;
  android)
    echo -e "${GREEN}==> 🚀 正在启动 Android 模拟器...${NC}"
    flutter run -d android
    ;;
  mac|macos)
    echo -e "${GREEN}==> 🚀 正在启动 macOS 桌面端应用...${NC}"
    flutter run -d macos
    ;;
  *)
    echo -e "${RED}❌ 不支持的运行环境: $TARGET${NC}"
    echo -e "请使用: web, ios, android, mac"
    exit 1
    ;;
esac
