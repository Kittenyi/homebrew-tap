cask "roster" do
  version "1.3.2"
  sha256 "c931490e9b3271b8e5c04e9d1c301d293f33291f03948896469ad03584c4a6cb"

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
