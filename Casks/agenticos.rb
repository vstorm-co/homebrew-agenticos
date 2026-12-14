cask "agenticos" do
  version "1.123.0"
  on_arm do
    sha256 "61ebb0fb0308e837a5c45cd58febc3bf987bd65cfb75b76f54465ad5e9e8ebec"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.123.0/AgenticOS_1.123.0_aarch64.dmg"
  end
  on_intel do
    sha256 "63ecf9cec01b40a621b61578bc23c7ac1b055ef266722dca1217730d50c4194f"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.123.0/AgenticOS_1.123.0_x64.dmg"
  end
  name "AgenticOS"
  desc "Build, run and govern your company's AI agents"
  homepage "https://github.com/vstorm-co/agenticos"
  app "AgenticOS.app"

  # Releases are notarized, which Gatekeeper accepts with the quarantine flag set;
  # clearing it keeps a release built in the self-signed fallback mode openable.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/AgenticOS.app"]
  end
end
