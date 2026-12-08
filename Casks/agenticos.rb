cask "agenticos" do
  version "1.114.0"
  on_arm do
    sha256 "8fedf9f505c860a618e11789f4f855ff1861ca92df697dd03680ff71ba36bfa8"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.114.0/AgenticOS_1.114.0_aarch64.dmg"
  end
  on_intel do
    sha256 "6b76fb830d3cc85c30600967763d27e298d7a40ceffc927d5c7a129f5550ea2e"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.114.0/AgenticOS_1.114.0_x64.dmg"
  end
  name "AgenticOS"
  desc "Build, run and govern your company's AI agents"
  homepage "https://github.com/vstorm-co/agenticos"
  app "AgenticOS.app"

  # The release is signed but not notarized, so Gatekeeper would refuse the
  # quarantined copy Homebrew leaves behind.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/AgenticOS.app"]
  end
end
