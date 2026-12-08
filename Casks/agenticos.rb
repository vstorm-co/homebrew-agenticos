cask "agenticos" do
  version "1.115.0"
  on_arm do
    sha256 "8ee34e05a20ce92794ac3076cbce8788874f5c523d79492332b87e5c366aa825"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.115.0/AgenticOS_1.115.0_aarch64.dmg"
  end
  on_intel do
    sha256 "043524ab860369f6345b5b3329b4418f5b5ceee5956631a593f9d0eef6a22479"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.115.0/AgenticOS_1.115.0_x64.dmg"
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
