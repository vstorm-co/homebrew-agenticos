cask "agenticos" do
  version "1.129.0"
  on_arm do
    sha256 "bf5f54748ed9670fd3f1aa6a7ecde2b7727a2a49ef5bf8447fd29e06c645ddae"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.129.0/AgenticOS_1.129.0_aarch64.dmg"
  end
  on_intel do
    sha256 "51cf72052776bd684ed8f15c1d6172f380c30386404d837d84ba942ed5e887b7"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.129.0/AgenticOS_1.129.0_x64.dmg"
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
