cask "agenticos" do
  version "1.124.0"
  on_arm do
    sha256 "87ef5885c988642bdeb86d8718773e4d54a00411ba909e258261c17201491a37"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.124.0/AgenticOS_1.124.0_aarch64.dmg"
  end
  on_intel do
    sha256 "4f1297780b861fefd7b82af8fb5935b18bbeae86cc771e65cd49ed11cb61735d"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.124.0/AgenticOS_1.124.0_x64.dmg"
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
