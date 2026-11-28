cask "agenticos" do
  version "1.96.0"
  on_arm do
    sha256 "3d487c7491b3f692f9d2dc54317ff73de64600dff9c279f50cc0f32bf47c5625"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.96.0/AgenticOS_1.96.0_aarch64.dmg"
  end
  on_intel do
    sha256 "5bd15b3327b7b7329d5fe2a26e03046d0c4e3492b81dc1db3b3accd92126b438"
    url "https://github.com/vstorm-co/agenticos/releases/download/v1.96.0/AgenticOS_1.96.0_x64.dmg"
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
