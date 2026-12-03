cask "agenticos" do
  version "1.105.0"
  on_arm do
    sha256 "9436edb3a243a433314a1dc60e1ccc1d3b67959a44691fc3422ca4aaf6ab2dbd"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.105.0/AgenticOS_1.105.0_aarch64.dmg"
  end
  on_intel do
    sha256 "5440dbdf2a97c6efbef80cb584d45c1b390527ef0a3b7589c6a9782c7b6beffc"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.105.0/AgenticOS_1.105.0_x64.dmg"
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
