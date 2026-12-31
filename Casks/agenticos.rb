cask "agenticos" do
  version "1.137.0"
  on_arm do
    sha256 "9be37e91bfcaaa3373c7d810f027e3e69628692acd4e32b676743138fa1fe326"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.137.0/AgenticOS_1.137.0_aarch64.dmg"
  end
  on_intel do
    sha256 "0c9d7207131f6350678f7d800861f3505ea227f8a62d39a07a41bf07f60f2613"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.137.0/AgenticOS_1.137.0_x64.dmg"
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
