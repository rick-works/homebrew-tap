cask "devx" do
  version "3.2.3"

  on_arm do
    sha256 "c61f6a66bf0d7b57bd67274e898fc8b0476cc8b42d93c032be3b72a4331d0bbc"
    url "https://github.com/rick-works/devx/releases/download/v#{version}/DevX_#{version}_aarch64.dmg"
  end
  on_intel do
    sha256 "cbab40fe46d4df77f73c400774017e8acf0eb86859ccc4e376ba0dfa54800f01"
    url "https://github.com/rick-works/devx/releases/download/v#{version}/DevX_#{version}_x64.dmg"
  end

  name "DevX"
  desc "Database client with AI: MySQL, PostgreSQL, Oracle, ClickHouse, Redis, MongoDB and more"
  homepage "https://www.dbmind.top/"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "DevX.app"

  zap trash: [
    "~/.devx",
    "~/Library/Application Support/com.devx.desktop",
    "~/Library/Caches/com.devx.desktop",
    "~/Library/Preferences/com.devx.desktop.plist",
  ]
end
