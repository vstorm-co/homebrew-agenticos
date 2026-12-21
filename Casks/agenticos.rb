cask "agenticos" do
  version "1.131.0"
  on_arm do
    sha256 "0bb0cd7fc27b287db0d5210c25eb6f59382e9a35bb6a9e65ec0ae9992b9a6f06"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.131.0/AgenticOS_1.131.0_aarch64.dmg"
  end
  on_intel do
    sha256 "389563bc31972e14fc66d151b9d1e9230e48e47303cfc420cfa1796f0cc4bb10"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.131.0/AgenticOS_1.131.0_x64.dmg"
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
