cask "devx" do
  version "3.1.0"

  on_arm do
    sha256 "64a2c4bec85909bcb45b2849a115cd8feb0bf969a0539f4a2194360b80f883fd"
    url "https://github.com/rick-works/devx/releases/download/v#{version}/DevX_#{version}_aarch64.dmg"
  end
  on_intel do
    sha256 "8e7c7d7cf444e1567be5b67d18cf8a7dbb5fba28058770532ec8b3d007c43d3b"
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
