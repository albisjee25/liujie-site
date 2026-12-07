#!/bin/bash
# 部署 liuj.dev 到 Cloudflare Pages（direct upload 方式）
# 用法：./deploy.sh
set -e
cd "$(dirname "$0")"
npx --yes wrangler@4.168.0 pages deploy . \
  --project-name=liujie-site \
  --branch=main \
  --commit-dirty=true
