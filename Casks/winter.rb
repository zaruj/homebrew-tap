cask "winter" do
  version "0.1.0"
  sha256 "1e39919d70e949691f7583715e858bb84612e5e4706a9638467bc308963408f5"

  url "https://github.com/zaruj/homebrew-tap/releases/download/winter-v#{version}/winter_#{version}_universal.dmg"
  name "winter"
  desc "Desktop console for AWS, Kubernetes, GitHub and containers"
  homepage "https://github.com/zaruj/homebrew-tap"

  app "winter.app"

  # Ad-hoc signed, not notarized: without this macOS refuses to open it the first time.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/winter.app"]
  end

  zap trash: [
    "~/.config/winter",
    "~/Library/Caches/dev.sarut.winter",
    "~/Library/WebKit/dev.sarut.winter",
  ]
end
