# Template for Team-Nifty-GmbH/homebrew-tap Formula/nuxhelp.rb. The release
# workflow (publish-direct) fills the @...@ placeholders and commits
# it to the tap. Change anything else here, never in the tap.
class Nuxhelp < Formula
  desc "Connect to machines running the nuxhelp app"
  homepage "https://team-nifty.com"
  version "0.8.0"

  base = "https://apt.team-nifty.com/downloads/nuxhelp-cli/nuxhelp-cli-0.8.0"
  on_macos do
    on_arm do
      url "#{base}-darwin-arm64.tar.gz"
      sha256 "ef7d684e7b1dad4dcece08fa83781b83717cc25c73f64b69eb3cfac0f5563d3f"
    end
    on_intel do
      url "#{base}-darwin-amd64.tar.gz"
      sha256 "f030ef554fe4ef4c4cbe0738ee038f8b4576e8b7e0f2eece012bec1e763f17d9"
    end
  end
  on_linux do
    on_arm do
      url "#{base}-linux-arm64.tar.gz"
      sha256 "628ec0646974c2f2c9d879d45f162ebfe544373f1bc30fede5adc3fd53d95bfe"
    end
    on_intel do
      url "#{base}-linux-amd64.tar.gz"
      sha256 "db9c30d86118af3a6521d24a64b93ddb23e0595c356f73ec729d53948ac8b1ea"
    end
  end

  def install
    bin.install "nuxhelp"
  end

  test do
    assert_match "support tool", shell_output("#{bin}/nuxhelp --help 2>&1")
  end
end
