cask "agenticos" do
  version "1.135.0"
  on_arm do
    sha256 "5686e28b02737a65b35e749e6325393613fc9e496df9c95c75ac8ac877e112a6"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.135.0/AgenticOS_1.135.0_aarch64.dmg"
  end
  on_intel do
    sha256 "89a7ac2e4248ac21eb6145e4918ba1dbeb922cce7fc8b0999eaa4caea0a2ddd7"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.135.0/AgenticOS_1.135.0_x64.dmg"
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
