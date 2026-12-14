cask "agenticos" do
  version "1.122.0"
  on_arm do
    sha256 "66da45833924908090ba9820f6a4c0eaf08ded17e6b048aa2915b18c37c80b60"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.122.0/AgenticOS_1.122.0_aarch64.dmg"
  end
  on_intel do
    sha256 "1ae457712e1a6b3cf5d9165dddcf7f7991ea99187cbfd19c2974e0cf2ba5b353"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.122.0/AgenticOS_1.122.0_x64.dmg"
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
