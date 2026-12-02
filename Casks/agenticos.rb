cask "agenticos" do
  version "1.102.3"
  on_arm do
    sha256 "2d15b0acf2434f7bb6185646bcdfeaafe181e111c21f898cdb58f4fbfe301d42"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.102.3/AgenticOS_1.102.3_aarch64.dmg"
  end
  on_intel do
    sha256 "e1ac6c1382c35867bedf2b4b262a960d46c8f73f8ee731874d9e295a15822314"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.102.3/AgenticOS_1.102.3_x64.dmg"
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
