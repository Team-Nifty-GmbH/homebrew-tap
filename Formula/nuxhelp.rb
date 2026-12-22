# Template for Team-Nifty-GmbH/homebrew-tap Formula/nuxhelp.rb. The release
# workflow (publish-direct) fills the @...@ placeholders and commits
# it to the tap. Change anything else here, never in the tap.
class Nuxhelp < Formula
  desc "Connect to machines running the nuxhelp app"
  homepage "https://team-nifty.com"
  version "0.8.8"

  base = "https://apt.team-nifty.com/downloads/nuxhelp-cli/nuxhelp-cli-0.8.8"
  on_macos do
    on_arm do
      url "#{base}-darwin-arm64.tar.gz"
      sha256 "a8569d32c3277ff6378270ccc350a0f44c0bf724c385eb033720e1e641874f28"
    end
    on_intel do
      url "#{base}-darwin-amd64.tar.gz"
      sha256 "ec379853cbe117284c6dced5141c7ef14b066681a7c9c6752f58f43c64211076"
    end
  end
  on_linux do
    on_arm do
      url "#{base}-linux-arm64.tar.gz"
      sha256 "33f06a711cceace9284ac288fe1dc89009cc9b76234cf7d2a2f25a440c7c2e5a"
    end
    on_intel do
      url "#{base}-linux-amd64.tar.gz"
      sha256 "6913453d76af851339b2e4ce75444171fa869146f639b183ce39fd8c3acd3fc7"
    end
  end

  def install
    bin.install "nuxhelp"
  end

  test do
    assert_match "support tool", shell_output("#{bin}/nuxhelp --help 2>&1")
  end
end
