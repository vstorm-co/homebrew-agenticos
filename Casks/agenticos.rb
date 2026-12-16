cask "agenticos" do
  version "1.125.0"
  on_arm do
    sha256 "081deae5a8621fe9ed2a3a7adfe2faa8f9bc334446aad770e62fcdce029876d3"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.125.0/AgenticOS_1.125.0_aarch64.dmg"
  end
  on_intel do
    sha256 "290f9987c28aa5746995133ba18b99ab6069a4fcd637be033d2a137c32f62da0"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.125.0/AgenticOS_1.125.0_x64.dmg"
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
