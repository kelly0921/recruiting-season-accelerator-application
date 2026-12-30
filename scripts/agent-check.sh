#!/usr/bin/env bash
# Credential-free checks: unit tests, production build and a loopback serving check.
# Only GET requests to the static build; Pages Functions, D1, R2 and email never run.
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."

[ -d node_modules ] || { echo "Run scripts/agent-setup.sh first" >&2; exit 1; }

npm test
npm run build

node --input-type=module <<'JS'
import assert from 'node:assert/strict';
import { readFile } from 'node:fs/promises';
import { preview } from 'vite';

const server = await preview({ preview: { host: '127.0.0.1', port: 0, open: false } });
try {
  const origin = `http://127.0.0.1:${server.httpServer.address().port}`;
  const get = (path) => fetch(origin + path, { signal: AbortSignal.timeout(10_000) });
  const index = await readFile('dist/index.html', 'utf8');

  for (const route of ['/', '/apply', '/interest', '/faq', '/terms', '/privacy', '/refund']) {
    const response = await get(route);
    assert.equal(response.status, 200, route);
    assert.equal(await response.text(), index, `${route} should serve the built page`);
    console.log(`ok ${route}`);
  }

  const assets = [...index.matchAll(/(?:src|href)="(\/assets\/[^"]+)"/g)].map((match) => match[1]);
  assert.ok(assets.some((path) => path.endsWith('.js')), 'no built script found');
  assert.ok(assets.some((path) => path.endsWith('.css')), 'no built stylesheet found');
  for (const asset of [...assets, '/profile.jpg', '/kelly-logo.svg']) {
    const response = await get(asset);
    assert.equal(response.status, 200, asset);
    // A missing file falls back to HTML with status 200, so check the type too.
    assert.doesNotMatch(response.headers.get('content-type') ?? '', /html/, asset);
    console.log(`ok ${asset}`);
  }
} finally {
  await server.close();
}
JS
echo "agent-check passed"
