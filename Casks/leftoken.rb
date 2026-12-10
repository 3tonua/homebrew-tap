cask "leftoken" do
  version "0.3.1"
  sha256 "ae263e7ade4c3bac64c31717f06f67f6cf03d550f5fd73c5635a9aa6605e82aa"

  url "https://github.com/3tonua/leftoken/releases/download/v#{version}/Leftoken-#{version}.zip"
  name "Leftoken"
  desc "Menu bar rings for AI coding tool limits (Claude, Codex, Antigravity)"
  homepage "https://github.com/3tonua/leftoken"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Leftoken.app"

  uninstall quit: "com.3tonua.leftoken"

  zap trash: "~/Library/Preferences/com.3tonua.leftoken.plist"
end
