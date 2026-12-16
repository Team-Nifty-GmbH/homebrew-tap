# Template for Team-Nifty-GmbH/homebrew-tap Formula/nuxhelp.rb. The release
# workflow (publish-direct) fills the @...@ placeholders and commits
# it to the tap. Change anything else here, never in the tap.
class Nuxhelp < Formula
  desc "Connect to machines running the nuxhelp app"
  homepage "https://team-nifty.com"
  version "0.5.1"

  base = "https://apt.team-nifty.com/downloads/nuxhelp-cli/nuxhelp-cli-0.5.1"
  on_macos do
    on_arm do
      url "#{base}-darwin-arm64.tar.gz"
      sha256 "44bf7479abcc9d5df2a4a66873dfa8dac349bd6ce0ac4e7cd7493be2711be8b5"
    end
    on_intel do
      url "#{base}-darwin-amd64.tar.gz"
      sha256 "e0dc7c27706a58ed9ca7ee34b0c963e669acb2282e44dac4d72dc83e93672be6"
    end
  end
  on_linux do
    on_arm do
      url "#{base}-linux-arm64.tar.gz"
      sha256 "d8466803b2b061bb1ee2750fb292eeaee08981e3f666db83ea578a31f72f8377"
    end
    on_intel do
      url "#{base}-linux-amd64.tar.gz"
      sha256 "a6eeecf63063f032f7f633d1c055d0295a43152bbe4900ace47390618dffa3e0"
    end
  end

  def install
    bin.install "nuxhelp"
  end

  test do
    assert_match "support tool", shell_output("#{bin}/nuxhelp --help 2>&1")
  end
end
