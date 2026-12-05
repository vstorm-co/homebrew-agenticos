cask "agenticos" do
  version "1.109.1"
  on_arm do
    sha256 "16f4d552dd48c3f538d6af661ba2b271124b1437bb9e1bf8af00f9755348b668"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.109.1/AgenticOS_1.109.1_aarch64.dmg"
  end
  on_intel do
    sha256 "940752c7959ef4c52179054d335e49c3a924d8d41f21a9dcfcb6f4506191aade"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.109.1/AgenticOS_1.109.1_x64.dmg"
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
