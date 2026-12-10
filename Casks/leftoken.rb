cask "leftoken" do
  version "0.4.1"
  sha256 "004e3d3dea3536f4acf5996066381fb2a08965c3e8776a0649bfcd12c4f63034"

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
