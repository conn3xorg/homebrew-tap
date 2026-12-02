# Made by scripts/stable-channel.sh in conn3xorg/conn3x from the cask of this release. DO NOT EDIT.
cask "conn3x@stable" do
  version "0.33.0"

  on_macos do
    on_arm do
      sha256 "cad24ef73d7d570160a25b643114dd66ad196a8c74af15f5d20598a5b71b78da"
      url "https://github.com/conn3xorg/conn3x/releases/download/v#{version}/conn3x_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "ba0e3caac99306246cd9fdc4c2e953a919658cb5e68035f5552fd9e5fe858aa8"
      url "https://github.com/conn3xorg/conn3x/releases/download/v#{version}/conn3x_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "d3d3af3a906cd792345a7113cd76389686df32f195b8de7e508bec9378f49f38"
      url "https://github.com/conn3xorg/conn3x/releases/download/v#{version}/conn3x_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "bd1dec625e67a5945b85c8c24b92ff4a904aca05d2c30e95ab548ac685e84a58"
      url "https://github.com/conn3xorg/conn3x/releases/download/v#{version}/conn3x_#{version}_linux_amd64.tar.gz"
    end
  end

  name "conn3x"
  desc "One plan for your cloud and the servers it creates."
  homepage "https://conn3x.org"

  livecheck do
    skip "Auto-generated on release."
  end

  conflicts_with cask: "conn3x"

  binary "conn3x"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}/conn3x"]
  end

  zap :not_required
end
