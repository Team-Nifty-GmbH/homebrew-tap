# Template for Team-Nifty-GmbH/homebrew-tap Formula/nuxhelp.rb. The release
# workflow (publish-direct) fills the @...@ placeholders and commits
# it to the tap. Change anything else here, never in the tap.
class Nuxhelp < Formula
  desc "Connect to machines running the nuxhelp app"
  homepage "https://team-nifty.com"
  version "0.4.2"

  base = "https://apt.team-nifty.com/downloads/nuxhelp-cli/nuxhelp-cli-0.4.2"
  on_macos do
    on_arm do
      url "#{base}-darwin-arm64.tar.gz"
      sha256 "977e31e97f4e8ad1be431363dfa19937e8e5f76345aa93a55f8d90c5bccfabd3"
    end
    on_intel do
      url "#{base}-darwin-amd64.tar.gz"
      sha256 "2078c52950db0e63f1491e4f40df661f7b7cb62cf1721189588facf43d338c83"
    end
  end
  on_linux do
    on_arm do
      url "#{base}-linux-arm64.tar.gz"
      sha256 "af03188c38ab68b13cff7b816d82a03dc8d89b55c622f8e7531b6d3850948269"
    end
    on_intel do
      url "#{base}-linux-amd64.tar.gz"
      sha256 "f6648eb37e6f3212ff075a66b6d50ca9b1a1aa7270b73c7c7a230e47b27d5a17"
    end
  end

  def install
    bin.install "nuxhelp"
  end

  test do
    assert_match "support tool", shell_output("#{bin}/nuxhelp --help 2>&1")
  end
end
