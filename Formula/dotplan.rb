class Dotplan < Formula
  desc "Plain-text Carmack-style .plan CLI and read-only SSH server"
  homepage "https://dotplan.sh"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/iJustinCabral/dotplan/releases/download/v#{version}/dotplan-macos-aarch64.tar.gz"
      sha256 "5475449f69e137c8e44820bfff4be9c9ac274ccfcc9e26aa6a51821fde8e1c06"
    end

    on_intel do
      url "https://github.com/iJustinCabral/dotplan/releases/download/v#{version}/dotplan-macos-x86_64.tar.gz"
      sha256 "2ff9a2c0cf5e80cd6e7a31232c381e862e78e55c6345117362fe526aded12d15"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/iJustinCabral/dotplan/releases/download/v#{version}/dotplan-linux-aarch64.tar.gz"
      sha256 "3e11605fc17c3d3e554f993860c6fe704e66c5dace49420ad641ae23ce8b79b7"
    end

    on_intel do
      url "https://github.com/iJustinCabral/dotplan/releases/download/v#{version}/dotplan-linux-x86_64.tar.gz"
      sha256 "7c871b43d99bb13f1679ef496ac615f1af27f80473ce2646d1a25a1270807440"
    end
  end

  def install
    bin.install "dotplan"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dotplan --version")
  end
end
