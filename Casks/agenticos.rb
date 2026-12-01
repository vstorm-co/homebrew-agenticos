cask "agenticos" do
  version "1.102.1"
  on_arm do
    sha256 "cf40f94325b7668ef6d4fd4554e455d3b99b28415ec6f8775dc40d8b1eff2fc2"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.102.1/AgenticOS_1.102.1_aarch64.dmg"
  end
  on_intel do
    sha256 "d6f409d1409cfcde045d09f57ed01793e4caf2a91b81d183518ed183f7a8bf5c"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.102.1/AgenticOS_1.102.1_x64.dmg"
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
