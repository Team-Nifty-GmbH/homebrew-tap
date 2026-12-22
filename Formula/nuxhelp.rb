# Template for Team-Nifty-GmbH/homebrew-tap Formula/nuxhelp.rb. The release
# workflow (publish-direct) fills the @...@ placeholders and commits
# it to the tap. Change anything else here, never in the tap.
class Nuxhelp < Formula
  desc "Connect to machines running the nuxhelp app"
  homepage "https://team-nifty.com"
  version "0.8.7"

  base = "https://apt.team-nifty.com/downloads/nuxhelp-cli/nuxhelp-cli-0.8.7"
  on_macos do
    on_arm do
      url "#{base}-darwin-arm64.tar.gz"
      sha256 "45560dc7fbbf05ad9580ef0171deab0d37afa0e6d0b6e6907cef8b29b1c112ce"
    end
    on_intel do
      url "#{base}-darwin-amd64.tar.gz"
      sha256 "25796b028e1b29db412af53b0b4d48ace68edf360a3b8243e39088a450212216"
    end
  end
  on_linux do
    on_arm do
      url "#{base}-linux-arm64.tar.gz"
      sha256 "f60076b9bf86a9145926f35a55b0da3aba37802e6732a7bc34ec152e1f07181d"
    end
    on_intel do
      url "#{base}-linux-amd64.tar.gz"
      sha256 "10c17874a01ad3b7b52a25ce3a74f4625d3394dfe121cfa0ef27e0165a7397a9"
    end
  end

  def install
    bin.install "nuxhelp"
  end

  test do
    assert_match "support tool", shell_output("#{bin}/nuxhelp --help 2>&1")
  end
end
