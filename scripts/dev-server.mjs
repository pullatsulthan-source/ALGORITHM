import { createServer } from "node:http";
import { createReadStream } from "node:fs";
import { stat } from "node:fs/promises";
import { extname, join, normalize, resolve, sep } from "node:path";
import { fileURLToPath } from "node:url";

const ROOT = resolve(fileURLToPath(new URL("..", import.meta.url)));
const PORT = Number(process.env.PORT) || 3000;
const HOST = process.env.HOST || "0.0.0.0";

const MIME_TYPES = {
  ".html": "text/html; charset=utf-8",
  ".css": "text/css; charset=utf-8",
  ".js": "text/javascript; charset=utf-8",
  ".mjs": "text/javascript; charset=utf-8",
  ".json": "application/json; charset=utf-8",
  ".md": "text/markdown; charset=utf-8",
  ".txt": "text/plain; charset=utf-8",
  ".svg": "image/svg+xml",
  ".png": "image/png",
  ".jpg": "image/jpeg",
  ".jpeg": "image/jpeg",
  ".gif": "image/gif",
  ".webp": "image/webp",
  ".avif": "image/avif",
  ".ico": "image/x-icon",
  ".woff": "font/woff",
  ".woff2": "font/woff2",
  ".pdf": "application/pdf",
};

const BLOCKED_SEGMENTS = new Set(["node_modules", "scripts", "supabase"]);

function isBlocked(relativePath) {
  return relativePath
    .split(sep)
    .some((segment) => segment.startsWith(".") || BLOCKED_SEGMENTS.has(segment));
}

async function resolveFile(urlPath) {
  const relativePath = normalize(decodeURIComponent(urlPath)).replace(/^([/\\])+/, "");
  const absolutePath = join(ROOT, relativePath);

  if (!absolutePath.startsWith(ROOT) || isBlocked(relativePath)) return null;

  const candidates = [absolutePath, join(absolutePath, "index.html"), `${absolutePath}.html`];
  for (const candidate of candidates) {
    try {
      const info = await stat(candidate);
      if (info.isFile()) return candidate;
    } catch {}
  }
  return null;
}

function send(res, status, body) {
  res.writeHead(status, { "Content-Type": "text/plain; charset=utf-8" });
  res.end(body);
}

const server = createServer(async (req, res) => {
  if (req.method !== "GET" && req.method !== "HEAD") {
    return send(res, 405, "Method Not Allowed");
  }

  let pathname;
  try {
    pathname = new URL(req.url ?? "/", "http://localhost").pathname;
  } catch {
    return send(res, 400, "Bad Request");
  }

  let filePath;
  try {
    filePath = await resolveFile(pathname);
  } catch {
    return send(res, 400, "Bad Request");
  }

  if (!filePath) {
    const notFound = await resolveFile("/404.html");
    if (notFound) {
      res.writeHead(404, { "Content-Type": MIME_TYPES[".html"] });
      return createReadStream(notFound).pipe(res);
    }
    return send(res, 404, "Not Found");
  }

  res.writeHead(200, {
    "Content-Type": MIME_TYPES[extname(filePath).toLowerCase()] ?? "application/octet-stream",
    "Cache-Control": "no-store",
  });
  if (req.method === "HEAD") return res.end();
  createReadStream(filePath).pipe(res);
});

server.listen(PORT, HOST, () => {
  console.log(`Static preview server running at http://localhost:${PORT} (serving ${ROOT})`);
});
