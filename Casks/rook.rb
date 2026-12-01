cask "rook" do
  version "0.13.0"
  sha256 "48b9134901a27cb2c6ce32ae6c53b477bf7c73486c52cfda687fee9a1f55bff9"

  url "https://github.com/ubitquo/rook-releases/releases/download/v#{version}/Rook-#{version}.dmg"
  name "Rook"
  desc "Puts Spaces on a grid with keyboard moves and a menu bar number"
  homepage "https://rookspaces.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Rook.app"

  uninstall quit: "com.ubitquo.rook"

  zap trash: [
    "~/.config/rook",
    "~/Library/Logs/Rook",
    "~/Library/Preferences/com.ubitquo.rook.plist",
  ]
end
