cask "devx" do
  version "3.2.7"

  on_arm do
    sha256 "5971615d101b690968d64168d50b0e27ad5524529dc8c7688f130cebe192532b"
    url "https://github.com/rick-works/devx/releases/download/v#{version}/DevX_#{version}_aarch64.dmg"
  end
  on_intel do
    sha256 "25157c05f78ce514df8af04acf7221fad6b9a5f6e1f1f4a64bb4822114a9194e"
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
