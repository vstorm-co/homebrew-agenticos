cask "agenticos" do
  version "1.111.0"
  on_arm do
    sha256 "d5ddf9e7a9d2da775aabbd0a32b6408614cd1c4bdb9e32cb11ecd01b0cfbd553"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.111.0/AgenticOS_1.111.0_aarch64.dmg"
  end
  on_intel do
    sha256 "c853ed83223c688e669ffe201ec4230214f8cc7324cd45e2be25710b3ea5dfd9"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.111.0/AgenticOS_1.111.0_x64.dmg"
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
