cask "monwake" do
  version "1.4.1"
  sha256 "e47317d834af5c8c5cab126c6aa25708f0fa3dd411fec3a7dd6fedb17ad32e04"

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
