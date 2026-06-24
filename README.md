# Crazy__Jacky Live2D 委託網站

這是 Crazy__Jacky 的 Live2D 委託網站，使用 Astro + Tailwind CSS v4 建置，並設定部署到 Cloudflare Workers。

## 技術棧

- Astro 6
- Tailwind CSS v4，透過 `@tailwindcss/vite`
- Cloudflare Workers adapter：`@astrojs/cloudflare`
- Wrangler 4

## 專案結構

```text
public/assets/              靜態圖片素材
src/components/             共用 UI 元件
src/content/site.ts         網站文案與資料
src/layouts/BaseLayout.astro 共用版面
src/pages/                  各頁面路由
src/styles/global.css       Tailwind 匯入與設計 token
wrangler.jsonc              Cloudflare Workers 設定
```

## 常用指令

```powershell
npm install
npm run dev
npm run build
npm run cf:dev
npm run deploy:dry-run
npm run deploy
```

## 內容修改

大部分網站文字、作品、方案、FAQ、聯絡方式都集中在：

```text
src/content/site.ts
```

若只是修改文案或新增項目，優先改這個檔案，不需要直接改頁面原始碼。

## 部署

正式部署前需要設定 Cloudflare API Token。詳細步驟請看：

```text
DEPLOYMENT.md
```

不要把 `.env` 或任何真實 Token 提交到版本管理。
