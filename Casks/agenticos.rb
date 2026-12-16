cask "agenticos" do
  version "1.126.0"
  on_arm do
    sha256 "908a5633fba469f1ba0fedd259f609c294625a6766726eaf8407ed5c4837b2d6"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.126.0/AgenticOS_1.126.0_aarch64.dmg"
  end
  on_intel do
    sha256 "c5edac4e8cf295a6c62d727994eb6900695675f1e7ce4730da83991081a1d889"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.126.0/AgenticOS_1.126.0_x64.dmg"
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
