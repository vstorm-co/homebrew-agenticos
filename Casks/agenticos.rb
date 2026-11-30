cask "agenticos" do
  version "1.99.0"
  on_arm do
    sha256 "9d7199dadd10a8e571d52ed3b98ed58a72d0b98587c9efea74cb857875f316f0"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.99.0/AgenticOS_1.99.0_aarch64.dmg"
  end
  on_intel do
    sha256 "1e08afc8ee63ebe9af04d9bdd62ad7da3683a58db2e456b113fe6855d09b1eac"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.99.0/AgenticOS_1.99.0_x64.dmg"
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
