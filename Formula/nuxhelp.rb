# Template for Team-Nifty-GmbH/homebrew-tap Formula/nuxhelp.rb. The release
# workflow (publish-direct) fills the @...@ placeholders and commits
# it to the tap. Change anything else here, never in the tap.
class Nuxhelp < Formula
  desc "Connect to machines running the nuxhelp app"
  homepage "https://team-nifty.com"
  version "0.8.4"

  base = "https://apt.team-nifty.com/downloads/nuxhelp-cli/nuxhelp-cli-0.8.4"
  on_macos do
    on_arm do
      url "#{base}-darwin-arm64.tar.gz"
      sha256 "7010d0cd5b12821e82a163a73b0dee50e70b75a4abefd9a3f3a2ff96c12d2b26"
    end
    on_intel do
      url "#{base}-darwin-amd64.tar.gz"
      sha256 "2933a3891f2c50a4e880812f0010849eca792ba8b44266032bcad7aff371221e"
    end
  end
  on_linux do
    on_arm do
      url "#{base}-linux-arm64.tar.gz"
      sha256 "3f02b71e31ac26eccf0a1ea1a5f5b4c3c5b03f8a267fd54cbbb0d1445473cd85"
    end
    on_intel do
      url "#{base}-linux-amd64.tar.gz"
      sha256 "7112acd45aba263a47e81cd39f9467d48e3d3020670b1ff26e25188fca61ed32"
    end
  end

  def install
    bin.install "nuxhelp"
  end

  test do
    assert_match "support tool", shell_output("#{bin}/nuxhelp --help 2>&1")
  end
end
