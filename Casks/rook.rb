cask "rook" do
  version "0.18.0"
  sha256 "bec36bb6840921770b5770a8ea05edd402254fe566d23629d02b272df0a8a654"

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
