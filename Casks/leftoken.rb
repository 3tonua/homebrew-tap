cask "leftoken" do
  version "0.6.1"
  sha256 "5739194a2e7736cdc57a8c8dcbc1bfa7654759e88ff599ea9feed9ced0e1fe4c"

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
