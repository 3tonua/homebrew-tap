cask "leftoken" do
  version "0.2.0"
  sha256 "8e435b55c769f6bee6e06b4faf5e8b6126abe5dce05fd0cf204181c064fd72cd"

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
