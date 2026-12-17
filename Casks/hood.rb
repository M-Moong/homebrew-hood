# 초안: 다음 릴리스의 CI가 version·sha256을 채운다. 그 전에는 설치되지 않는다.
cask "hood" do
  version "0.2.0"
  sha256 "e34d8f7788e0c72c3dc8d64927889da8245853939247d85794de317655fff435"

  url "https://github.com/M-Moong/hood/releases/download/v#{version}/Hood_macOS.dmg"
  name "Hood"
  desc "Terminal basics learning app for hacking beginners"
  homepage "https://github.com/M-Moong/hood"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on :macos

  app "Hood.app"

  zap trash: [
    "~/Library/Application Support/app.hood.desktop",
    "~/Library/Caches/app.hood.desktop",
    "~/Library/Logs/app.hood.desktop",
    "~/Library/Preferences/app.hood.desktop.plist",
    "~/Library/WebKit/app.hood.desktop",
  ]
end
