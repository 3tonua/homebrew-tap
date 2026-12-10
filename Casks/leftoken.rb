cask "leftoken" do
  version "0.4.2"
  sha256 "b3b8752f1f7318640ac6fb8dfe8f0b69e588c43f4922b1f10d9c5667ef6b3e90"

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
