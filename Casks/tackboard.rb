cask "tackboard" do
  version "0.3.0"
  sha256 "f6a09e96e3258adb3ec2efacb79003ce484a02f28b40296c371fbf5ebc1bdc4b"

  url "https://github.com/Abyssinia-Labs/tackboard/releases/download/v#{version}/Tackboard.zip"
  name "Tackboard"
  desc "Design canvas that coding agents draw on and you comment on"
  homepage "https://tackboard.sh/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Tackboard.app"

  uninstall launchctl: "dev.abyssinia.tackboard",
            quit:      "dev.abyssinia.Tackboard.mac"

  # Your designs are in ~/Library/Application Support/Tackboard. They are your
  # work, so they stay, also with --zap.
  zap trash: [
    "~/Library/Caches/dev.abyssinia.Tackboard.mac",
    "~/Library/HTTPStorages/dev.abyssinia.Tackboard.mac",
    "~/Library/Preferences/dev.abyssinia.Tackboard.mac.plist",
    "~/Library/Saved Application State/dev.abyssinia.Tackboard.mac.savedState",
    "~/Library/WebKit/dev.abyssinia.Tackboard.mac",
  ]

  caveats <<~EOS
    Tackboard draws through your coding agents. Open it once and tick the ones
    you use. After an upgrade, open it once more, so that agents can reach it.
  EOS
end
