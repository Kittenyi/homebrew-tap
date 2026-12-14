cask "roster" do
  version "1.3.0"
  sha256 "9a1f554eb1589c923cc09f77bb48cdd7809c780dff72ff9923c6ac872178eceb"

  url "https://github.com/Kittenyi/roster/releases/download/v#{version}/roster_#{version}_arm64.dmg"
  name "册 Roster"
  desc "一枚停在桌面右下角的「册」字悬浮球，常驻全桌面与全屏应用上方，本地优先的 macOS 悬浮待办"
  homepage "https://github.com/Kittenyi/roster"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :big_sur"

  app "册.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/册.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Application Support/one.royi.roster",
    "~/Library/Caches/one.royi.roster",
    "~/Library/WebKit/one.royi.roster",
  ]
end
