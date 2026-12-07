# liuj.dev 个人主页

静态站点，无构建步骤，仓库根目录就是线上根目录。

## 结构

| 文件 | 作用 |
|---|---|
| `index.html` | 首页 |
| `styles.css` | 全站样式 |
| `favicon.svg` | 站点图标 |
| `404.html` | 404 页 |
| `_headers` | Cloudflare Pages 的响应头配置 |
| `robots.txt` `sitemap.xml` | 搜索引擎 |
| `llms.txt` | 给 AI 爬虫看的站点说明 |
| `deploy.sh` | 部署脚本 |

## 改完怎么发

```bash
./deploy.sh
```

`deploy.sh` 调 wrangler 直接上传当前目录到 Cloudflare Pages 项目 `liujie-site`，对应域名 liuj.dev 和 www.liuj.dev。第一次跑会要求浏览器授权 Cloudflare 账号。

## 版本管理

- 主分支 `main`，每次改完 `git commit` 留下历史，回退用 `git checkout -- <file>` 或 `git revert`。
- 如果之后想让 push 自动部署，去 Cloudflare 后台该 Pages 项目的 Settings → Build，把 Git 仓库连上，构建命令留空、输出目录填 `/`，然后把 `deploy.sh` 停用即可。
