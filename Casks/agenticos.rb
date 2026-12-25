cask "agenticos" do
  version "1.133.0"
  on_arm do
    sha256 "836cd6045686f1acc859b120143d49982074e4d57a2702dc91d2e65fca100bc3"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.133.0/AgenticOS_1.133.0_aarch64.dmg"
  end
  on_intel do
    sha256 "04425d9d8a41b8fd142ae86148dc9f0fc8de71a2ca167c520967f0a5d624cb45"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.133.0/AgenticOS_1.133.0_x64.dmg"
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
