cask "agenticos" do
  version "1.139.0"
  on_arm do
    sha256 "11ec9efae605ea958a2c0c98ec87464ae49932fe692048ac45ab9397cb24c25f"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.139.0/AgenticOS_1.139.0_aarch64.dmg"
  end
  on_intel do
    sha256 "3a2b400019fa334b4f98cfb7457081061a584ca8c8000fb33a7b6e19d7f7e9d8"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.139.0/AgenticOS_1.139.0_x64.dmg"
  end
  name "AgenticOS"
  desc "Build, run and govern your company's AI agents"
  homepage "https://github.com/vstorm-co/agenticos"
  app "AgenticOS.app"

  # Releases are notarized, which Gatekeeper accepts with the quarantine flag set;
  # clearing it keeps a release built in the self-signed fallback mode openable.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/AgenticOS.app"]
  end
end
