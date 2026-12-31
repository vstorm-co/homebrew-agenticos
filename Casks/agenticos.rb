cask "agenticos" do
  version "1.136.0"
  on_arm do
    sha256 "5f42dabeae03245536da25f68c4ff214e71d66706ba068ba8a4482544eea4113"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.136.0/AgenticOS_1.136.0_aarch64.dmg"
  end
  on_intel do
    sha256 "4bda2ace0d84fe64d0ebc2eeec7c6a1aaff919f5186768c8f1062fde40259318"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.136.0/AgenticOS_1.136.0_x64.dmg"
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
