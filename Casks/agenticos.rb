cask "agenticos" do
  version "1.138.0"
  on_arm do
    sha256 "1160cc870ae494f2d78c5dfbc4df67182493ba3edcc859db6b0409841251d26e"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.138.0/AgenticOS_1.138.0_aarch64.dmg"
  end
  on_intel do
    sha256 "61bfcbdd8c43093b7b2c68da6fd67a58cc4c53c056c73ccc76f6e207683654f6"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.138.0/AgenticOS_1.138.0_x64.dmg"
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
