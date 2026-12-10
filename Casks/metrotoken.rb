cask "metrotoken" do
  version "0.1.0"
  sha256 "a00770e9d4abb779baa862ce7ef95436fe4cb085cb5986bc90a66495560fa276"

  url "https://github.com/3tonua/metrotoken/releases/download/v#{version}/Metrotoken-#{version}.zip"
  name "Metrotoken"
  desc "Menu bar rings for AI coding tool limits (Claude, Codex, Antigravity)"
  homepage "https://github.com/3tonua/metrotoken"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "Metrotoken.app"

  uninstall quit: "com.3tonua.metrotoken"

  zap trash: "~/Library/Preferences/com.3tonua.metrotoken.plist"
end
