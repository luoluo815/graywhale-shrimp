#!/bin/bash
# 灰鲸定制虾官网 - 一键部署到 GitHub Pages
# 使用方法: bash deploy_to_github.sh

set -e

REPO_NAME="graywhale-shrimp"
GITHUB_USER="pinkplacebo05"
WEBSITE_DIR="/Users/applemima1111/.openclaw/workspace/output/website"

echo "🚀 灰鲸定制虾官网 - GitHub Pages 一键部署"
echo "=========================================="

# 检查是否安装了 gh
check_gh() {
    if ! command -v gh &> /dev/null; then
        echo "📦 安装 GitHub CLI..."
        if command -v brew &> /dev/null; then
            brew install gh
        else
            echo "❌ 请先安装 Homebrew: https://brew.sh"
            exit 1
        fi
    fi
    echo "✅ GitHub CLI 已安装"
}

# 检查 GitHub 登录状态
check_login() {
    if ! gh auth status &> /dev/null; then
        echo "🔑 需要登录 GitHub..."
        echo "请在弹出的浏览器窗口中完成登录"
        gh auth login --web
    fi
    echo "✅ GitHub 已登录"
}

# 创建仓库
create_repo() {
    echo "📁 创建 GitHub 仓库..."
    cd "$WEBSITE_DIR"
    
    # 检查仓库是否已存在
    if gh repo view "$GITHUB_USER/$REPO_NAME" &> /dev/null; then
        echo "⚠️ 仓库已存在，将更新代码..."
    else
        echo "📝 创建新仓库..."
        gh repo create "$REPO_NAME" --public --description "灰鲸定制虾官网 - 企业智能体定制服务" --source=. --remote=origin --push
        echo "✅ 仓库创建成功"
        return
    fi
}

# 配置 Git 并推送
push_code() {
    echo "📤 推送代码到 GitHub..."
    cd "$WEBSITE_DIR"
    
    # 配置 Git
    git config user.email "pinkplacebo05@gmail.com" 2>/dev/null || true
    git config user.name "小洛" 2>/dev/null || true
    
    # 添加所有文件
    git add -A
    git commit -m "Deploy website $(date '+%Y-%m-%d %H:%M:%S')" 2>/dev/null || echo "没有新文件需要提交"
    
    # 推送到 GitHub
    git push -u origin main --force
    echo "✅ 代码推送成功"
}

# 开启 GitHub Pages
enable_pages() {
    echo "🌐 开启 GitHub Pages..."
    
    # 使用 gh 命令开启 Pages
    gh api \
        --method POST \
        -H "Accept: application/vnd.github+json" \
        "/repos/$GITHUB_USER/$REPO_NAME/pages" \
        -f source='{"branch":"main","path":"/"}' 2>/dev/null || {
        echo "⚠️ GitHub Pages 可能已开启，或需要通过网页手动开启"
    }
    
    echo "✅ GitHub Pages 配置完成"
}

# 主函数
main() {
    check_gh
    check_login
    create_repo
    push_code
    enable_pages
    
    echo ""
    echo "=========================================="
    echo "🎉 部署完成！"
    echo "=========================================="
    echo ""
    echo "🌐 访问地址（2-3分钟后生效）："
    echo "   https://$GITHUB_USER.github.io/$REPO_NAME/"
    echo ""
    echo "📋 如果页面未生效，请检查："
    echo "   1. 打开 https://github.com/$GITHUB_USER/$REPO_NAME/settings/pages"
    echo "   2. 确认 Source 设置为 'Deploy from a branch'"
    echo "   3. 确认 Branch 设置为 'main'"
    echo "=========================================="
}

# 运行
main
