cask "agenticos" do
  version "1.106.0"
  on_arm do
    sha256 "90914570297a2d30dd84b54d83a0be230aefea00742f01d5bed351f026101aed"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.106.0/AgenticOS_1.106.0_aarch64.dmg"
  end
  on_intel do
    sha256 "7afb4163032f2a500c0f1b940cfe23694a106326905b46065980cdd9127b4c0b"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.106.0/AgenticOS_1.106.0_x64.dmg"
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
