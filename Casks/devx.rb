cask "devx" do
  version "3.2.5"

  on_arm do
    sha256 "ac5c08de0051c079eb1696c513fd176d8de8363281cd1dc05763d0b02a8bb992"
    url "https://github.com/rick-works/devx/releases/download/v#{version}/DevX_#{version}_aarch64.dmg"
  end
  on_intel do
    sha256 "c5c748717354ff04786215f06662f04d20d014b68b166a80c56aebda4102fc63"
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
