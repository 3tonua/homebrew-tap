cask "leftoken" do
  version "0.1.1"
  sha256 "39f94c7e8d101efa100b14a4fb383fe6d8cf9d4092f594fbd96f8a4baaabb444"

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
