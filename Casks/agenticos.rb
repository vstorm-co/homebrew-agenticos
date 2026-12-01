cask "agenticos" do
  version "1.102.0"
  on_arm do
    sha256 "ffc17330f09921c4b1d2a4c6d0f6d214ee77f6e65ff683f4949de97a6edfc890"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.102.0/AgenticOS_1.102.0_aarch64.dmg"
  end
  on_intel do
    sha256 "60baed418e22943f43be685847c6030f1a26580632361318f73ab3401f57ec4a"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.102.0/AgenticOS_1.102.0_x64.dmg"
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
