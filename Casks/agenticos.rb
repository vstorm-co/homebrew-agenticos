cask "agenticos" do
  version "1.109.0"
  on_arm do
    sha256 "2e265e5e5510d9c060d1d4f24ccbf53054badfc1db5f36e4301a4380f3e515f0"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.109.0/AgenticOS_1.109.0_aarch64.dmg"
  end
  on_intel do
    sha256 "8570287f58d8f567afb17f4b9e07351b8d62f969b47b5bae7ea04f200d5ad233"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.109.0/AgenticOS_1.109.0_x64.dmg"
  end
  name "AgenticOS"
  desc "Build, run and govern your company's AI agents"
  homepage "https://github.com/vstorm-co/agenticos"
  app "AgenticOS.app"

  # The release is signed but not notarized, so Gatekeeper would refuse the
  # quarantined copy Homebrew leaves behind.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/AgenticOS.app"]
  end
end
