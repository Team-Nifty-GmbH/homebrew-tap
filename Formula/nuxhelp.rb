# Template for Team-Nifty-GmbH/homebrew-tap Formula/nuxhelp.rb. The release
# workflow (publish-direct) fills the @...@ placeholders and commits
# it to the tap. Change anything else here, never in the tap.
class Nuxhelp < Formula
  desc "Connect to machines running the nuxhelp app"
  homepage "https://team-nifty.com"
  version "0.5.0"

  base = "https://apt.team-nifty.com/downloads/nuxhelp-cli/nuxhelp-cli-0.5.0"
  on_macos do
    on_arm do
      url "#{base}-darwin-arm64.tar.gz"
      sha256 "f26ecc053d2e04701ffbb2ada69a1809ef0dfe179ffd6725c94bd6b5cf06c290"
    end
    on_intel do
      url "#{base}-darwin-amd64.tar.gz"
      sha256 "22ab2dcfbf47cff0bda49426d0eeba1d00427f6f426af3953d9b8c971a241e53"
    end
  end
  on_linux do
    on_arm do
      url "#{base}-linux-arm64.tar.gz"
      sha256 "5c8fcf9466c7ebb64c7fc2ff3a7c2b023ad94c88e547688d9d575cc734ce3def"
    end
    on_intel do
      url "#{base}-linux-amd64.tar.gz"
      sha256 "795a31243e3a9a6bef10b2ad12549c2ddc32607bfc0372c491f9073b485b29f7"
    end
  end

  def install
    bin.install "nuxhelp"
  end

  test do
    assert_match "support tool", shell_output("#{bin}/nuxhelp --help 2>&1")
  end
end
