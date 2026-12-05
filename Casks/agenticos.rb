cask "agenticos" do
  version "1.108.0"
  on_arm do
    sha256 "ab3a9908257164629f6b403aa0a6b6166a6394633aa6a62e5a3b884a940e49a8"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.108.0/AgenticOS_1.108.0_aarch64.dmg"
  end
  on_intel do
    sha256 "d28d75faec1c88a1d006b837442ef4842a7b267dc0ddad0897fddc8ed3cfd20d"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.108.0/AgenticOS_1.108.0_x64.dmg"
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
