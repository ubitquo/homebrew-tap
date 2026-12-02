cask "rook" do
  version "0.15.1"
  sha256 "8a19ff063f52d8c238c60e1e45ff947d4d062a27d5e6e552614120d9cc6706be"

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
