#!/usr/bin/env node
import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const FORMULA_DIR = path.resolve(__dirname, "..", "Formula");

const APPS = [
  {
    name: "testslim",
    className: "Testslim",
    repo: "yuga-hashimoto/testslim",
    desc: "Compress verbose test & build logs by 80-95% for AI coding agents",
    extraInstall: "",
  },
  {
    name: "mobcli",
    className: "Mobcli",
    repo: "yuga-hashimoto/mobcli",
    desc: "Token-efficient Android (ADB) & iOS Simulator CLI for AI coding agents",
    extraInstall: '\n    pkgshare.install "SKILL.md" if File.exist?("SKILL.md")',
  },
];

const headers = {
  "User-Agent": "yuga-hashimoto-homebrew-tap-sync",
  Accept: "application/vnd.github+json",
};
if (process.env.GITHUB_TOKEN) {
  headers.Authorization = `Bearer ${process.env.GITHUB_TOKEN}`;
}

async function fetchJSON(url) {
  const res = await fetch(url, { headers });
  if (!res.ok) throw new Error(`HTTP ${res.status} for ${url}`);
  return res.json();
}

async function fetchText(url) {
  const res = await fetch(url, { headers });
  if (!res.ok) throw new Error(`HTTP ${res.status} for ${url}`);
  return res.text();
}

function parseChecksums(text) {
  const map = {};
  for (const line of text.split(/\r?\n/)) {
    const m = line.trim().match(/^([a-f0-9]{64})\s+(.+)$/i);
    if (m) map[m[2].trim()] = m[1].toLowerCase();
  }
  return map;
}

function renderFormula(app, tag, ver, sums) {
  const req = (osName, arch) => {
    const file = `${app.name}_${ver}_${osName}_${arch}.tar.gz`;
    const sha = sums[file];
    if (!sha) throw new Error(`Missing checksum for ${file} in ${app.repo} ${tag}`);
    return {
      url: `https://github.com/${app.repo}/releases/download/${tag}/${file}`,
      sha,
    };
  };
  const darwinArm = req("darwin", "arm64");
  const darwinAmd = req("darwin", "amd64");
  const linuxArm = req("linux", "arm64");
  const linuxAmd = req("linux", "amd64");

  return `class ${app.className} < Formula
  desc "${app.desc}"
  homepage "https://github.com/${app.repo}"
  version "${ver}"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "${darwinArm.url}"
      sha256 "${darwinArm.sha}"
    else
      url "${darwinAmd.url}"
      sha256 "${darwinAmd.sha}"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "${linuxArm.url}"
      sha256 "${linuxArm.sha}"
    else
      url "${linuxAmd.url}"
      sha256 "${linuxAmd.sha}"
    end
  end

  def install
    bin.install "${app.name}"${app.extraInstall}
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/${app.name} --version")
  end
end
`;
}

for (const app of APPS) {
  const rel = await fetchJSON(`https://api.github.com/repos/${app.repo}/releases/latest`);
  const tag = rel.tag_name;
  const ver = tag.replace(/^v/, "");
  const asset = (rel.assets || []).find((a) => a.name === "checksums.txt");
  if (!asset) {
    console.warn(`Skipping ${app.name}: no checksums.txt in ${tag}`);
    continue;
  }
  const sumsText = await fetchText(asset.browser_download_url);
  const sums = parseChecksums(sumsText);
  const formula = renderFormula(app, tag, ver, sums);
  const outPath = path.join(FORMULA_DIR, `${app.name}.rb`);
  fs.writeFileSync(outPath, formula, "utf8");
  console.log(`Synced ${app.name} -> ${tag}`);
}
