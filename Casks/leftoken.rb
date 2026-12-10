cask "leftoken" do
  version "0.3.2"
  sha256 "839b339d07e2596bc9353cb2dcaea6e4f2a7f8bf80765261cd87ecfec2865483"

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
