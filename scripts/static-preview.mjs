import { createReadStream, existsSync, statSync } from "node:fs";
import { mkdir, writeFile } from "node:fs/promises";
import { createServer } from "node:http";
import path from "node:path";
import { fileURLToPath } from "node:url";

const __filename = fileURLToPath(import.meta.url);
const __dirname = path.dirname(__filename);
const rootDir = path.resolve(__dirname, "..", "dist", "client");
const host = process.env.HOST ?? "127.0.0.1";
const port = Number(process.env.PORT ?? "4322");

const mimeTypes = new Map([
  [".css", "text/css; charset=utf-8"],
  [".gif", "image/gif"],
  [".html", "text/html; charset=utf-8"],
  [".ico", "image/x-icon"],
  [".jpg", "image/jpeg"],
  [".jpeg", "image/jpeg"],
  [".js", "text/javascript; charset=utf-8"],
  [".json", "application/json; charset=utf-8"],
  [".mjs", "text/javascript; charset=utf-8"],
  [".mp4", "video/mp4"],
  [".png", "image/png"],
  [".svg", "image/svg+xml"],
  [".txt", "text/plain; charset=utf-8"],
  [".webm", "video/webm"],
  [".webp", "image/webp"],
  [".woff", "font/woff"],
  [".woff2", "font/woff2"],
]);

const notFound = (res) => {
  res.writeHead(404, { "Content-Type": "text/plain; charset=utf-8" });
  res.end("Not found");
};

const resolvePath = (requestPath) => {
  const safePath = decodeURIComponent(requestPath.split("?")[0]);
  const normalized = path.normalize(safePath).replace(/^([/\\])+/, "");
  const absolutePath = path.resolve(rootDir, normalized);

  if (!absolutePath.startsWith(rootDir)) {
    return null;
  }

  if (existsSync(absolutePath)) {
    const stats = statSync(absolutePath);
    if (stats.isDirectory()) {
      const indexPath = path.join(absolutePath, "index.html");
      if (existsSync(indexPath)) {
        return indexPath;
      }
    } else if (stats.isFile()) {
      return absolutePath;
    }
  }

  const directoryIndexPath = path.join(absolutePath, "index.html");
  if (existsSync(directoryIndexPath)) {
    return directoryIndexPath;
  }

  return null;
};

const server = createServer(async (req, res) => {
  const targetPath = resolvePath(req.url ?? "/");

  if (!targetPath) {
    notFound(res);
    return;
  }

  const extension = path.extname(targetPath).toLowerCase();
  res.writeHead(200, {
    "Content-Type": mimeTypes.get(extension) ?? "application/octet-stream",
    "Cache-Control": "no-cache",
  });

  createReadStream(targetPath).pipe(res);
});

server.listen(port, host, async () => {
  const wranglerDir = path.resolve(__dirname, "..", ".wrangler");
  await mkdir(wranglerDir, { recursive: true });
  await writeFile(
    path.join(wranglerDir, "static-preview-ready.json"),
    JSON.stringify({ host, port, rootDir }, null, 2),
    "utf8",
  );
  console.log(`Static preview ready at http://${host}:${port}/`);
});
