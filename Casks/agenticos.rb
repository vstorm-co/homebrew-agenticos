cask "agenticos" do
  version "1.113.0"
  on_arm do
    sha256 "65215e2f535949bc1234e38246b7cc01a35f0882928b8fe0b4f922d6b022426d"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.113.0/AgenticOS_1.113.0_aarch64.dmg"
  end
  on_intel do
    sha256 "bea21796cb1a67cfdd42493209f9da50992afefac7ac7b08cd932680764594ec"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.113.0/AgenticOS_1.113.0_x64.dmg"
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
