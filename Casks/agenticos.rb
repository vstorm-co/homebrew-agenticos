cask "agenticos" do
  version "1.116.0"
  on_arm do
    sha256 "2fa85d81264d4019f8f7e13ef24fa84f3e413ca434ee58d4b285bf8ff3ce3b56"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.116.0/AgenticOS_1.116.0_aarch64.dmg"
  end
  on_intel do
    sha256 "b7f8d16ec090bfeff001edf1c0bc17ab26bdd44887809d65ba8db711a62db779"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.116.0/AgenticOS_1.116.0_x64.dmg"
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
