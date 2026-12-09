cask "agenticos" do
  version "1.118.1"
  on_arm do
    sha256 "b0ca91fddafc95ddc81b1f8c4d380ed66f2883ed28baa3d147b588e3b5aed56e"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.118.1/AgenticOS_1.118.1_aarch64.dmg"
  end
  on_intel do
    sha256 "944335809d86fb16a0904335d4359185c7ec8073a795c85f76a37dd414552ca7"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.118.1/AgenticOS_1.118.1_x64.dmg"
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
