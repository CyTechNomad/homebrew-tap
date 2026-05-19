class Crabmail < Formula
  desc "Terminal-based email client written in Rust"
  homepage "https://github.com/CyTechNomad/crabmail"
  version "0.1.0"

  on_macos do
    on_arm do
      url "https://github.com/CyTechNomad/crabmail/releases/download/v#{version}/crabmail-darwin-arm64.tar.gz"
      sha256 "REPLACE_WITH_ACTUAL_SHA256"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/CyTechNomad/crabmail/releases/download/v#{version}/crabmail-linux-amd64.tar.gz"
      sha256 "REPLACE_WITH_ACTUAL_SHA256"
    end
  end

  def install
    bin.install "crabmail"
  end

  test do
    assert_match "crabmail", shell_output("#{bin}/crabmail --help 2>&1", 1)
  end
end
