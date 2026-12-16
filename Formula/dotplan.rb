class Dotplan < Formula
  desc "Plain-text Carmack-style .plan CLI and read-only SSH server"
  homepage "https://dotplan.sh"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/iJustinCabral/dotplan/releases/download/v#{version}/dotplan-macos-aarch64.tar.gz"
      sha256 "476764e557d601ff76f0d6d0ed914254b5101a2a1270b034574055172a97aa0c"
    end

    on_intel do
      url "https://github.com/iJustinCabral/dotplan/releases/download/v#{version}/dotplan-macos-x86_64.tar.gz"
      sha256 "058fd220bc042dd020bc9b54186afb52c07f34a0b82df35a23130c6c1dd27014"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/iJustinCabral/dotplan/releases/download/v#{version}/dotplan-linux-aarch64.tar.gz"
      sha256 "d8b7b334634784162055d2ec8188cef2440f87e5981846506ce4885a62665d32"
    end

    on_intel do
      url "https://github.com/iJustinCabral/dotplan/releases/download/v#{version}/dotplan-linux-x86_64.tar.gz"
      sha256 "2cd6aac1e0248185e9438c31a1ab79487eaf63cd99429b3e069fda9e0b00481d"
    end
  end

  def install
    bin.install "dotplan"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dotplan --version")
  end
end
