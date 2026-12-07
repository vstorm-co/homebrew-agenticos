cask "agenticos" do
  version "1.112.0"
  on_arm do
    sha256 "3e074e145e6ce25a48f8cf37c6caa76f4a3d02c046e0442cbed625e4face2a00"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.112.0/AgenticOS_1.112.0_aarch64.dmg"
  end
  on_intel do
    sha256 "37809b99075544327659b5367f5940f6a9f019f1d51325455cb9e8e5cbc19764"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.112.0/AgenticOS_1.112.0_x64.dmg"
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
