cask "rook" do
  version "0.20.1"
  sha256 "a3d39b07d1ad960d060d72f753d1d683cf6b9b097a652281e2583ca5780d9242"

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
