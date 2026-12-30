cask "devx" do
  version "3.2.4"

  on_arm do
    sha256 "0ad558111d87105e21283756646c80758aba8cee3fe5cd9d45daf907caec928c"
    url "https://github.com/rick-works/devx/releases/download/v#{version}/DevX_#{version}_aarch64.dmg"
  end
  on_intel do
    sha256 "563985e6ef993020275e1db5a32d6f755a8d0cfd4b4cceb018de3f9c213f2dea"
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
