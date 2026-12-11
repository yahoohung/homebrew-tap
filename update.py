import hashlib
import json
from pathlib import Path
import re
import urllib.request

repo = "yahoohung/MonWake"
with urllib.request.urlopen(f"https://api.github.com/repos/{repo}/releases/latest", timeout=30) as response:
    release = json.load(response)

tag = release["tag_name"]
if not re.fullmatch(r"v[0-9]+\.[0-9]+\.[0-9]+", tag):
    raise ValueError("Expected a stable release tag")
version = tag[1:]
filename = f"MonWake-{version}-arm64.dmg"
asset = next(item for item in release["assets"] if item["name"] == filename)
url = f"https://github.com/{repo}/releases/download/{tag}/{filename}"
if asset["browser_download_url"] != url:
    raise ValueError("Unexpected download location")
cask = Path("Casks/monwake.rb")
if cask.exists() and f'version "{version}"' in cask.read_text():
    print("Already current")
    raise SystemExit(0)
with urllib.request.urlopen(url, timeout=60) as response:
    digest = hashlib.file_digest(response, "sha256").hexdigest()
if asset.get("digest") != "sha256:" + digest:
    raise ValueError("DMG digest mismatch")
cask.write_text(f'''cask "monwake" do
  version "{version}"
  sha256 "{digest}"

  url "https://github.com/yahoohung/MonWake/releases/download/v#{{version}}/MonWake-#{{version}}-arm64.dmg"
  name "MonWake"
  desc "Manage external displays using monitor power status"
  homepage "https://github.com/yahoohung/MonWake"

  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  app "MonWake.app"

  uninstall quit: "io.github.yahoohung.MonWake"

  zap trash: [
    "~/Library/Application Support/MonWake",
    "~/Library/Preferences/io.github.yahoohung.MonWake.plist",
  ]
end
''')
