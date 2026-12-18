# Template for Team-Nifty-GmbH/homebrew-tap Formula/nuxhelp.rb. The release
# workflow (publish-direct) fills the @...@ placeholders and commits
# it to the tap. Change anything else here, never in the tap.
class Nuxhelp < Formula
  desc "Connect to machines running the nuxhelp app"
  homepage "https://team-nifty.com"
  version "0.8.1"

  base = "https://apt.team-nifty.com/downloads/nuxhelp-cli/nuxhelp-cli-0.8.1"
  on_macos do
    on_arm do
      url "#{base}-darwin-arm64.tar.gz"
      sha256 "5ac240e3b176ee3dad3e5f8d43ceb7125c2d803fb72919f4b7063bb7d010d723"
    end
    on_intel do
      url "#{base}-darwin-amd64.tar.gz"
      sha256 "bf4bdea38831daa6cdc835f42725a779fefe273e0d21866f2e5011404bc32674"
    end
  end
  on_linux do
    on_arm do
      url "#{base}-linux-arm64.tar.gz"
      sha256 "5fdd6b19f2f05ea0b899d23045cdc9b466139b687c04fddf492bed8fd2a65cad"
    end
    on_intel do
      url "#{base}-linux-amd64.tar.gz"
      sha256 "b80180d69ed13c9c9659ee6728ebb277673837733dd19cbf12d16975ae4abd4b"
    end
  end

  def install
    bin.install "nuxhelp"
  end

  test do
    assert_match "support tool", shell_output("#{bin}/nuxhelp --help 2>&1")
  end
end
