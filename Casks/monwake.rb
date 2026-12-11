cask "monwake" do
  version "1.7.0"
  sha256 "9d5936761a0d95113b3f887ed5dc4c7e8cd1895dcccaf49c6a2dc45e9dc53355"

  url "https://github.com/yahoohung/MonWake/releases/download/v#{version}/MonWake-#{version}-arm64.dmg"
  name "MonWake"
  desc "Manage external displays using monitor power status"
  homepage "https://github.com/yahoohung/MonWake"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "MonWake.app"

  uninstall quit: "io.github.yahoohung.MonWake"

  zap trash: [
    "~/Library/Application Support/MonWake",
    "~/Library/Preferences/io.github.yahoohung.MonWake.plist",
  ]
end
