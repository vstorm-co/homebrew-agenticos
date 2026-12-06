cask "agenticos" do
  version "1.110.0"
  on_arm do
    sha256 "da53d7cbcaf8b17342e59d08d8e3b998ffa350ae52494fc6c5b660869d522ca4"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.110.0/AgenticOS_1.110.0_aarch64.dmg"
  end
  on_intel do
    sha256 "6a4fbe1626b2160a8c56c28acfb513133b075ddaa464153298cb067a79aff407"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.110.0/AgenticOS_1.110.0_x64.dmg"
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
