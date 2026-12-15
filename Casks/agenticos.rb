cask "agenticos" do
  version "1.123.2"
  on_arm do
    sha256 "901562f3d89752306eef07656f4e8a6c5e28634bdd0a8e1807f1d54bf29e261d"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.123.2/AgenticOS_1.123.2_aarch64.dmg"
  end
  on_intel do
    sha256 "972b5a2618ac984532848954215d0385c4ffd4b0523d9d87d5c2b7744a9a14da"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.123.2/AgenticOS_1.123.2_x64.dmg"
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
