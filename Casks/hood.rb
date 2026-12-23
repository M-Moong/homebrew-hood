# 초안: 다음 릴리스의 CI가 version·sha256을 채운다. 그 전에는 설치되지 않는다.
cask "hood" do
  version "1.2.0"
  sha256 "6a644d84265d801700a12cf1543ecf7fca4e77423dac7b1070ce80454ef36b50"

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
