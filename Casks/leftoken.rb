cask "leftoken" do
  version "0.3.0"
  sha256 "47ab88453e324d6afcbe4c80345f68161ea3439e9e12476b0d5cb07a8456c7a0"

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
