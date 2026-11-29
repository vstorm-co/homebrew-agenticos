cask "agenticos" do
  version "1.98.0"
  on_arm do
    sha256 "19d8f1d2672e9d8ee4aa452c4e657da3f0b4c2ef4adc5ee12db82d370ef5934d"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.98.0/AgenticOS_1.98.0_aarch64.dmg"
  end
  on_intel do
    sha256 "8dbc0a7d38fb755ed4af6301987578f33e7523d028083050e34893c646d978e1"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.98.0/AgenticOS_1.98.0_x64.dmg"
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
