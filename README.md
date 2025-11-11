# 832301324_contacts_frontend 🌐✨

一个零构建依赖的静态联系人管理前端，使用原生 HTML/CSS/JS，与后端 REST API 协作。提供基于 Docker 的 Nginx 一键部署脚本。

## ✨ 功能特性
- 联系人列表展示、创建、编辑、删除
- 简洁样式与交互，原生 JS 实现
- 动态后端地址：根据页面 host 拼接后端 `http://<host>:5000/contacts`，便于跨设备访问
- 一键部署：`deploy.sh` 使用 Docker + Nginx 挂载 `src` 目录，无需构建

## 🧩 设计与实现

- 页面结构：
  - `src/index.html`：页面骨架与表单
  - `src/style.css`：样式
  - `src/script.js`：业务逻辑（动态 `API_URL`、CRUD 调用）

- 关键点：
  - `script.js` 首行动态推导后端：
    ```js
    const API_PROTOCOL = window.location.protocol === "https:" ? "https" : "http";
    const API_HOST = window.location.hostname || "127.0.0.1";
    const API_PORT = "5000";
    const API_URL = `${API_PROTOCOL}://${API_HOST}:${API_PORT}/contacts`;
    ```
  - 这样前端从 `http://<服务器IP>/` 访问时，会直接请求 `http://<服务器IP>:5000/contacts`

### 📐 功能结构图

```mermaid
flowchart TD
  A[User Browser] --> B[index.html + script.js]
  B -->|fetch| C[Backend API :5000/contacts]
```

### 📦 目录结构

```text
832301324_concacts_frontend/
   ├─ src/
   │  ├─ index.html
   │  ├─ style.css
   │  └─ script.js
   └─ deploy.sh
```

## 🚀 部署步骤（Ubuntu + Docker）

```bash
cd 832301324_concacts_frontend
chmod +x ./deploy.sh
./deploy.sh
```

- 脚本会：
  - 按需安装 curl、docker.io
  - 拉取 `nginx:alpine` 并将 `src` 挂载到容器 `/usr/share/nginx/html`
  - 暴露 80 端口，并打印公网 IP 访问地址

> 若浏览器缓存旧脚本，请硬刷新（Ctrl+F5）或在 `<script src="script.js?v=timestamp">` 增加查询参数。

### 🔌 与后端协作
- 后端默认监听 `:5000`，确保云服务器安全组/防火墙已放行 `80/tcp` 与 `5000/tcp`。
- 生产环境建议用 Nginx 反向代理后端至 80/443，或配置同网段内的专用域名，以避免混合内容与端口暴露问题。

## 🛡️ 常见问题
- 前端能打开但列表为空：先确认后端 `/contacts` 可访问。
- JS 跨域问题：后端已启用 CORS；如使用自定义代理请同步配置允许源。



