cask "agenticos" do
  version "1.130.0"
  on_arm do
    sha256 "583c52e75f70e77c2e6458f1ff8a94eb6cab7a7571bfdc0f52021d71ca5bb3b3"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.130.0/AgenticOS_1.130.0_aarch64.dmg"
  end
  on_intel do
    sha256 "d4e2ad2be0796246cc45bdcfd9fb72e83a0929159e7371e7f32ccd6a9b7132bd"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.130.0/AgenticOS_1.130.0_x64.dmg"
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
