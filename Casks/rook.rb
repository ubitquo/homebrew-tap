cask "rook" do
  version "1.0.0"
  sha256 "a2612bb2bac2a5d811e081bc8ab0e7969d2a525ad4c3908d62a77542a1c647f3"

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
