# Cloudflare Workers 部署說明

本專案已設定為 Astro + Cloudflare Workers。`astro build` 會產生 `dist/client` 與 Cloudflare adapter 需要的部署設定，Wrangler 會自動使用 adapter 轉出的設定檔。

## 1. 建立 Cloudflare API Token

依 Cloudflare 官方文件，非互動環境需要使用 `CLOUDFLARE_API_TOKEN`。建議在 Cloudflare Dashboard 建立 Token：

1. 到 Cloudflare Dashboard 的 API Tokens 頁面。
2. 選擇 `Create Token`。
3. 權限範本可選擇 `Edit Cloudflare Workers`。
4. Scope 盡量限制到要部署的帳號與資源。
5. 建立後只會顯示一次 token secret，請妥善保存。

官方文件：

- https://developers.cloudflare.com/fundamentals/api/get-started/create-token/
- https://developers.cloudflare.com/workers/wrangler/system-environment-variables/
- https://developers.cloudflare.com/workers/ci-cd/external-cicd/github-actions/

## 2. 設定本機環境變數

複製 `.env.example` 為 `.env`，填入自己的 Cloudflare 帳號資訊：

```text
CLOUDFLARE_ACCOUNT_ID=你的帳號 ID
CLOUDFLARE_API_TOKEN=你的 API Token
```

`.env` 已被 `.gitignore` 忽略，請不要提交。

## 3. 驗證與部署

```powershell
npm run build
npm run deploy:dry-run
npm run deploy
```

部署成功後，Wrangler 會輸出 Workers URL 或自訂網域資訊。

## 4. 目前已驗證

- `npm run build`：成功。
- `npx wrangler deploy --dry-run`：成功。
- 正式 `wrangler deploy`：需要 `CLOUDFLARE_API_TOKEN`，目前尚未設定。
