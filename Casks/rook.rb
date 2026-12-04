cask "rook" do
  version "0.17.1"
  sha256 "5f4660211be014c168420270bd20ff9cd274dee2cfa348e4e869deea09e849c4"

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
