class CrabmailAT0-1-1 < Formula
  desc "Terminal-based email client written in Rust"
  homepage "https://github.com/CyTechNomad/crabmail"
  version "0.1.1"

  on_macos do
    on_arm do
      url "https://github.com/CyTechNomad/crabmail/releases/download/v#{version}/crabmail-darwin-arm64.tar.gz"
      sha256 "3d084664bfb0a7890512226800fb6edca4149a2e8ba0eb0e478d377bdf87c44a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/CyTechNomad/crabmail/releases/download/v#{version}/crabmail-linux-amd64.tar.gz"
      sha256 "c43bcd1e4eb489c252a47f85dc70da97e155241302beeb38a07f971b3a84f7a0"
    end
  end

  def install
    bin.install "crabmail"
  end

  test do
    assert_match "crabmail", shell_output("#{bin}/crabmail --help 2>&1", 1)
  end
end
