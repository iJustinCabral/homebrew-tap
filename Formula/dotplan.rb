class Dotplan < Formula
  desc "Plain-text Carmack-style .plan CLI and read-only SSH server"
  homepage "https://dotplan.sh"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/iJustinCabral/dotplan/releases/download/v#{version}/dotplan-macos-aarch64.tar.gz"
      sha256 "46027a29ce22c75ae50d225ea493a4b3570392b1641c601bac9b54b565acbd1d"
    end

    on_intel do
      url "https://github.com/iJustinCabral/dotplan/releases/download/v#{version}/dotplan-macos-x86_64.tar.gz"
      sha256 "4eb6c0a39406c0b0fce12bf2240d7c5afd1970ee049a983716f779f017fae765"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/iJustinCabral/dotplan/releases/download/v#{version}/dotplan-linux-aarch64.tar.gz"
      sha256 "d4990a9cf7bedb5a993b0362e073b110c5c71dfb6aa5e8046696d6bb06b162aa"
    end

    on_intel do
      url "https://github.com/iJustinCabral/dotplan/releases/download/v#{version}/dotplan-linux-x86_64.tar.gz"
      sha256 "ff0127699dd381afe149fd0486a5cbd7fefda1d1042c302f2dc8a3524b9011d5"
    end
  end

  def install
    bin.install "dotplan"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dotplan --version")
  end
end
