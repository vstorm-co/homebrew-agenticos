cask "agenticos" do
  version "1.97.0"
  on_arm do
    sha256 "e0d37a9dfca75ec556d7b7ba7be96a9997c79aaa45544519161807f0b29bf150"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.97.0/AgenticOS_1.97.0_aarch64.dmg"
  end
  on_intel do
    sha256 "ac6337330f091b9ee1f80e1f113cab14b7845d2aacaf1d63c880f4e50ad20ac2"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.97.0/AgenticOS_1.97.0_x64.dmg"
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
