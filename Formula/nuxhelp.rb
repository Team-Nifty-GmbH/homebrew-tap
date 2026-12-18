# Template for Team-Nifty-GmbH/homebrew-tap Formula/nuxhelp.rb. The release
# workflow (publish-direct) fills the @...@ placeholders and commits
# it to the tap. Change anything else here, never in the tap.
class Nuxhelp < Formula
  desc "Connect to machines running the nuxhelp app"
  homepage "https://team-nifty.com"
  version "0.8.2"

  base = "https://apt.team-nifty.com/downloads/nuxhelp-cli/nuxhelp-cli-0.8.2"
  on_macos do
    on_arm do
      url "#{base}-darwin-arm64.tar.gz"
      sha256 "0d95608620493fedc6842521b0e0e3928aba78d366a010fc6f4655471b45d52e"
    end
    on_intel do
      url "#{base}-darwin-amd64.tar.gz"
      sha256 "8b9ce5fe36afd050fd53c60bc9370bab08bfaf2b3ff40aafdbeeda0515ca3756"
    end
  end
  on_linux do
    on_arm do
      url "#{base}-linux-arm64.tar.gz"
      sha256 "cf70c6d567e735b4a1fb3304c144dcdd8698520f3b2c8946d9e6e3849219f703"
    end
    on_intel do
      url "#{base}-linux-amd64.tar.gz"
      sha256 "873c2a70be48ea65c18b52d19008a0bc5206eef1fb7a283a57e63d5af1ac1283"
    end
  end

  def install
    bin.install "nuxhelp"
  end

  test do
    assert_match "support tool", shell_output("#{bin}/nuxhelp --help 2>&1")
  end
end
