cask "agenticos" do
  version "1.119.0"
  on_arm do
    sha256 "45cc3753802ac06e6bfea4616b1a929863934feb87b68955b452928826fcfa00"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.119.0/AgenticOS_1.119.0_aarch64.dmg"
  end
  on_intel do
    sha256 "65c353ad5571df194110e9aee318da0ab115dc42526df125a0e05386e3ac1d11"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.119.0/AgenticOS_1.119.0_x64.dmg"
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
