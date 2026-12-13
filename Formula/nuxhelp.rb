# Template for Team-Nifty-GmbH/homebrew-tap Formula/nuxhelp.rb. The release
# workflow (publish-direct) fills the @...@ placeholders and commits
# it to the tap. Change anything else here, never in the tap.
class Nuxhelp < Formula
  desc "Connect to machines running the nuxhelp app"
  homepage "https://team-nifty.com"
  version "0.4.1"

  base = "https://apt.team-nifty.com/downloads/nuxhelp-cli/nuxhelp-cli-0.4.1"
  on_macos do
    on_arm do
      url "#{base}-darwin-arm64.tar.gz"
      sha256 "61fc221e12a75a5469d0d5fd1763c3f12690172803525b442b278fb3066e2d28"
    end
    on_intel do
      url "#{base}-darwin-amd64.tar.gz"
      sha256 "29a50ea3c3dea32af8225378e368e99ae76277ed3cb8a9a087a8246235ae211e"
    end
  end
  on_linux do
    on_arm do
      url "#{base}-linux-arm64.tar.gz"
      sha256 "1bbf6ce251915dcb71ab5d4648191190be3f930a8d527cc799ede76a63f6ce47"
    end
    on_intel do
      url "#{base}-linux-amd64.tar.gz"
      sha256 "135cb01135e390f11440ab03cee1d209760c0e51695bf7c5bbc4ebd0121965d6"
    end
  end

  def install
    bin.install "nuxhelp"
  end

  test do
    assert_match "support tool", shell_output("#{bin}/nuxhelp --help 2>&1")
  end
end
