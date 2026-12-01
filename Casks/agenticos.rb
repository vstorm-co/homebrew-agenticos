cask "agenticos" do
  version "1.101.0"
  on_arm do
    sha256 "4db862744c9b792df741c5221253ef2674daba074f275d6736771920fe44dbc6"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.101.0/AgenticOS_1.101.0_aarch64.dmg"
  end
  on_intel do
    sha256 "fe34bd05b8cea3edcdeadcb08568c1d309fed761d56c9c67390da9f23033e930"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.101.0/AgenticOS_1.101.0_x64.dmg"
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
