cask "agenticos" do
  version "1.132.0"
  on_arm do
    sha256 "e2d9b96358a8956df61aa7d83507aea5a1699e7fbd5af8cdd8247b096917fd94"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.132.0/AgenticOS_1.132.0_aarch64.dmg"
  end
  on_intel do
    sha256 "ef877c4e42ae0c7aa26cf7f9568f0352c85a486029eb40c163e5c65f6c340ec2"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.132.0/AgenticOS_1.132.0_x64.dmg"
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
