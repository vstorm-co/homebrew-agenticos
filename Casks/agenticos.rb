cask "agenticos" do
  version "1.103.0"
  on_arm do
    sha256 "a995ea7211a56d17af80b34e6bbf2dfd79881ccc24d3414bcfb2f53c3e667478"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.103.0/AgenticOS_1.103.0_aarch64.dmg"
  end
  on_intel do
    sha256 "6e18cc51f24c99459faa21467b5f91b2b66587e1237c2aa70a5995bcbd13cfd0"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.103.0/AgenticOS_1.103.0_x64.dmg"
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
