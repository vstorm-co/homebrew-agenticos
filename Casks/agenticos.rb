cask "agenticos" do
  version "1.127.0"
  on_arm do
    sha256 "1e7c10d81e2108823eb8a53d8783a81457f79765216df3c116f7ab7741220e3b"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.127.0/AgenticOS_1.127.0_aarch64.dmg"
  end
  on_intel do
    sha256 "6d81ffb1e4cfe70d4a209d8fd8455605048e7be7234adba42f1b7a0f255ac000"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.127.0/AgenticOS_1.127.0_x64.dmg"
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
