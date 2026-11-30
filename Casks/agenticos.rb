cask "agenticos" do
  version "1.100.0"
  on_arm do
    sha256 "c95ec4806750a4a7f61257aa95cd0e5f0d3f351dff5c2f5eba41b67e54022795"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.100.0/AgenticOS_1.100.0_aarch64.dmg"
  end
  on_intel do
    sha256 "cbe0c4360a488dcf0b7b12913fe10ae7d2e2f54b699541577884c05ae1df6456"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.100.0/AgenticOS_1.100.0_x64.dmg"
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
