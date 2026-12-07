# Made by scripts/stable-channel.sh in conn3xorg/conn3x from the cask of this release. DO NOT EDIT.
cask "conn3x@stable" do
  version "0.47.0"

  on_macos do
    on_arm do
      sha256 "74b647a3f43be68b069540c6c07060fce35b9baf220e4295ce5108fd18efb5ee"
      url "https://github.com/conn3xorg/conn3x/releases/download/v#{version}/conn3x_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "4d08f501708ef4a93ecc0b06f5331cfd63dccc390b76f1faf401aa6b226b3fbf"
      url "https://github.com/conn3xorg/conn3x/releases/download/v#{version}/conn3x_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "6b4c3a299b3ae79a08cad9e4210660469b4a59438790964391a4247b6edc8ce0"
      url "https://github.com/conn3xorg/conn3x/releases/download/v#{version}/conn3x_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "7451c2a2adfe766b79e40343bbb5ca65806e21b4e7edc76fda0132410d3e0272"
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
