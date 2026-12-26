class Dotplan < Formula
  desc "Plain-text Carmack-style .plan CLI and read-only SSH server"
  homepage "https://dotplan.sh"
  version "0.9.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/iJustinCabral/dotplan/releases/download/v#{version}/dotplan-macos-aarch64.tar.gz"
      sha256 "35a5006b2bed134b07d2d8eb35b3bbe9e36e20633c6789133113a3afbcb7daf1"
    end

    on_intel do
      url "https://github.com/iJustinCabral/dotplan/releases/download/v#{version}/dotplan-macos-x86_64.tar.gz"
      sha256 "4b045aa913165097474a3d52d9d83d09642169464b3939693540dc7aa96e0063"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/iJustinCabral/dotplan/releases/download/v#{version}/dotplan-linux-aarch64.tar.gz"
      sha256 "a0bf95e539c1f90b56d41e51908efc61d0530b97b5a6cfd5017e4b1171c0e391"
    end

    on_intel do
      url "https://github.com/iJustinCabral/dotplan/releases/download/v#{version}/dotplan-linux-x86_64.tar.gz"
      sha256 "8f56227912053496cdc7df3e82091cc0887a07ce808ff5a40190862bccf7a7c4"
    end
  end

  def install
    bin.install "dotplan"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dotplan --version")
  end
end
