cask "agenticos" do
  version "1.128.0"
  on_arm do
    sha256 "0c0bcc6af7a8919ab886ffbf3c288fe6c11e659b634f9ad80865955e01762f81"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.128.0/AgenticOS_1.128.0_aarch64.dmg"
  end
  on_intel do
    sha256 "4a00bc05a935f653ff760cfc82bdca20f2b47d6023722faf395edec092701519"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.128.0/AgenticOS_1.128.0_x64.dmg"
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
