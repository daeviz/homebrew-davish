cask "davish" do
  version "1.15.3"
  sha256 "67e91001e20b28f9f10e3decebc5e93c5bc0b7d9db314eb423eb693e16966b05"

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
