class Dotplan < Formula
  desc "Plain-text Carmack-style .plan CLI and read-only SSH server"
  homepage "https://dotplan.sh"
  version "0.9.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/iJustinCabral/dotplan/releases/download/v#{version}/dotplan-macos-aarch64.tar.gz"
      sha256 "9eb1f5f9057aa5b444517359ae5a089bc76f5eb1aa2bfa2aaed40b4153d48642"
    end

    on_intel do
      url "https://github.com/iJustinCabral/dotplan/releases/download/v#{version}/dotplan-macos-x86_64.tar.gz"
      sha256 "a8cdf6609178f69e83282068a7a0e5ee1d4695caff83a3f4933d87cfc6b988f2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/iJustinCabral/dotplan/releases/download/v#{version}/dotplan-linux-aarch64.tar.gz"
      sha256 "76aa5dc80c1d7e72b240580c834ff45f5f7688470a28e69ae75b7456a1857f12"
    end

    on_intel do
      url "https://github.com/iJustinCabral/dotplan/releases/download/v#{version}/dotplan-linux-x86_64.tar.gz"
      sha256 "bd1530696d8babdac63aeaaaab3018ed1df820682fe9e95b60eceabfd9d740aa"
    end
  end

  def install
    bin.install "dotplan"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dotplan --version")
  end
end
