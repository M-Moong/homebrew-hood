# 초안: 다음 릴리스의 CI가 version·sha256을 채운다. 그 전에는 설치되지 않는다.
cask "hood" do
  version "1.1.0"
  sha256 "14c20f19c25757634b8ae2f27972dbe0b581f2c985355fe272c2cb12d1de74a8"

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
