cask "agenticos" do
  version "1.103.1"
  on_arm do
    sha256 "e5dcaf951198e05d8f537bbdf41444bb56b11b35cab6c4085239104c669de66b"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.103.1/AgenticOS_1.103.1_aarch64.dmg"
  end
  on_intel do
    sha256 "f49afb9687dbdf7e790b8a832fc678061f9029168e6d3d2a6dbc6542f726109b"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.103.1/AgenticOS_1.103.1_x64.dmg"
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
