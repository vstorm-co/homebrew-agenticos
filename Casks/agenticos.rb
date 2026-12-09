cask "agenticos" do
  version "1.117.0"
  on_arm do
    sha256 "9d4bc5c0af3cf5fbd930f5040d7aa5d4e3de4efc224ac98f208470f51cfc7fe5"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.117.0/AgenticOS_1.117.0_aarch64.dmg"
  end
  on_intel do
    sha256 "5474b0d9415356af20cfa821356aa75b572769b29eaea891373c07d348a67ad7"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.117.0/AgenticOS_1.117.0_x64.dmg"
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
