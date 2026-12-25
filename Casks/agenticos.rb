cask "agenticos" do
  version "1.134.0"
  on_arm do
    sha256 "7c1579acfaa865af9887fbd546e178d7ece396ee108526c57d66ce7ab1b36cc8"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.134.0/AgenticOS_1.134.0_aarch64.dmg"
  end
  on_intel do
    sha256 "81d4848d3c6b7781ebfb69731573253811d7f37da6bc5d18a64cf26064cc40a9"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.134.0/AgenticOS_1.134.0_x64.dmg"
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
