cask "agenticos" do
  version "1.123.1"
  on_arm do
    sha256 "ed2471600323a07032c991a603d974727d6302570395bab272b1ac93ca5ef0ff"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.123.1/AgenticOS_1.123.1_aarch64.dmg"
  end
  on_intel do
    sha256 "f8f449546bd29eca1cb12224705f9a7f503a80a408ac54e2562f5f7fbaf02700"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.123.1/AgenticOS_1.123.1_x64.dmg"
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
