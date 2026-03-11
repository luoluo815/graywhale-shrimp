# 灰鲸定制虾™ 官网部署指南

## 方案一：Vercel 部署（推荐，5分钟）

### 1. 安装 Vercel CLI
```bash
npm i -g vercel
```

### 2. 登录 Vercel
```bash
vercel login
```

### 3. 部署
```bash
cd /Users/applemima1111/.openclaw/workspace/output/website
vercel --prod
```

---

## 方案二：阿里云 OSS 部署

### 1. 安装 ossutil
```bash
brew install ossutil
```

### 2. 配置阿里云密钥
```bash
ossutil config
# 输入 AccessKey ID 和 AccessKey Secret
```

### 3. 上传文件
```bash
ossutil cp -r ./website oss://your-bucket-name/ --recursive
```

### 4. 绑定域名
在阿里云 OSS 控制台配置自定义域名

---

## 方案三：GitHub Pages（免费）

### 1. 创建 GitHub 仓库
```bash
git init
git add .
git commit -m "Initial commit"
git remote add origin https://github.com/yourusername/graywhale-shrimp.git
git push -u origin main
```

### 2. 开启 GitHub Pages
在仓库 Settings -> Pages 中选择分支部署

---

## 文件说明

```
website/
├── index.html          # 官网首页
├── about.html          # 关于我们
├── products.html       # 产品介绍
├── cases.html          # 客户案例
├── contact.html        # 联系我们
├── css/
│   └── style.css       # 样式文件
├── images/
│   └── logo.png        # 龙虾驼 Logo（待生成）
└── pdf/
    └── 灰鲸定制虾产品手册.pdf  # 产品手册
```

---

## 动态更新方案

### 方案A：GitHub + Vercel（推荐）
- 代码提交到 GitHub 后自动部署
- 免费、自动化

### 方案B：阿里云 OSS + 脚本
- 本地修改后运行脚本自动上传
- 需要配置 AK/SK

### 方案C：服务器部署
- 如果有服务器，可以用 SCP/RSYNC 上传
- 可配合 Webhook 实现自动更新

---

## 龙虾驼 IP 设计

### 概念
- **主体**：羊驼（Llama）的柔软身体
- **特征**：龙虾/虾（Shrimp）的钳子和触须
- **颜色**：橙色系（温暖、活力）+ 奶油白
- **性格**：聪明、友善、专业
- **代表**：AI智能体的"聪明大脑" + "灵活执行"

### 应用场景
1. Logo 和网站头部
2. 产品手册封面
3. 社交媒体头像
4. 表情包和周边

---

## 下一步行动

1. [ ] 选择部署方案
2. [ ] 注册/配置对应平台账号
3. [ ] 生成龙虾驼 IP 形象
4. [ ] 绑定自定义域名（如 graywhale.ai 或定制虾.com）
5. [ ] 配置自动更新流程

---

*灰鲸智能 © 2026*
