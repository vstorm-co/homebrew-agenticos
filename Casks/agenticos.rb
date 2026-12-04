cask "agenticos" do
  version "1.107.0"
  on_arm do
    sha256 "432516293304ff7bd7cfc3c4af7e5cd4796795ed8eaba603187c7b576a9d6cf5"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.107.0/AgenticOS_1.107.0_aarch64.dmg"
  end
  on_intel do
    sha256 "37cf6f87fe6eb09f75ab77d0394e2de4a475b37502bbd301862bcf8b86caf3d6"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.107.0/AgenticOS_1.107.0_x64.dmg"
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
