cask "agenticos" do
  version "1.121.0"
  on_arm do
    sha256 "f61a066b0a5976c15c56ac83862073baafd43051d96ec64a91c1c3edeca784fb"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.121.0/AgenticOS_1.121.0_aarch64.dmg"
  end
  on_intel do
    sha256 "75e7f5ef529d8e6cf34f78c2543682d96296c7773dc68b9de3e1d19031802be4"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.121.0/AgenticOS_1.121.0_x64.dmg"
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
