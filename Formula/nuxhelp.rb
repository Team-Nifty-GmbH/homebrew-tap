# Template for Team-Nifty-GmbH/homebrew-tap Formula/nuxhelp.rb. The release
# workflow (publish-direct) fills the @...@ placeholders and commits
# it to the tap. Change anything else here, never in the tap.
class Nuxhelp < Formula
  desc "Connect to machines running the nuxhelp app"
  homepage "https://team-nifty.com"
  version "0.8.3"

  base = "https://apt.team-nifty.com/downloads/nuxhelp-cli/nuxhelp-cli-0.8.3"
  on_macos do
    on_arm do
      url "#{base}-darwin-arm64.tar.gz"
      sha256 "c5d0e3810f6ff75eb97114650a0b2855e88806f705df2cf9efe17ad3e09366ee"
    end
    on_intel do
      url "#{base}-darwin-amd64.tar.gz"
      sha256 "0f88df3419710d9010ced7f288dcc1205b63172304432561659118fc607c6217"
    end
  end
  on_linux do
    on_arm do
      url "#{base}-linux-arm64.tar.gz"
      sha256 "6647c19b9450296a68a361c3793e6e83102063d5d6014ec1606c1ee42e98706d"
    end
    on_intel do
      url "#{base}-linux-amd64.tar.gz"
      sha256 "f7678df88aee25dc044558a9afa70f8752882ed266db51c10506bb0fe62b9adc"
    end
  end

  def install
    bin.install "nuxhelp"
  end

  test do
    assert_match "support tool", shell_output("#{bin}/nuxhelp --help 2>&1")
  end
end
