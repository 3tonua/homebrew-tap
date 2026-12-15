cask "leftoken" do
  version "0.5.1"
  sha256 "9302f1f9f7c46125d478c9500bde9dec223ceb536c562418ee627c2e09534f8b"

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

  zap trash: [
    "~/Library/Caches/com.3tonua.leftoken",
    "~/Library/HTTPStorages/com.3tonua.leftoken",
    "~/Library/HTTPStorages/com.3tonua.leftoken.binarycookies",
    "~/Library/Preferences/com.3tonua.leftoken.plist",
  ]
end
