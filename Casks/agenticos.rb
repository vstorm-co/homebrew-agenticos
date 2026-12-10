cask "agenticos" do
  version "1.120.0"
  on_arm do
    sha256 "c8adf62488c3c6854d179a4aca057a9e5697f7f84f35092c0da1706b4cbfd170"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.120.0/AgenticOS_1.120.0_aarch64.dmg"
  end
  on_intel do
    sha256 "cc1b83ce77b8d737e6e87e51b96701956402e7132cbb3daec689ae146e3fb642"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.120.0/AgenticOS_1.120.0_x64.dmg"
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
