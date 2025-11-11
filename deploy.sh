#!/usr/bin/env bash
set -euo pipefail
IFS=$'\n\t'

# 一键部署前端（Ubuntu）
# - 检查并安装：docker（使用 apt 安装 docker.io）
# - 以 Nginx 容器托管静态页面，将本项目 src 挂载到 /usr/share/nginx/html
# - 自动探测公网 IP，并输出访问地址
#
# 使用：
#   chmod +x ./deploy.sh
#   ./deploy.sh
#
# 备注：脚本会使用 sudo 执行需要的系统级操作，不依赖后端

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONTAINER_NAME="contacts-frontend"
HOST_PORT="80"
NGINX_IMAGE="nginx:alpine"

echo "==> 检测系统并安装必要组件（需要 sudo）..."
if ! command -v apt-get >/dev/null 2>&1; then
  echo "仅支持基于 apt 的 Ubuntu/Debian。请在 Ubuntu 上运行。"
  exit 1
fi

sudo apt-get update -y
sudo DEBIAN_FRONTEND=noninteractive apt-get install -y curl ca-certificates

echo "==> 检测/安装 Docker（需要 sudo）..."
if ! command -v docker >/dev/null 2>&1; then
  sudo DEBIAN_FRONTEND=noninteractive apt-get install -y docker.io
  sudo systemctl enable docker --now
fi

echo "==> 拉取 Nginx 镜像..."
sudo docker pull "${NGINX_IMAGE}"

echo "==> 准备静态资源目录..."
WEB_DIR="${PROJECT_DIR}/src"
if [ ! -d "${WEB_DIR}" ]; then
  echo "未找到 ${WEB_DIR}，请确保前端静态资源位于项目的 src 目录。"
  exit 1
fi

echo "==> 清理并启动容器..."
if sudo docker ps -a --format '{{.Names}}' | grep -q "^${CONTAINER_NAME}\$"; then
  sudo docker rm -f "${CONTAINER_NAME}" >/dev/null 2>&1 || true
fi

sudo docker run -d \
  --name "${CONTAINER_NAME}" \
  -p "${HOST_PORT}:80" \
  -v "${WEB_DIR}:/usr/share/nginx/html:ro" \
  "${NGINX_IMAGE}"

echo "==> 获取公网 IP..."
PUBLIC_IP="$(curl -s http://checkip.amazonaws.com || curl -s ifconfig.me || echo '服务器公网IP')"

echo
echo "前端部署完成！"
echo "请在浏览器访问："
echo "  - 本机:   http://127.0.0.1:${HOST_PORT}/"
echo "  - 公网:   http://${PUBLIC_IP}:${HOST_PORT}/"
echo
echo "常用命令："
echo "  查看容器: sudo docker ps"
echo "  查看日志: sudo docker logs -f ${CONTAINER_NAME}"
echo "  重启容器: sudo docker restart ${CONTAINER_NAME}"
echo "  删除容器: sudo docker rm -f ${CONTAINER_NAME}"


