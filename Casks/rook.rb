cask "rook" do
  version "1.0.1"
  sha256 "6662ec014e3ae85703ca9b1744b016523bbf681c29fa681d9186b9df8cb8aee7"

  url "https://github.com/ubitquo/rook-releases/releases/download/v#{version}/Rook-#{version}.dmg"
  name "Rook"
  desc "Puts Spaces on a grid with keyboard moves and a menu bar number"
  homepage "https://rookspaces.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Rook.app"

  uninstall quit: "com.ubitquo.rook"

  zap trash: [
    "~/.config/rook",
    "~/Library/Application Support/com.ubitquo.tally/rook.json",
    "~/Library/Caches/com.ubitquo.rook",
    "~/Library/HTTPStorages/com.ubitquo.rook",
    "~/Library/Logs/Rook",
    "~/Library/Preferences/com.ubitquo.rook.plist",
  ]
end
