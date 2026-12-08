cask "davish" do
  version "1.16.0"
  sha256 "651e2b0b1f58dfd5c8f576fce29776e3668d4b2b5193020f771698acfa6f7d42"

  url "https://github.com/2hjaito/davish/releases/download/v#{version}/Davish-v#{version}-macos-universal.zip"
  name "Davish"
  desc "SSH client with an OS-like desktop for managing Linux servers"
  homepage "https://github.com/2hjaito/davish"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "Davish.app"

  # The app is not signed yet, so macOS would block the first start. A plain
  # postflight runs on every Homebrew; the newer postflight_steps does not.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Davish.app"]
  end

  zap trash: [
    "~/Library/Application Support/Davish",
    "~/Library/Caches/Davish",
  ]
end
