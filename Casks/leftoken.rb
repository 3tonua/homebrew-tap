cask "leftoken" do
  version "0.6.3"
  sha256 "1031f9f41509aab0aef8f68f6ec03bf6d2cc03f3b4195d93036d84d87acaf83f"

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
