cask "agenticos" do
  version "1.104.0"
  on_arm do
    sha256 "517142b94532881240307ba2d2478534fa927aa83ead67b3d16d1f551ab75042"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.104.0/AgenticOS_1.104.0_aarch64.dmg"
  end
  on_intel do
    sha256 "221e1de9431cc5beacce900bab8248f70b246634271c8a395be402ba23f62522"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.104.0/AgenticOS_1.104.0_x64.dmg"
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
